import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:isar_community/isar.dart';
import 'package:unit114/core/persistence/game_save.dart';
import 'package:unit114/core/puzzles/puzzle_controller.dart';
import 'package:unit114/core/puzzles/puzzle_spec.dart';
import 'package:unit114/core/state/app_providers.dart';
import 'package:unit114/core/state/game_controller.dart';
import 'package:unit114/core/story_engine/story_engine.dart';
import 'package:unit114/core/story_engine/story_node.dart';

// A puzzle node that unlocks a follow-up on solve, so we can assert
// on_view_effects fire through the puzzle path.
StoryEngine _engine() => StoryEngine([
      const StoryNode(
        nodeId: 'ch2_puzzle_redaction',
        type: NodeType.puzzle,
        device: 'laptop',
        onViewEffects: OnViewEffects(
          setFlags: ['redaction_solved'],
          unlockNodes: ['after'],
        ),
      ),
      const StoryNode(
        nodeId: 'after',
        type: NodeType.message,
        device: 'laptop',
        unlockCondition: UnlockCondition(requiresFlags: ['redaction_solved']),
      ),
    ]);

void main() {
  late Directory dir;
  late Isar isar;
  late ProviderContainer container;

  setUpAll(() async => Isar.initializeIsarCore(download: true));

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('isar_puzzle_test_');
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

  const puzzleId = 'ch2_puzzle_redaction';

  // Providers are autoDispose; in the app a widget's `watch` keeps them
  // alive, so tests must hold a listener the same way.
  Future<PuzzleController> ctrl([String id = puzzleId]) async {
    await container.read(gameControllerProvider.future);
    container.listen(puzzleControllerProvider(id), (_, __) {});
    return container.read(puzzleControllerProvider(id).notifier);
  }

  test('all four spec types are registered and typed correctly', () {
    expect(puzzleSpecs['ch2_puzzle_redaction'], isA<CipherDecodeSpec>());
    expect(puzzleSpecs['ch5_puzzle_signature'], isA<PhotoMetadataSpec>());
    expect(puzzleSpecs['ch3_voice_memo_stakeout'], isA<AudioReconstructionSpec>());
    expect(puzzleSpecs['ch8_timeline'], isA<TimelineSortSpec>());
    // Every spec has exactly three hint tiers.
    for (final s in puzzleSpecs.values) {
      expect(s.hints.length, 3, reason: '${s.nodeId} must have 3 hints');
    }
  });

  test('wrong text answer does not solve; correct one fires effects', () async {
    final c = await ctrl();
    expect(await c.submitText('wrong'), isFalse);
    expect(container.read(puzzleControllerProvider(puzzleId)).isSolved, isFalse);

    expect(await c.submitText('  Remediation '), isTrue); // trim + case
    expect(container.read(puzzleControllerProvider(puzzleId)).isSolved, isTrue);
    // on_view_effects fired: flag set and follow-up unlocked.
    expect(container.read(hasFlagProvider('redaction_solved')), isTrue);
    final row = await isar.gameSaves.get(GameSave.singletonId);
    expect(row!.viewedNodeIds, contains(puzzleId));
  });

  test('hint tiers increment, cap at 3, and persist', () async {
    final c = await ctrl();
    await c.requestHint();
    await c.requestHint();
    expect(container.read(puzzleControllerProvider(puzzleId)).hintTierUsed, 2);
    expect(container.read(puzzleControllerProvider(puzzleId)).revealedHints.length, 2);

    await c.requestHint();
    await c.requestHint(); // beyond max — no-op
    expect(container.read(puzzleControllerProvider(puzzleId)).hintTierUsed, 3);

    final row = await isar.gameSaves.get(GameSave.singletonId);
    expect(row!.hintTiersUsedPerPuzzle.single.value, 3);
  });

  test('solved + hint state restores after reload (kill-app mid-puzzle)',
      () async {
    final c = await ctrl();
    await c.requestHint();
    await c.submitText('remediation');

    // New container over the SAME isar = app relaunch.
    final c2 = ProviderContainer(overrides: [
      isarProvider.overrideWith((ref) => Future.value(isar)),
      storyEngineProvider.overrideWith((ref) => Future.value(_engine())),
    ]);
    addTearDown(c2.dispose);
    await c2.read(gameControllerProvider.future);
    c2.listen(puzzleControllerProvider(puzzleId), (_, __) {});
    final restored = c2.read(puzzleControllerProvider(puzzleId));
    expect(restored.isSolved, isTrue);
    expect(restored.hintTierUsed, 1);
  });

  test('order puzzle solves only on exact correct order', () async {
    final c = await ctrl('ch8_timeline');
    final spec = puzzleSpecs['ch8_timeline'] as TimelineSortSpec;

    expect(await c.submitOrder(spec.correctOrder.reversed.toList()), isFalse);
    expect(await c.submitOrder(spec.correctOrder), isTrue);
  });

  test('metadata puzzle solves only on the correct field', () async {
    final c = await ctrl('ch5_puzzle_signature');
    expect(await c.submitField('DOB'), isFalse);
    expect(await c.submitField('Signature'), isTrue);
  });
}
