import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:isar_community/isar.dart';
import 'package:unit114/core/persistence/game_save.dart';
import 'package:unit114/core/state/app_providers.dart';
import 'package:unit114/core/state/game_controller.dart';
import 'package:unit114/core/story_engine/story_engine.dart';
import 'package:unit114/core/story_engine/story_node.dart';

// Two pin-producing nodes so grid placement and reorg have material.
StoryEngine _engine() => StoryEngine([
      const StoryNode(
        nodeId: 'pin_a',
        type: NodeType.photo,
        device: 'phone',
        onViewEffects: OnViewEffects(
          pinToBoard: BoardPinEffect(label: 'A', connectsTo: ['pin_b']),
        ),
      ),
      const StoryNode(
        nodeId: 'pin_b',
        type: NodeType.document,
        device: 'phone',
        onViewEffects: OnViewEffects(
          setFlags: ['board_reorg_test'],
          pinToBoard: BoardPinEffect(label: 'B'),
        ),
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
    dir = await Directory.systemTemp.createTemp('isar_board_test_');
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

  Future<GameController> ctrl() async {
    await container.read(gameControllerProvider.future);
    return container.read(gameControllerProvider.notifier);
  }

  test('new pins land on a non-overlapping grid', () async {
    final c = await ctrl();
    await c.viewNode('pin_a');
    await c.viewNode('pin_b');
    final row = await isar.gameSaves.get(GameSave.singletonId);
    final positions = row!.boardPins.map((p) => (p.x, p.y)).toSet();
    expect(positions.length, 2, reason: 'pins must not stack');
  });

  test('movePin persists the exact dropped position across reload', () async {
    final c = await ctrl();
    await c.viewNode('pin_a');
    await c.movePin('pin_a', 333.5, 421.25);

    final row = await isar.gameSaves.get(GameSave.singletonId);
    final pin = row!.boardPins.single;
    expect((pin.x, pin.y), (333.5, 421.25));
    expect(pin.label, 'A', reason: 'move must not clobber label');
  });

  test('applyBoardReorg moves listed pins, applies exactly once', () async {
    final c = await ctrl();
    await c.viewNode('pin_a');
    await c.viewNode('pin_b');

    final layout = {'pin_a': (x: 460.0, y: 260.0), 'pin_b': (x: 720.0, y: 260.0)};
    expect(await c.applyBoardReorg('reorg_1', layout), isTrue);
    // Player then drags pin_a somewhere personal…
    await c.movePin('pin_a', 50, 50);
    // …and a replayed trigger (screen re-entered) must NOT undo it.
    expect(await c.applyBoardReorg('reorg_1', layout), isFalse);

    final row = await isar.gameSaves.get(GameSave.singletonId);
    final a = row!.boardPins.firstWhere((p) => p.nodeId == 'pin_a');
    final b = row.boardPins.firstWhere((p) => p.nodeId == 'pin_b');
    expect((a.x, a.y), (50.0, 50.0));
    expect((b.x, b.y), (720.0, 260.0));
    expect(row.appliedBoardReorgs, ['reorg_1']);
  });

  test('reorg leaves unlisted pins untouched', () async {
    final c = await ctrl();
    await c.viewNode('pin_a');
    await c.viewNode('pin_b');
    await c.movePin('pin_b', 10, 20);
    await c.applyBoardReorg('reorg_2', {'pin_a': (x: 1.0, y: 2.0)});

    final row = await isar.gameSaves.get(GameSave.singletonId);
    final b = row!.boardPins.firstWhere((p) => p.nodeId == 'pin_b');
    expect((b.x, b.y), (10.0, 20.0));
  });
}
