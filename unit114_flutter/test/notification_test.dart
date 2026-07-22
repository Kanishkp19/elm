import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:isar_community/isar.dart';
import 'package:unit114/core/notifications/notification_controller.dart';
import 'package:unit114/core/persistence/game_save.dart';
import 'package:unit114/core/state/app_providers.dart';
import 'package:unit114/core/state/game_controller.dart';
import 'package:unit114/core/story_engine/story_engine.dart';
import 'package:unit114/core/story_engine/story_node.dart';

// Viewing `trigger` unlocks a message node (pings) and a document node (silent).
StoryEngine _engine() => StoryEngine([
      const StoryNode(
        nodeId: 'trigger',
        type: NodeType.photo,
        device: 'phone',
        app: 'gallery',
        onViewEffects: OnViewEffects(setFlags: ['seen']),
      ),
      const StoryNode(
        nodeId: 'msg',
        type: NodeType.message,
        device: 'phone',
        app: 'messages',
        threadId: 'unknown_jess',
        sender: 'Unknown Number',
        content: 'You should not have opened that unit.',
        unlockCondition: UnlockCondition(requiresFlags: ['seen']),
      ),
      const StoryNode(
        nodeId: 'doc',
        type: NodeType.document,
        device: 'laptop',
        app: 'email',
        content: 'A billing summary.',
        unlockCondition: UnlockCondition(requiresFlags: ['seen']),
      ),
    ]);

void main() {
  group('routeForNode deep-links', () {
    StoryNode msg({String? app, String? threadId, String device = 'phone'}) =>
        StoryNode(
          nodeId: 'n',
          type: NodeType.message,
          device: device,
          app: app,
          threadId: threadId,
        );

    test('phone message with thread → thread route', () {
      expect(NotificationController.routeForNode(msg(app: 'messages', threadId: 'ray')),
          '/phone/messages/ray');
    });
    test('phone message without thread → list route', () {
      expect(NotificationController.routeForNode(msg(app: 'messages')),
          '/phone/messages');
    });
    test('laptop email → email route', () {
      expect(NotificationController.routeForNode(msg(device: 'laptop', app: 'email')),
          '/laptop/email');
    });
    test('unknown device → null (host falls back to hub)', () {
      expect(NotificationController.routeForNode(msg(device: 'system')), isNull);
    });
  });

  group('enqueue via game state', () {
    late Directory dir;
    late Isar isar;
    late ProviderContainer container;

    setUpAll(() async => Isar.initializeIsarCore(download: true));

    setUp(() async {
      dir = await Directory.systemTemp.createTemp('isar_notif_test_');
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

    test('viewing a node enqueues only its newly-unlocked message', () async {
      // Keep the notifier alive like the overlay host does.
      container.listen(notificationControllerProvider, (_, __) {});
      await container.read(gameControllerProvider.future);
      final ctrl = container.read(gameControllerProvider.notifier);

      final unlocked = await ctrl.viewNode('trigger');
      expect(unlocked, containsAll(<String>{'msg', 'doc'}));

      // The banner is delivered after a randomized delay; pump past the max.
      await Future.delayed(const Duration(seconds: 7));
      final banner = container.read(notificationControllerProvider);
      expect(banner, isNotNull);
      expect(banner!.sender, 'Unknown Number');
      expect(banner.route, '/phone/messages/unknown_jess');
      expect(banner.preview, startsWith('You should not'));
    });

    test('dismissCurrent clears the banner and drains the queue', () async {
      final notifier = container.read(notificationControllerProvider.notifier);
      notifier.enqueueForNodes(const [
        StoryNode(nodeId: 'a', type: NodeType.message, device: 'phone',
            app: 'messages', threadId: 't1', sender: 'A', content: 'first'),
        StoryNode(nodeId: 'b', type: NodeType.message, device: 'phone',
            app: 'messages', threadId: 't2', sender: 'B', content: 'second'),
      ]);
      await Future.delayed(const Duration(seconds: 7));
      expect(container.read(notificationControllerProvider)!.sender, 'A');

      notifier.dismissCurrent();
      expect(container.read(notificationControllerProvider), isNull);
      await Future.delayed(const Duration(seconds: 7));
      expect(container.read(notificationControllerProvider)!.sender, 'B');
    });

    test('non-message unlocks never enqueue', () async {
      final notifier = container.read(notificationControllerProvider.notifier);
      notifier.enqueueForNodes(const [
        StoryNode(nodeId: 'd', type: NodeType.document, device: 'laptop',
            app: 'email', content: 'doc'),
      ]);
      await Future.delayed(const Duration(seconds: 7));
      expect(container.read(notificationControllerProvider), isNull);
    });
  });
}
