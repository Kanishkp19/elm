import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/app_router.dart';
import 'core/notifications/notification_controller.dart';
import 'screens/s21_notification_demo.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    systemNavigationBarColor: Colors.black,
    systemNavigationBarIconBrightness: Brightness.light,
  ));
  runApp(const ProviderScope(child: Unit114App()));
}

class Unit114App extends StatelessWidget {
  const Unit114App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Unit 114',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      routerConfig: appRouter,
      // System-wide notification overlay (TRD §6 / design.md §21): floats a
      // banner above whatever screen is active, without touching its layout.
      builder: (context, child) => _NotificationHost(child: child),
    );
  }
}

/// Watches [notificationControllerProvider] and renders the current banner
/// over the active route. Tap deep-links via go_router; swipe dismisses and
/// leaves the message unread (its app badge already reflects the unlock).
class _NotificationHost extends ConsumerWidget {
  const _NotificationHost({required this.child});
  final Widget? child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notif = ref.watch(notificationControllerProvider);
    return Stack(
      children: [
        if (child != null) child!,
        if (notif != null)
          NotificationBannerOverlay(
            // Keyed so a new banner restarts the slide/auto-dismiss animation.
            key: ValueKey('${notif.sender}:${notif.preview}'),
            sender: notif.sender,
            preview: notif.preview,
            onTap: () {
              ref.read(notificationControllerProvider.notifier).dismissCurrent();
              if (notif.route != null) appRouter.go(notif.route!);
            },
            onDismiss: () =>
                ref.read(notificationControllerProvider.notifier).dismissCurrent(),
          ),
      ],
    );
  }
}
