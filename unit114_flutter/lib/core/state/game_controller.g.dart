// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Single owner of mutable game progress. Screens read [GameState] through
/// the scoped selectors below and mutate only via these methods; every
/// mutation runs the engine first, then persists via [SaveRepository]
/// (autosave contract, TRD §4). Screens never touch Isar directly.

@ProviderFor(GameController)
final gameControllerProvider = GameControllerProvider._();

/// Single owner of mutable game progress. Screens read [GameState] through
/// the scoped selectors below and mutate only via these methods; every
/// mutation runs the engine first, then persists via [SaveRepository]
/// (autosave contract, TRD §4). Screens never touch Isar directly.
final class GameControllerProvider
    extends $AsyncNotifierProvider<GameController, GameState> {
  /// Single owner of mutable game progress. Screens read [GameState] through
  /// the scoped selectors below and mutate only via these methods; every
  /// mutation runs the engine first, then persists via [SaveRepository]
  /// (autosave contract, TRD §4). Screens never touch Isar directly.
  GameControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'gameControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$gameControllerHash();

  @$internal
  @override
  GameController create() => GameController();
}

String _$gameControllerHash() => r'81414493d4138e7da0748e220216ce34f7496a63';

/// Single owner of mutable game progress. Screens read [GameState] through
/// the scoped selectors below and mutate only via these methods; every
/// mutation runs the engine first, then persists via [SaveRepository]
/// (autosave contract, TRD §4). Screens never touch Isar directly.

