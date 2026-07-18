import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:isar_community/isar.dart';
import 'package:unit114/core/persistence/game_save.dart';
import 'package:unit114/core/persistence/save_repository.dart';
import 'package:unit114/core/state/app_providers.dart';
import 'package:unit114/core/state/game_controller.dart';
import 'package:unit114/core/story_engine/story_engine.dart';
import 'package:unit114/core/story_engine/story_node.dart';

// Ch1-shaped graph: photo sets a flag which unlocks the lock puzzle; solving
// it unlocks the phone device and a message with a board pin.
StoryEngine _engine() => StoryEngine([
      const StoryNode(
        nodeId: 'clue_photo',
        type: NodeType.photo,
        device: 'phone',
        app: 'gallery',
        onViewEffects: OnViewEffects(
          setFlags: ['saw_clue'],
          pinToBoard: BoardPinEffect(
            label: 'Photo clue',
            connectsTo: ['lock_puzzle'],
          ),
        ),
      ),
      const StoryNode(
        nodeId: 'lock_puzzle',
        type: NodeType.puzzle,
        device: 'phone',
        app: 'lock',
        unlockCondition: UnlockCondition(requiresFlags: ['saw_clue']),
        onViewEffects: OnViewEffects(
          setFlags: ['phone_unlocked'],
          unlockDevices: ['phone'],
        ),
      ),
      const StoryNode(
        nodeId: 'msg_01',
        type: NodeType.message,
        device: 'phone',
        app: 'messages',
        threadId: 'unknown_jess',
        unlockCondition: UnlockCondition(requiresDevices: ['phone']),
      ),
    ]);

void main() {
  late Directory dir;
  late Isar isar;
  late ProviderContainer container;

  setUpAll(() async {
    await Isar.initializeIsarCore(download: true);
  });

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('isar_state_test_');
    isar = await Isar.open([GameSaveSchema], directory: dir.path);
    container = ProviderContainer(overrides: [
      isarProvider.overrideWith((ref) => Future.value(isar)),
      storyEngineProvider.overrideWith((ref) => Future.value(_engine())),
    ]);
  });

  tearDown(() async {
    container.dispose();
    await isar.close(deleteFromDisk: true);
    await dir.delete(recursive: true);
  });

  test('build loads persisted state from the save row', () async {
    final save = GameSave()..setFlags = ['saw_clue'];
    await isar.writeTxn(() => isar.gameSaves.put(save));
    final state = await container.read(gameControllerProvider.future);
    expect(state.flags, contains('saw_clue'));
  });

  test('viewNode applies effects, persists, and reports newly unlocked',
      () async {
    await container.read(gameControllerProvider.future);
    final ctrl = container.read(gameControllerProvider.notifier);

    final unlocked = await ctrl.viewNode('clue_photo');
    expect(unlocked, {'lock_puzzle'});

    final row = await isar.gameSaves.get(GameSave.singletonId);
    expect(row!.setFlags, contains('saw_clue'));
    expect(row.viewedNodeIds, contains('clue_photo'));
  });

  test('viewNode persists pin_to_board pins and connections once', () async {
    await container.read(gameControllerProvider.future);
    final ctrl = container.read(gameControllerProvider.notifier);
    await ctrl.viewNode('clue_photo');
    await ctrl.viewNode('clue_photo'); // double-tap must not duplicate

    final row = await isar.gameSaves.get(GameSave.singletonId);
    expect(row!.boardPins.map((p) => p.nodeId), ['clue_photo']);
    expect(row.boardConnections.single.toNodeId, 'lock_puzzle');
  });

  test('unlockedNodes selector scopes by device/app/thread', () async {
    await container.read(gameControllerProvider.future);
    final ctrl = container.read(gameControllerProvider.notifier);

    List<String> ids({String? app, String? threadId}) => container
        .read(unlockedNodesProvider(
            device: 'phone', app: app, threadId: threadId))
        .map((n) => n.nodeId)
        .toList();

    expect(ids(app: 'messages'), isEmpty); // phone not unlocked yet
    await ctrl.viewNode('clue_photo');
    await ctrl.viewNode('lock_puzzle');
    expect(ids(app: 'messages', threadId: 'unknown_jess'), ['msg_01']);
    expect(ids(app: 'gallery'), ['clue_photo']);
  });

  test('flag/device selectors reflect state and newGame resets everything',
      () async {
    await container.read(gameControllerProvider.future);
    final ctrl = container.read(gameControllerProvider.notifier);
    await ctrl.viewNode('clue_photo');
    await ctrl.viewNode('lock_puzzle');

    expect(container.read(hasFlagProvider('phone_unlocked')), isTrue);
    expect(container.read(deviceUnlockedProvider('phone')), isTrue);
    expect(container.read(nodeViewedProvider('clue_photo')), isTrue);

    await ctrl.newGame();
    expect(container.read(hasFlagProvider('phone_unlocked')), isFalse);
    expect(container.read(deviceUnlockedProvider('phone')), isFalse);
    final state = await container.read(gameControllerProvider.future);
    expect(state.viewedNodeIds, isEmpty);
  });

  test('setHintTier and chooseDialogue persist to the save row', () async {
    await container.read(gameControllerProvider.future);
    final ctrl = container.read(gameControllerProvider.notifier);
    await ctrl.setHintTier('lock_puzzle', 2);
    await ctrl.chooseDialogue('clue_photo', 'opt_a');

    final row = await isar.gameSaves.get(GameSave.singletonId);
    expect(row!.hintTiersUsedPerPuzzle.single.value, 2);
    expect(row.dialogueChoicesMade.single.value, 'opt_a');
    // chooseDialogue also counts as a view so unlock chains progress
    expect(row.viewedNodeIds, contains('clue_photo'));
  });
}
