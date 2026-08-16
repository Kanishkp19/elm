// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'puzzle_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// One controller per puzzle node (family). Implements the TRD §5 interface:
/// [state.isSolved], [state.hintTierUsed], [requestHint], [solve] (= onSolved:
/// fires the node's on_view_effects via GameController and autosaves).
/// Solved/hint state is restored from the save row, so killing the app
/// mid-puzzle resumes exactly (TRD §8 regression matrix).

@ProviderFor(PuzzleController)
final puzzleControllerProvider = PuzzleControllerFamily._();

/// One controller per puzzle node (family). Implements the TRD §5 interface:
/// [state.isSolved], [state.hintTierUsed], [requestHint], [solve] (= onSolved:
/// fires the node's on_view_effects via GameController and autosaves).
/// Solved/hint state is restored from the save row, so killing the app
/// mid-puzzle resumes exactly (TRD §8 regression matrix).
final class PuzzleControllerProvider
    extends $NotifierProvider<PuzzleController, PuzzleState> {
  /// One controller per puzzle node (family). Implements the TRD §5 interface:
  /// [state.isSolved], [state.hintTierUsed], [requestHint], [solve] (= onSolved:
  /// fires the node's on_view_effects via GameController and autosaves).
  /// Solved/hint state is restored from the save row, so killing the app
  /// mid-puzzle resumes exactly (TRD §8 regression matrix).
  PuzzleControllerProvider._({
    required PuzzleControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'puzzleControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$puzzleControllerHash();

  @override
  String toString() {
    return r'puzzleControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  PuzzleController create() => PuzzleController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PuzzleState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PuzzleState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is PuzzleControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$puzzleControllerHash() => r'a0a23d698180988926a8ee53e5cb60a163645165';

/// One controller per puzzle node (family). Implements the TRD §5 interface:
/// [state.isSolved], [state.hintTierUsed], [requestHint], [solve] (= onSolved:
/// fires the node's on_view_effects via GameController and autosaves).
/// Solved/hint state is restored from the save row, so killing the app
/// mid-puzzle resumes exactly (TRD §8 regression matrix).

final class PuzzleControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          PuzzleController,
          PuzzleState,
          PuzzleState,
          PuzzleState,
          String
        > {
  PuzzleControllerFamily._()
    : super(
        retry: null,
        name: r'puzzleControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One controller per puzzle node (family). Implements the TRD §5 interface:
  /// [state.isSolved], [state.hintTierUsed], [requestHint], [solve] (= onSolved:
  /// fires the node's on_view_effects via GameController and autosaves).
  /// Solved/hint state is restored from the save row, so killing the app
  /// mid-puzzle resumes exactly (TRD §8 regression matrix).

  PuzzleControllerProvider call(String puzzleNodeId) =>
      PuzzleControllerProvider._(argument: puzzleNodeId, from: this);

  @override
  String toString() => r'puzzleControllerProvider';
}

/// One controller per puzzle node (family). Implements the TRD §5 interface:
/// [state.isSolved], [state.hintTierUsed], [requestHint], [solve] (= onSolved:
/// fires the node's on_view_effects via GameController and autosaves).
/// Solved/hint state is restored from the save row, so killing the app
/// mid-puzzle resumes exactly (TRD §8 regression matrix).

abstract class _$PuzzleController extends $Notifier<PuzzleState> {
  late final _$args = ref.$arg as String;
  String get puzzleNodeId => _$args;

  PuzzleState build(String puzzleNodeId);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<PuzzleState, PuzzleState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PuzzleState, PuzzleState>,
              PuzzleState,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}
