import 'package:flutter_test/flutter_test.dart';
import 'package:unit114/core/story_engine/story_node.dart';
import 'package:unit114/core/story_engine/story_engine.dart';

// Minimal hand-built graph mirroring the Ch1 shape: a gated chain where each
// node's on_view_effects unlock the next.
StoryEngine _engine() => StoryEngine([
      const StoryNode(
        nodeId: 'a',
        type: NodeType.photo,
        device: 'phone',
        onViewEffects: OnViewEffects(setFlags: ['saw_a']),
      ),
      const StoryNode(
        nodeId: 'b',
        type: NodeType.puzzle,
        device: 'phone',
        unlockCondition: UnlockCondition(requiresFlags: ['saw_a']),
        onViewEffects: OnViewEffects(
          setFlags: ['solved_b'],
          unlockDevices: ['phone'],
        ),
      ),
      const StoryNode(
        nodeId: 'c',
        type: NodeType.message,
        device: 'phone',
        unlockCondition: UnlockCondition(
          requiresFlags: ['solved_b'],
          requiresDevices: ['phone'],
        ),
      ),
    ]);

void main() {
  group('unlock conditions', () {
    test('node with unmet flag requirement is locked', () {
      expect(_engine().isUnlocked('b', const GameState()), isFalse);
    });

    test('node with satisfied flags + devices is unlocked', () {
      final s = const GameState(
        flags: {'solved_b'},
        unlockedDevices: {'phone'},
      );
      expect(_engine().isUnlocked('c', s), isTrue);
    });

    test('partially-met condition stays locked', () {
      // solved_b present but device requirement missing.
      final s = const GameState(flags: {'solved_b'});
      expect(_engine().isUnlocked('c', s), isFalse);
    });

    test('unknown node id is treated as locked, not an error', () {
      expect(_engine().isUnlocked('nope', const GameState()), isFalse);
    });

    test('no-condition node is always unlocked', () {
      expect(_engine().isUnlocked('a', const GameState()), isTrue);
    });
  });

  group('applyView effects', () {
    test('sets flags and marks node viewed', () {
      final r = _engine().applyView('a', const GameState());
      expect(r.state.flags, contains('saw_a'));
      expect(r.state.viewedNodeIds, contains('a'));
    });

    test('reports nodes that become newly unlocked', () {
      final r = _engine().applyView('a', const GameState());
      expect(r.newlyUnlockedNodeIds, contains('b'));
      expect(r.newlyUnlockedNodeIds, isNot(contains('c'))); // still gated
    });

    test('unlock_devices propagates and gates chained nodes', () {
      final e = _engine();
      var s = e.applyView('a', const GameState()).state;
      s = e.applyView('b', s).state;
      expect(s.unlockedDevices, contains('phone'));
      expect(e.isUnlocked('c', s), isTrue);
    });

    test('applyView is idempotent for set-based effects', () {
      final e = _engine();
      final once = e.applyView('a', const GameState()).state;
      final twice = e.applyView('a', once).state;
      expect(twice.flags, equals(once.flags));
      expect(twice.viewedNodeIds, equals(once.viewedNodeIds));
    });

    test('availableNodes scopes by device/app', () {
      final e = _engine();
      final s = e.applyView('a', const GameState()).state;
      final phone = e.availableNodes(s, device: 'phone');
      expect(phone.map((n) => n.nodeId), containsAll(['a', 'b']));
    });
  });

  group('json round-trip', () {
    test('parses a node with snake_case effects', () {
      final node = StoryNode.fromJson({
        'node_id': 'x',
        'type': 'message',
        'device': 'phone',
        'unlock_condition': {
          'requires_flags': ['f1'],
        },
        'on_view_effects': {
          'set_flags': ['f2'],
          'pin_to_board': {'label': 'clue', 'connects_to': ['y']},
        },
      });
      expect(node.unlockCondition.requiresFlags, ['f1']);
      expect(node.onViewEffects.setFlags, ['f2']);
      expect(node.onViewEffects.pinToBoard?.label, 'clue');
      expect(node.type, NodeType.message);
    });
  });
}
