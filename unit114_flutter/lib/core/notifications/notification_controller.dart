import 'dart:async';
import 'dart:math';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../story_engine/story_node.dart';

part 'notification_controller.g.dart';

/// One in-app notification banner (TRD §6 / design.md §21). Offline-only:
/// these are custom overlay banners, not OS push. [route] is the deep-link
/// go_router path opened on tap; null falls back to the device hub.
class AppNotification {
  const AppNotification({
    required this.sender,
    required this.preview,
    required this.route,
  });

  final String sender;
  final String preview;
  final String? route;
}

/// Randomized delivery window so notifications "feel alive" (PRD) rather than
/// firing the instant a node unlocks. Tunable ceiling per design.
// ponytail: fixed 2–6s window; widen if playtesting says it feels robotic.
const _minDelay = Duration(seconds: 2);
const _maxDelayJitterMs = 4000;

/// Holds the single currently-visible banner and a FIFO backlog. Story code
/// pushes message-type unlocks here via [enqueue]; the overlay host watches
/// [state] and renders it. Kept separate from GameController so game-state
/// tests stay pure — enqueue is a no-op cost when nothing listens.
@Riverpod(keepAlive: true)
class NotificationController extends _$NotificationController {
  final _pending = <AppNotification>[];
  Timer? _timer;
  // ponytail: shared Random; deterministic seeding only matters if we test
  // the delay itself, which we don't.
  final _rng = Random();

  @override
  AppNotification? build() {
    ref.onDispose(() => _timer?.cancel());
    return null;
  }

  /// Enqueue banners for newly-unlocked message nodes. Non-message unlocks
  /// (documents, photos) don't ping — they surface as app badges instead,
  /// matching real OS behavior.
  void enqueueForNodes(Iterable<StoryNode> nodes) {
    for (final n in nodes) {
      if (n.type != NodeType.message) continue;
      _pending.add(AppNotification(
        sender: n.sender ?? 'Unknown Number',
        preview: _previewOf(n),
        route: routeForNode(n),
      ));
    }
    _scheduleNext();
  }

  /// Called by the overlay when the current banner is tapped or swiped away.
  void dismissCurrent() {
    state = null;
    _scheduleNext();
  }

  void _scheduleNext() {
    if (state != null || _pending.isEmpty || _timer != null) return;
    final delay = _minDelay + Duration(milliseconds: _rng.nextInt(_maxDelayJitterMs));
    _timer = Timer(delay, () {
      _timer = null;
      if (_pending.isEmpty) return;
      state = _pending.removeAt(0);
    });
  }

  /// First line of the node body, clipped to a notification-length teaser.
  static String _previewOf(StoryNode n) {
    final body = (n.content ?? '').trim();
    if (body.isEmpty) return 'New message';
    final firstLine = body.split('\n').first;
    return firstLine.length > 90 ? '${firstLine.substring(0, 90)}…' : firstLine;
  }

  /// Deep-link target for a node, from its device/app/thread routing fields.
  /// Mirrors the go_router paths in app_router.dart.
  static String? routeForNode(StoryNode n) {
    switch (n.device) {
      case 'phone':
        if (n.app == 'messages') {
          return n.threadId != null
              ? '/phone/messages/${n.threadId}'
              : '/phone/messages';
        }
        if (n.app == 'gallery') return '/phone/gallery';
        if (n.app == 'voicememo') return '/phone/voicememo';
        return '/phone/home';
      case 'laptop':
        if (n.app == 'email') return '/laptop/email';
        if (n.app == 'browser') return '/laptop/browser';
        if (n.app == 'video') return '/laptop/video';
        return '/laptop/desktop';
      case 'watch':
        return n.app == 'biometric' ? '/watch/bio' : '/watch/gps';
      case 'dashcam':
        return '/dashcam';
      case 'notebook':
        return '/notebook';
      default:
        return null;
    }
  }
}
