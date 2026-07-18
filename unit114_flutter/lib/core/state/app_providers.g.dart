// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// App-wide Isar instance, opened once at startup (TRD §2). Screens never
/// touch this directly — they go through [GameController] / selectors.
/// Tests override this with a temp-directory instance.

@ProviderFor(isar)
final isarProvider = IsarProvider._();

/// App-wide Isar instance, opened once at startup (TRD §2). Screens never
/// touch this directly — they go through [GameController] / selectors.
/// Tests override this with a temp-directory instance.

final class IsarProvider
    extends $FunctionalProvider<AsyncValue<Isar>, Isar, FutureOr<Isar>>
    with $FutureModifier<Isar>, $FutureProvider<Isar> {
  /// App-wide Isar instance, opened once at startup (TRD §2). Screens never
  /// touch this directly — they go through [GameController] / selectors.
  /// Tests override this with a temp-directory instance.
  IsarProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'isarProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$isarHash();

  @$internal
  @override
  $FutureProviderElement<Isar> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Isar> create(Ref ref) {
    return isar(ref);
  }
}

String _$isarHash() => r'1338eb4ef2f00560c9663b516e3f2625fd96afda';

/// Repository over the singleton save row; depends on [isar].

@ProviderFor(saveRepository)
final saveRepositoryProvider = SaveRepositoryProvider._();

/// Repository over the singleton save row; depends on [isar].

final class SaveRepositoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<SaveRepository>,
          SaveRepository,
          FutureOr<SaveRepository>
        >
    with $FutureModifier<SaveRepository>, $FutureProvider<SaveRepository> {
  /// Repository over the singleton save row; depends on [isar].
  SaveRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'saveRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$saveRepositoryHash();

  @$internal
  @override
  $FutureProviderElement<SaveRepository> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<SaveRepository> create(Ref ref) {
    return saveRepository(ref);
  }
}

String _$saveRepositoryHash() => r'808e8e2dd4be864c63476017930d190bacc76c18';

/// Loads the Ch1-2 story slice once; the engine itself is pure/synchronous
/// after this point. Tests override with a hand-built graph.

@ProviderFor(storyEngine)
final storyEngineProvider = StoryEngineProvider._();

/// Loads the Ch1-2 story slice once; the engine itself is pure/synchronous
/// after this point. Tests override with a hand-built graph.

final class StoryEngineProvider
    extends
        $FunctionalProvider<
          AsyncValue<StoryEngine>,
          StoryEngine,
          FutureOr<StoryEngine>
        >
    with $FutureModifier<StoryEngine>, $FutureProvider<StoryEngine> {
  /// Loads the Ch1-2 story slice once; the engine itself is pure/synchronous
  /// after this point. Tests override with a hand-built graph.
  StoryEngineProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'storyEngineProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$storyEngineHash();

  @$internal
  @override
  $FutureProviderElement<StoryEngine> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<StoryEngine> create(Ref ref) {
    return storyEngine(ref);
  }
}

String _$storyEngineHash() => r'7a899db0e40820fe6f8a5f86861facd0a852826c';
