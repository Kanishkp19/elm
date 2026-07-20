import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../state/game_controller.dart';
import 'puzzle_spec.dart';

part 'puzzle_controller.g.dart';

/// Live state of one puzzle instance (TRD §5's PuzzleWidget contract, held in
/// a provider so any of the four widget skins can render it).
class PuzzleState {
  const PuzzleState({
    required this.isSolved,
    required this.hintTierUsed,
    required this.spec,
  });

  final bool isSolved;
  final int hintTierUsed;
  final PuzzleSpec spec;

  /// Hint copy revealed so far (tier 1..hintTierUsed).
  List<String> get revealedHints => spec.hints.take(hintTierUsed).toList();

  PuzzleState copyWith({bool? isSolved, int? hintTierUsed}) => PuzzleState(
        isSolved: isSolved ?? this.isSolved,
        hintTierUsed: hintTierUsed ?? this.hintTierUsed,
        spec: spec,
      );
}

/// One controller per puzzle node (family). Implements the TRD §5 interface:
/// [state.isSolved], [state.hintTierUsed], [requestHint], [solve] (= onSolved:
/// fires the node's on_view_effects via GameController and autosaves).
/// Solved/hint state is restored from the save row, so killing the app
/// mid-puzzle resumes exactly (TRD §8 regression matrix).
@riverpod
class PuzzleController extends _$PuzzleController {
  @override
  PuzzleState build(String puzzleNodeId) {
    final spec = puzzleSpecs[puzzleNodeId];
    if (spec == null) {
      throw ArgumentError('No PuzzleSpec registered for $puzzleNodeId');
    }
    // read, not watch: game-state writes (setHintTier/viewNode autosaves)
    // invalidate gameControllerProvider, and watching would dispose this
    // notifier mid-mutation. Solved/hint state is restored here at creation
    // and kept live by this notifier's own methods afterwards.
    final game = ref.read(gameControllerProvider).value;
    final tier = game == null
        ? 0
        : ref
                .read(gameControllerProvider.notifier)
                .saveRow
                .hintTiersUsedPerPuzzle
                .where((e) => e.key == puzzleNodeId)
                .fold<int>(0, (_, e) => e.value);
    return PuzzleState(
      isSolved: game?.viewedNodeIds.contains(puzzleNodeId) ?? false,
      hintTierUsed: tier,
      spec: puzzleSpecs[puzzleNodeId]!,
    );
  }

  /// Reveals the next hint tier (max 3) and persists it — the per-puzzle
  /// tier count is the PRD §6 difficulty metric.
  Future<void> requestHint() async {
    if (state.hintTierUsed >= state.spec.hints.length) return;
    final next = state.hintTierUsed + 1;
    state = state.copyWith(hintTierUsed: next);
    await ref
        .read(gameControllerProvider.notifier)
        .setHintTier(puzzleNodeId, next);
  }

  /// Marks the puzzle solved: views its node so the authored
  /// on_view_effects (flags, unlocks, board pins) fire and autosave runs.
  /// Returns the node ids newly unlocked by solving.
  Future<Set<String>> solve() async {
    if (state.isSolved) return const {};
    state = state.copyWith(isSolved: true);
    return ref
        .read(gameControllerProvider.notifier)
        .viewNode(puzzleNodeId);
  }

  /// Convenience for text-answer puzzles: checks and solves on match.
  Future<bool> submitText(String input) async {
    final spec = state.spec;
    if (spec is! CipherDecodeSpec || !spec.matches(input)) return false;
    await solve();
    return true;
  }

  /// Convenience for ordering puzzles: checks and solves on exact match.
  Future<bool> submitOrder(List<String> order) async {
    final correct = switch (state.spec) {
      AudioReconstructionSpec(:final correctOrder) => correctOrder,
      TimelineSortSpec(:final correctOrder) => correctOrder,
      _ => null,
    };
    if (correct == null ||
        order.length != correct.length ||
        !List.generate(order.length, (i) => order[i] == correct[i])
            .every((m) => m)) {
      return false;
    }
    await solve();
    return true;
  }

  /// Convenience for field-tap puzzles: checks and solves on correct field.
  Future<bool> submitField(String field) async {
    final spec = state.spec;
    if (spec is! PhotoMetadataSpec || field != spec.correctField) return false;
    await solve();
    return true;
  }
}
