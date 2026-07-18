import 'story_node.dart';

/// Read-only snapshot of progress the evaluator needs. The persistence layer
/// (Isar GameSave) and the Riverpod state layer both project into this shape,
/// keeping the engine pure and testable with no Flutter/Isar dependency.
class GameState {
  const GameState({
    this.flags = const {},
    this.viewedNodeIds = const {},
    this.unlockedDevices = const {},
  });

  final Set<String> flags;
  final Set<String> viewedNodeIds;
  final Set<String> unlockedDevices;

  GameState copyWith({
    Set<String>? flags,
    Set<String>? viewedNodeIds,
    Set<String>? unlockedDevices,
  }) =>
      GameState(
        flags: flags ?? this.flags,
        viewedNodeIds: viewedNodeIds ?? this.viewedNodeIds,
        unlockedDevices: unlockedDevices ?? this.unlockedDevices,
      );
}

/// Result of applying a node's on-view effects: the new state plus the set of
/// node ids that just became unlocked (so callers can surface "new content").
class ViewResult {
  const ViewResult(this.state, this.newlyUnlockedNodeIds);
  final GameState state;
  final Set<String> newlyUnlockedNodeIds;
}

/// Resolves the story node graph against progress state (TRD §3).
///
/// Pure and synchronous by design — no I/O, no Flutter. Load nodes once, then
/// query/mutate freely; the Riverpod layer owns persistence and reactivity.
class StoryEngine {
  StoryEngine(Iterable<StoryNode> nodes)
      : _nodes = {for (final n in nodes) n.nodeId: n} {
    assert(_nodes.length == nodes.length, 'duplicate node_id in story graph');
  }

  final Map<String, StoryNode> _nodes;

  StoryNode? node(String id) => _nodes[id];
  Iterable<StoryNode> get all => _nodes.values;

  /// True when every clause of the node's unlock condition is satisfied.
  /// A missing node id is treated as locked, not an exception, so authoring
  /// typos degrade gracefully rather than crashing a live session.
  bool isUnlocked(String nodeId, GameState state) {
    final node = _nodes[nodeId];
    if (node == null) return false;
    final c = node.unlockCondition;
    return c.requiresFlags.every(state.flags.contains) &&
        c.requiresNodesViewed.every(state.viewedNodeIds.contains) &&
        c.requiresDevices.every(state.unlockedDevices.contains);
  }

  /// All currently-unlocked nodes, optionally scoped to one device/app/thread.
  /// This is what screen providers call to replace their mock lists.
  List<StoryNode> availableNodes(
    GameState state, {
    String? device,
    String? app,
    String? threadId,
  }) {
    return _nodes.values.where((n) {
      if (device != null && n.device != device) return false;
      if (app != null && n.app != app) return false;
      if (threadId != null && n.threadId != threadId) return false;
      return isUnlocked(n.nodeId, state);
    }).toList();
  }

  /// Applies a node's `on_view_effects`, returning the new state.
  ///
  /// Idempotent: viewing an already-viewed node re-applies its (set-based)
  /// effects to the same result, so autosave replays and double-taps are safe.
  /// Effects fire even if the node is re-viewed, but flags/views are sets so
  /// there's no double-counting.
  ViewResult applyView(String nodeId, GameState state) {
    final node = _nodes[nodeId];
    if (node == null) return ViewResult(state, const {});

    final e = node.onViewEffects;
    final viewed = {...state.viewedNodeIds, nodeId};
    final flags = {...state.flags, ...e.setFlags};
    final devices = {...state.unlockedDevices, ...e.unlockDevices};

    final next = state.copyWith(
      flags: flags,
      viewedNodeIds: viewed,
      unlockedDevices: devices,
    );

    // A node counts as "newly unlocked" if it was locked before this view and
    // is unlocked after — covers both explicit unlock_nodes and any node whose
    // flag/device/view requirements the new effects happen to satisfy.
    final newlyUnlocked = <String>{};
    for (final candidate in _nodes.keys) {
      if (candidate == nodeId) continue;
      if (!isUnlocked(candidate, state) && isUnlocked(candidate, next)) {
        newlyUnlocked.add(candidate);
      }
    }
    return ViewResult(next, newlyUnlocked);
  }
}
