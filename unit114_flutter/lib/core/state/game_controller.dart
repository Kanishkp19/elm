import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../notifications/notification_controller.dart';
import '../persistence/game_save.dart';
import '../persistence/save_repository.dart';
import '../story_engine/story_engine.dart';
import '../story_engine/story_node.dart';
import 'app_providers.dart';

part 'game_controller.g.dart';

/// Single owner of mutable game progress. Screens read [GameState] through
/// the scoped selectors below and mutate only via these methods; every
/// mutation runs the engine first, then persists via [SaveRepository]
/// (autosave contract, TRD §4). Screens never touch Isar directly.
@Riverpod(keepAlive: true)
class GameController extends _$GameController {
  GameSave? _save;

  @override
  Future<GameState> build() async {
    final repo = await ref.watch(saveRepositoryProvider.future);
    _save = await repo.load();
    return SaveRepository.toGameState(_save!);
  }

  /// Marks a node viewed: applies its effects, persists (including any
  /// pin_to_board side effect), and returns node ids newly unlocked by this
  /// view so callers can badge "new content" / schedule notifications.
  Future<Set<String>> viewNode(String nodeId) async {
    final engine = await ref.read(storyEngineProvider.future);
    final repo = await ref.read(saveRepositoryProvider.future);
    final current = state.requireValue;
    final result = engine.applyView(nodeId, current);

    final pin = engine.node(nodeId)?.onViewEffects.pinToBoard;
    if (pin != null && !_save!.boardPins.any((p) => p.nodeId == nodeId)) {
      // New pins land in a loose grid so they never stack; the player (or a
      // story reorg) takes it from there. Positions persist per TRD §7.
      final i = _save!.boardPins.length;
      _save!.boardPins = [
        ..._save!.boardPins,
        BoardPin()
          ..nodeId = nodeId
          ..label = pin.label
          ..x = 120.0 + (i % 4) * 260.0
          ..y = 120.0 + (i ~/ 4) * 200.0,
      ];
      _save!.boardConnections = [
        ..._save!.boardConnections,
        for (final target in pin.connectsTo)
          BoardConnection()
            ..fromNodeId = nodeId
            ..toNodeId = target,
      ];
    }

    await repo.autosaveOnNodeView(_save!, result.state);
    state = AsyncData(result.state);

    // Ping in-app banners for newly-unlocked message nodes (TRD §6). Read the
    // notifier lazily so game-state tests that don't override it still pass.
    if (result.newlyUnlockedNodeIds.isNotEmpty) {
      final unlocked = result.newlyUnlockedNodeIds
          .map(engine.node)
          .whereType<StoryNode>();
      ref.read(notificationControllerProvider.notifier).enqueueForNodes(unlocked);
    }
    return result.newlyUnlockedNodeIds;
  }

  /// Autosave on navigation (TRD §4). Fire-and-forget from route observers.
  Future<void> recordScreen(String route) async {
    final repo = await ref.read(saveRepositoryProvider.future);
    await repo.saveScreen(_save!, route);
  }

  /// Autosave on puzzle hint interaction (TRD §4).
  Future<void> setHintTier(String puzzleId, int tier) async {
    final repo = await ref.read(saveRepositoryProvider.future);
    await repo.saveHintTier(_save!, puzzleId, tier);
    ref.invalidateSelf(); // hint tier lives on the row; refresh projections
    await future;
  }

  Future<void> chooseDialogue(String choiceNodeId, String optionId) async {
    final repo = await ref.read(saveRepositoryProvider.future);
    await repo.saveDialogueChoice(_save!, choiceNodeId, optionId);
    // Choices also count as viewing the node so unlock chains progress.
    await viewNode(choiceNodeId);
  }

  /// "New Game" from the main menu: wipes the row and resets state.
  Future<void> newGame() async {
    final repo = await ref.read(saveRepositoryProvider.future);
    _save = await repo.reset();
    state = AsyncData(SaveRepository.toGameState(_save!));
  }

  /// Read-only access to persisted non-engine fields (board, hints, choices).
  GameSave get saveRow => _save!;

  // ── Evidence board (Group 4) ──────────────────────────────────────────────

  /// Persists a pin's dragged position (TRD §7: exact positions survive
  /// restarts). No engine involvement — board layout is pure save data.
  Future<void> movePin(String nodeId, double x, double y) async {
    final repo = await ref.read(saveRepositoryProvider.future);
    _save!.boardPins = [
      for (final p in _save!.boardPins)
        if (p.nodeId == nodeId)
          (BoardPin()
            ..nodeId = p.nodeId
            ..label = p.label
            ..x = x
            ..y = y)
        else
          p,
    ];
    await repo.save(_save!);
    ref.invalidateSelf();
    await future;
  }

  /// Applies a story-triggered reorganization once: moves the listed pins to
  /// their authored positions and records the reorg id so it never replays.
  /// Returns true if this call applied it (screen should animate ~1.5s),
  /// false if it had already been applied.
  Future<bool> applyBoardReorg(
      String reorgId, Map<String, ({double x, double y})> layout) async {
    if (_save!.appliedBoardReorgs.contains(reorgId)) return false;
    final repo = await ref.read(saveRepositoryProvider.future);
    _save!.boardPins = [
      for (final p in _save!.boardPins)
        if (layout[p.nodeId] case final target?)
          (BoardPin()
            ..nodeId = p.nodeId
            ..label = p.label
            ..x = target.x
            ..y = target.y)
        else
          p,
    ];
    _save!.appliedBoardReorgs = [..._save!.appliedBoardReorgs, reorgId];
    await repo.save(_save!);
    ref.invalidateSelf();
    await future;
    return true;
  }
}

// ── Scoped selectors ────────────────────────────────────────────────────────
// Screens watch these (not GameController directly) so they only rebuild when
// the slice they care about actually changes.

/// Unlocked nodes filtered to one device/app/thread — the direct replacement
/// for each screen's mock list.
@riverpod
List<StoryNode> unlockedNodes(
  Ref ref, {
  String? device,
  String? app,
  String? threadId,
}) {
  // Empty while engine/save are still loading — screens render their empty
  // state for a frame instead of crashing on requireValue.
  final engine = ref.watch(storyEngineProvider).value;
  final gameState = ref.watch(gameControllerProvider).value;
  if (engine == null || gameState == null) return const [];
  return engine.availableNodes(
    gameState,
    device: device,
    app: app,
    threadId: threadId,
  );
}

/// True when [flag] is set. Riverpod caches the computed bool, so dependents
/// rebuild only when the value flips — the provider is the rebuild firewall.
@riverpod
bool hasFlag(Ref ref, String flag) =>
    ref.watch(gameControllerProvider).value?.flags.contains(flag) ?? false;

/// True once [nodeId] has been viewed (drives read/unread affordances).
@riverpod
bool nodeViewed(Ref ref, String nodeId) =>
    ref.watch(gameControllerProvider).value?.viewedNodeIds.contains(nodeId) ??
    false;

/// True once [device] is unlocked (drives hub tiles / lock screens).
@riverpod
bool deviceUnlocked(Ref ref, String device) =>
    ref.watch(gameControllerProvider).value?.unlockedDevices.contains(device) ??
    false;
