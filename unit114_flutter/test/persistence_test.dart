import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:isar_community/isar.dart';
import 'package:unit114/core/persistence/game_save.dart';
import 'package:unit114/core/persistence/save_repository.dart';
import 'package:unit114/core/story_engine/story_engine.dart';
import 'package:unit114/core/story_engine/story_node.dart';

// Same minimal Ch1-shaped graph as the engine tests: a → unlocks b (puzzle).
StoryEngine _engine() => StoryEngine([
      const StoryNode(
        nodeId: 'clue_photo',
        type: NodeType.photo,
        device: 'phone',
        onViewEffects: OnViewEffects(setFlags: ['saw_clue']),
      ),
      const StoryNode(
        nodeId: 'lock_puzzle',
        type: NodeType.puzzle,
        device: 'phone',
        unlockCondition: UnlockCondition(requiresFlags: ['saw_clue']),
        onViewEffects: OnViewEffects(
          setFlags: ['phone_unlocked'],
          unlockDevices: ['phone'],
        ),
      ),
    ]);

void main() {
  late Directory dir;
  late Isar isar;
  late SaveRepository repo;

  setUpAll(() async {
    await Isar.initializeIsarCore(download: true);
  });

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('isar_test_');
    isar = await Isar.open([GameSaveSchema], directory: dir.path);
    repo = SaveRepository(isar);
  });

  tearDown(() async {
    await isar.close(deleteFromDisk: true);
    await dir.delete(recursive: true);
  });

  test('fresh load creates a default save', () async {
    final save = await repo.load();
    expect(save.currentChapter, 1);
    expect(save.setFlags, isEmpty);
    expect(save.lastActiveScreen, '/');
  });

  test('kill-app mid-puzzle → resume restores exact engine state', () async {
    final engine = _engine();
    final save = await repo.load();

    // Player views the clue, then is mid-puzzle (hint tier 2, on the lock
    // screen) when the app is killed.
    final r = engine.applyView('clue_photo', SaveRepository.toGameState(save));
    await repo.autosaveOnNodeView(save, r.state);
    await repo.saveHintTier(save, 'lock_puzzle', 2);
    await repo.saveScreen(save, '/phone/lock');

    // "Kill the app": close Isar entirely, reopen from the same files —
    // the same lifecycle as process death + relaunch.
    await isar.close();
    isar = await Isar.open([GameSaveSchema], directory: dir.path);
    repo = SaveRepository(isar);

    final resumed = await repo.load();
    final state = SaveRepository.toGameState(resumed);

    expect(state.flags, contains('saw_clue'));
    expect(state.viewedNodeIds, contains('clue_photo'));
    expect(engine.isUnlocked('lock_puzzle', state), isTrue,
        reason: 'mid-puzzle unlock must survive process death');
    expect(resumed.lastActiveScreen, '/phone/lock',
        reason: 'TRD §4: exact mid-chapter resume');
    expect(
      resumed.hintTiersUsedPerPuzzle
          .firstWhere((e) => e.key == 'lock_puzzle')
          .value,
      2,
      reason: 'hint tier must not reset on resume',
    );
  });

  test('autosave fires on every node view, not just chapter boundaries',
      () async {
    final engine = _engine();
    final save = await repo.load();

    // View 1 — mid-chapter, no chapter change.
    var state = SaveRepository.toGameState(save);
    state = engine.applyView('clue_photo', state).state;
    await repo.autosaveOnNodeView(save, state);
    var onDisk = await isar.gameSaves.get(GameSave.singletonId);
    expect(onDisk!.viewedNodeIds, ['clue_photo'],
        reason: 'first view must hit disk immediately');

    // View 2 — still chapter 1. Disk must reflect it without any
    // chapter-boundary event in between.
    state = engine.applyView('lock_puzzle', state).state;
    await repo.autosaveOnNodeView(save, state);
    onDisk = await isar.gameSaves.get(GameSave.singletonId);
    expect(onDisk!.viewedNodeIds.toSet(), {'clue_photo', 'lock_puzzle'});
    expect(onDisk.setFlags.toSet(),
        containsAll({'saw_clue', 'phone_unlocked'}));
    expect(onDisk.currentChapter, 1,
        reason: 'chapter never advanced — saves were per-view');
  });

  test('board pins and connections round-trip with exact positions', () async {
    final save = await repo.load();
    save.boardPins = [
      BoardPin()
        ..nodeId = 'clue_photo'
        ..label = 'Printed photo — 04-17'
        ..x = 42.5
        ..y = 108.25,
    ];
    save.boardConnections = [
      BoardConnection()
        ..fromNodeId = 'clue_photo'
        ..toNodeId = 'lock_puzzle',
    ];
    await repo.save(save);

    await isar.close();
    isar = await Isar.open([GameSaveSchema], directory: dir.path);
    final resumed = await SaveRepository(isar).load();

    expect(resumed.boardPins.single.x, 42.5);
    expect(resumed.boardPins.single.y, 108.25);
    expect(resumed.boardConnections.single.toNodeId, 'lock_puzzle');
  });

  test('dialogue choice overwrites, not duplicates', () async {
    final save = await repo.load();
    await repo.saveDialogueChoice(save, 'ch4_ray_choice', 'push');
    await repo.saveDialogueChoice(save, 'ch4_ray_choice', 'easy');
    expect(save.dialogueChoicesMade.where((e) => e.key == 'ch4_ray_choice'),
        hasLength(1));
    expect(save.dialogueChoicesMade.single.value, 'easy');
  });

  test('reset wipes progress for New Game', () async {
    final save = await repo.load();
    save.setFlags = ['ch1_complete'];
    await repo.save(save);
    final fresh = await repo.reset();
    expect(fresh.setFlags, isEmpty);
    expect((await isar.gameSaves.get(GameSave.singletonId))!.setFlags, isEmpty);
  });
}
