// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Holds the single currently-visible banner and a FIFO backlog. Story code
/// pushes message-type unlocks here via [enqueue]; the overlay host watches
/// [state] and renders it. Kept separate from GameController so game-state
/// tests stay pure — enqueue is a no-op cost when nothing listens.

@ProviderFor(NotificationController)
final notificationControllerProvider = NotificationControllerProvider._();

/// Holds the single currently-visible banner and a FIFO backlog. Story code
/// pushes message-type unlocks here via [enqueue]; the overlay host watches
/// [state] and renders it. Kept separate from GameController so game-state
/// tests stay pure — enqueue is a no-op cost when nothing listens.
final class NotificationControllerProvider
    extends $NotifierProvider<NotificationController, AppNotification?> {
  /// Holds the single currently-visible banner and a FIFO backlog. Story code
  /// pushes message-type unlocks here via [enqueue]; the overlay host watches
  /// [state] and renders it. Kept separate from GameController so game-state
  /// tests stay pure — enqueue is a no-op cost when nothing listens.
  NotificationControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationControllerHash();

  @$internal
  @override
  NotificationController create() => NotificationController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppNotification? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppNotification?>(value),
    );
  }
}

String _$notificationControllerHash() =>
    r'792d2f773ea772166c0e20412df8f6d52291d132';

/// Holds the single currently-visible banner and a FIFO backlog. Story code
/// pushes message-type unlocks here via [enqueue]; the overlay host watches
/// [state] and renders it. Kept separate from GameController so game-state
/// tests stay pure — enqueue is a no-op cost when nothing listens.

abstract class _$NotificationController extends $Notifier<AppNotification?> {
  AppNotification? build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AppNotification?, AppNotification?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AppNotification?, AppNotification?>,
              AppNotification?,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