abstract class _$GameController extends $AsyncNotifier<GameState> {
  FutureOr<GameState> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<GameState>, GameState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<GameState>, GameState>,
              AsyncValue<GameState>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// Unlocked nodes filtered to one device/app/thread — the direct replacement
/// for each screen's mock list.

@ProviderFor(unlockedNodes)
final unlockedNodesProvider = UnlockedNodesFamily._();

/// Unlocked nodes filtered to one device/app/thread — the direct replacement
/// for each screen's mock list.

final class UnlockedNodesProvider
    extends
        $FunctionalProvider<List<StoryNode>, List<StoryNode>, List<StoryNode>>
    with $Provider<List<StoryNode>> {
  /// Unlocked nodes filtered to one device/app/thread — the direct replacement
  /// for each screen's mock list.
  UnlockedNodesProvider._({
    required UnlockedNodesFamily super.from,
    required ({String? device, String? app, String? threadId}) super.argument,
  }) : super(
         retry: null,
         name: r'unlockedNodesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$unlockedNodesHash();

  @override
  String toString() {
    return r'unlockedNodesProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $ProviderElement<List<StoryNode>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<StoryNode> create(Ref ref) {
    final argument =
        this.argument as ({String? device, String? app, String? threadId});
    return unlockedNodes(
      ref,
      device: argument.device,
      app: argument.app,
      threadId: argument.threadId,
    );
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<StoryNode> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<StoryNode>>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is UnlockedNodesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$unlockedNodesHash() => r'5678d117b22d9741e4f15420f58109cc1a7e57f0';

/// Unlocked nodes filtered to one device/app/thread — the direct replacement
/// for each screen's mock list.

final class UnlockedNodesFamily extends $Family
    with
        $FunctionalFamilyOverride<
          List<StoryNode>,
          ({String? device, String? app, String? threadId})
        > {
  UnlockedNodesFamily._()
    : super(
        retry: null,
        name: r'unlockedNodesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Unlocked nodes filtered to one device/app/thread — the direct replacement
  /// for each screen's mock list.

  UnlockedNodesProvider call({String? device, String? app, String? threadId}) =>
      UnlockedNodesProvider._(
        argument: (device: device, app: app, threadId: threadId),
        from: this,
      );

  @override
  String toString() => r'unlockedNodesProvider';
}

/// True when [flag] is set. Riverpod caches the computed bool, so dependents
/// rebuild only when the value flips — the provider is the rebuild firewall.

@ProviderFor(hasFlag)
final hasFlagProvider = HasFlagFamily._();

/// True when [flag] is set. Riverpod caches the computed bool, so dependents
/// rebuild only when the value flips — the provider is the rebuild firewall.

final class HasFlagProvider extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// True when [flag] is set. Riverpod caches the computed bool, so dependents
  /// rebuild only when the value flips — the provider is the rebuild firewall.
  HasFlagProvider._({
    required HasFlagFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'hasFlagProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$hasFlagHash();

  @override
  String toString() {
    return r'hasFlagProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    final argument = this.argument as String;
    return hasFlag(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is HasFlagProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$hasFlagHash() => r'3a64136a8622ad4a902726edcf9a58f84db9ea5c';

/// True when [flag] is set. Riverpod caches the computed bool, so dependents
/// rebuild only when the value flips — the provider is the rebuild firewall.

final class HasFlagFamily extends $Family
    with $FunctionalFamilyOverride<bool, String> {
  HasFlagFamily._()
    : super(
        retry: null,
        name: r'hasFlagProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// True when [flag] is set. Riverpod caches the computed bool, so dependents
  /// rebuild only when the value flips — the provider is the rebuild firewall.

  HasFlagProvider call(String flag) =>
      HasFlagProvider._(argument: flag, from: this);

  @override
  String toString() => r'hasFlagProvider';
}

/// True once [nodeId] has been viewed (drives read/unread affordances).

@ProviderFor(nodeViewed)
final nodeViewedProvider = NodeViewedFamily._();

/// True once [nodeId] has been viewed (drives read/unread affordances).

final class NodeViewedProvider extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// True once [nodeId] has been viewed (drives read/unread affordances).
  NodeViewedProvider._({
    required NodeViewedFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'nodeViewedProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$nodeViewedHash();

  @override
  String toString() {
    return r'nodeViewedProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    final argument = this.argument as String;
    return nodeViewed(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is NodeViewedProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$nodeViewedHash() => r'b5712408208e827e3aa21ced489d2e608ffbda6d';

/// True once [nodeId] has been viewed (drives read/unread affordances).

final class NodeViewedFamily extends $Family
    with $FunctionalFamilyOverride<bool, String> {
  NodeViewedFamily._()
    : super(
        retry: null,
        name: r'nodeViewedProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// True once [nodeId] has been viewed (drives read/unread affordances).

  NodeViewedProvider call(String nodeId) =>
      NodeViewedProvider._(argument: nodeId, from: this);

  @override
  String toString() => r'nodeViewedProvider';
}

/// True once [device] is unlocked (drives hub tiles / lock screens).

@ProviderFor(deviceUnlocked)
final deviceUnlockedProvider = DeviceUnlockedFamily._();

/// True once [device] is unlocked (drives hub tiles / lock screens).

final class DeviceUnlockedProvider extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// True once [device] is unlocked (drives hub tiles / lock screens).
  DeviceUnlockedProvider._({
    required DeviceUnlockedFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'deviceUnlockedProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$deviceUnlockedHash();

  @override
  String toString() {
    return r'deviceUnlockedProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    final argument = this.argument as String;
    return deviceUnlocked(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is DeviceUnlockedProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$deviceUnlockedHash() => r'32a300ecbbc7cabf5092bbc4b34964da391c018e';

/// True once [device] is unlocked (drives hub tiles / lock screens).

final class DeviceUnlockedFamily extends $Family
    with $FunctionalFamilyOverride<bool, String> {
  DeviceUnlockedFamily._()
    : super(
        retry: null,
        name: r'deviceUnlockedProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// True once [device] is unlocked (drives hub tiles / lock screens).

  DeviceUnlockedProvider call(String device) =>
      DeviceUnlockedProvider._(argument: device, from: this);

  @override
  String toString() => r'deviceUnlockedProvider';
}
