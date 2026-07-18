import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/state/game_controller.dart';
import '../theme/app_colors.dart';
import '../widgets/shared_widgets.dart';

// ── Phone Home Screen ─────────────────────────────────────────────────────────
// App launcher grid. Real phone home-screen conventions, dark mode iOS style.
// Badge counts = unlocked-but-unviewed nodes per app (live from game state).
class PhoneHomeScreen extends ConsumerWidget {
  const PhoneHomeScreen({super.key});

  /// Unlocked nodes for a phone app that haven't been viewed yet.
  int _unread(WidgetRef ref, String app) => ref
      .watch(unlockedNodesProvider(device: 'phone', app: app))
      .where((n) => !ref.watch(nodeViewedProvider(n.nodeId)))
      .length;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final apps = [
      _AppIcon(label: 'Messages', icon: Icons.chat_bubble, color: const Color(0xFF34C759), route: '/phone/messages', badge: _unread(ref, 'messages')),
      _AppIcon(label: 'Photos', icon: Icons.photo_library, color: const Color(0xFF007AFF), route: '/phone/gallery', badge: _unread(ref, 'gallery')),
      _AppIcon(label: 'Voice Memos', icon: Icons.mic, color: const Color(0xFFFF3B30), route: '/phone/voicememo', badge: _unread(ref, 'voicememo')),
      const _AppIcon(label: 'Notes', icon: Icons.sticky_note_2, color: Color(0xFFFFCC00), route: '', badge: 0, locked: true),
      const _AppIcon(label: 'Safari', icon: Icons.language, color: Color(0xFF007AFF), route: '', badge: 0, locked: true),
      const _AppIcon(label: 'Settings', icon: Icons.settings, color: Color(0xFF8E8E93), route: '/settings', badge: 0),
    ];
    
    return Scaffold(
      backgroundColor: AppColors.phoneBg,
      body: Stack(
        children: [
          // Phone wallpaper gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF0D0D1A), Color(0xFF04040C), Color(0xFF0A0A15)],
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                const FakeStatusBar(),
                const SizedBox(height: 8),

                // Date widget
                _DateWidget().animate().fadeIn(duration: 400.ms),

                const SizedBox(height: 28),

                // App grid
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      mainAxisSpacing: 20,
                      crossAxisSpacing: 16,
                      childAspectRatio: 0.75,
                    ),
                    itemCount: apps.length,
                    itemBuilder: (ctx, i) => _AppIconWidget(
                      app: apps[i],
                      onTap: apps[i].route.isEmpty ? null : () => ctx.push(apps[i].route),
                    ).animate(delay: Duration(milliseconds: i * 50))
                        .fadeIn(duration: 300.ms)
                        .scale(begin: const Offset(0.7, 0.7), duration: 300.ms, curve: Curves.easeOut),
                  ),
                ),

                const Spacer(),

                // Dock
                _Dock(context: context),

                const SizedBox(height: 16),
              ],
            ),
          ),

          // Back to hub nav bar at very top
          Positioned(
            top: 0, left: 0, right: 0,
            child: SafeArea(
              bottom: false,
              child: Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.only(right: 16, top: 48),
                  child: GestureDetector(
                    onTap: () => context.pop(),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        const Icon(Icons.grid_view_rounded, color: Colors.white, size: 14),
                        const SizedBox(width: 4),
                        Text('Hub', style: GoogleFonts.sora(fontSize: 12, color: Colors.white)),
                      ]),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AppIcon {
  const _AppIcon({
    required this.label,
    required this.icon,
    required this.color,
    required this.route,
    required this.badge,
    this.locked = false,
  });
  final String label, route;
  final IconData icon;
  final Color color;
  final int badge;
  final bool locked;
}

class _AppIconWidget extends StatefulWidget {
  const _AppIconWidget({required this.app, required this.onTap});
  final _AppIcon app;
  final VoidCallback? onTap;

  @override
  State<_AppIconWidget> createState() => _AppIconWidgetState();
}

class _AppIconWidgetState extends State<_AppIconWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 100));
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _ctrl.forward(),
      onTapUp: (_) { _ctrl.reverse(); widget.onTap?.call(); },
      onTapCancel: () => _ctrl.reverse(),
      child: AnimatedBuilder(
        animation: _ctrl,
        builder: (_, __) => Transform.scale(
          scale: 1.0 - _ctrl.value * 0.1,
          child: Column(
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  // App icon
                  Container(
                    width: 60, height: 60,
                    decoration: BoxDecoration(
                      color: widget.app.locked
                          ? AppColors.bgCard
                          : widget.app.color,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: widget.app.locked
                              ? Colors.black.withOpacity(0.3)
                              : widget.app.color.withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: widget.app.locked
                        ? const Center(child: Icon(Icons.lock, color: AppColors.textMuted, size: 22))
                        : Center(child: Icon(widget.app.icon, color: Colors.white, size: 28)),
                  ),

                  // Badge
                  if (widget.app.badge > 0)
                    Positioned(
                      top: -4, right: -4,
                      child: Container(
                        width: 18, height: 18,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.phoneRed,
                        ),
                        child: Center(
                          child: Text(
                            '${widget.app.badge}',
                            style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                ],
              ),

              const SizedBox(height: 5),

              Text(
                widget.app.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.sora(
                  fontSize: 10,
                  color: widget.app.locked
                      ? Colors.white.withOpacity(0.3)
                      : Colors.white.withOpacity(0.85),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DateWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Text('TUE 23', style: GoogleFonts.sora(
        fontSize: 13, color: Colors.white.withOpacity(0.4), letterSpacing: 2,
      )),
    ]);
  }
}

class _Dock extends StatelessWidget {
  const _Dock({required this.context});
  final BuildContext context;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _DockApp(icon: Icons.phone, color: const Color(0xFF34C759), onTap: () {}),
          _DockApp(icon: Icons.chat_bubble, color: const Color(0xFF34C759), onTap: () => context.push('/phone/messages')),
          _DockApp(icon: Icons.photo_library, color: const Color(0xFF007AFF), onTap: () => context.push('/phone/gallery')),
          _DockApp(icon: Icons.camera_alt, color: const Color(0xFF1C1C1E), onTap: () {}),
        ],
      ),
    );
  }
}

class _DockApp extends StatelessWidget {
  const _DockApp({required this.icon, required this.color, required this.onTap});
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 52, height: 52,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [BoxShadow(color: color.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 3))],
        ),
        child: Icon(icon, color: Colors.white, size: 26),
      ),
    );
  }
}
