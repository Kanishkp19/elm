import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/state/game_controller.dart';
import '../theme/app_colors.dart';

// ── Laptop Desktop ─────────────────────────────────────────────────────────────
// macOS-style dark desktop. Opening it marks the laptop intro node viewed; the
// Mail icon's "new" dot reflects unread unlocked email nodes.
class LaptopDesktopScreen extends ConsumerStatefulWidget {
  const LaptopDesktopScreen({super.key});
  @override
  ConsumerState<LaptopDesktopScreen> createState() => _LaptopDesktopScreenState();
}

class _LaptopDesktopScreenState extends ConsumerState<LaptopDesktopScreen> {
  static const _introNodeId = 'ch2_laptop_intro';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
        (_) => ref.read(gameControllerProvider.notifier).viewNode(_introNodeId));
  }

  String? _pendingOpen; // Icon being double-tapped

  @override
  Widget build(BuildContext context) {
    final unreadMail = ref
        .watch(unlockedNodesProvider(device: 'laptop', app: 'email'))
        .any((n) => !ref.watch(nodeViewedProvider(n.nodeId)));
    final _icons = <_DesktopIcon>[
      _DesktopIcon(label: 'Mail', icon: Icons.mail_outline, color: const Color(0xFF007AFF), route: '/laptop/email', locked: false, hasNew: unreadMail),
      _DesktopIcon(label: 'Safari', icon: Icons.language, color: const Color(0xFF34C759), route: '/laptop/browser', locked: false, hasNew: false),
      _DesktopIcon(label: 'Video Project', icon: Icons.video_collection_outlined, color: const Color(0xFFFF9500), route: '/laptop/video', locked: false, hasNew: false),
      _DesktopIcon(label: 'Locked Folder', icon: Icons.folder_outlined, color: const Color(0xFF8E8E93), route: '', locked: true, hasNew: false),
    ];
    return Scaffold(
      backgroundColor: AppColors.laptopBg,
      body: Stack(
        children: [
          // Desktop wallpaper
          _DesktopWallpaper(),

          // Menu bar
          Positioned(
            top: 0, left: 0, right: 0,
            child: _MacMenuBar(),
          ),

          // Icons (left edge column, like macOS)
          Positioned(
            top: 44, left: 0,
            bottom: 72,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: List.generate(_icons.length, (i) => _DesktopIconWidget(
                  icon: _icons[i],
                  isPending: _pendingOpen == _icons[i].label,
                  onDoubleTap: () {
                    if (_icons[i].locked || _icons[i].route.isEmpty) return;
                    setState(() => _pendingOpen = _icons[i].label);
                    Future.delayed(const Duration(milliseconds: 200), () {
                      if (mounted) {
                        setState(() => _pendingOpen = null);
                        context.push(_icons[i].route);
                      }
                    });
                  },
                ).animate(delay: Duration(milliseconds: i * 80)).fadeIn(duration: 300.ms)),
              ),
            ),
          ),

          // Dock (bottom)
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: _MacDock(context: context),
          ),

          // Back to hub
          Positioned(
            top: 44 + 12, right: 16,
            child: GestureDetector(
              onTap: () => context.pop(),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.06),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.white.withOpacity(0.08)),
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  const Icon(Icons.grid_view_rounded, color: Colors.white, size: 13),
                  const SizedBox(width: 5),
                  Text('Hub', style: GoogleFonts.sora(fontSize: 12, color: Colors.white)),
                ]),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DesktopWallpaper extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1A1A2E), Color(0xFF12121E), Color(0xFF0D0D18)],
          ),
        ),
        child: CustomPaint(painter: _WallpaperPainter()),
      ),
    );
  }
}

class _WallpaperPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Abstract dark brushwork
    final paint = Paint()
      ..color = const Color(0x05FFFFFF)
      ..strokeWidth = 80
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    final path = Path()
      ..moveTo(size.width * 0.1, size.height * 0.3)
      ..quadraticBezierTo(size.width * 0.5, size.height * 0.1, size.width * 0.9, size.height * 0.4)
      ..quadraticBezierTo(size.width * 0.7, size.height * 0.7, size.width * 0.2, size.height * 0.9);
    canvas.drawPath(path, paint);
  }
  @override
  bool shouldRepaint(_) => false;
}

// ── macOS Menu bar ─────────────────────────────────────────────────────────────
class _MacMenuBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      color: AppColors.laptopMenuBar.withOpacity(0.85),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          // Apple logo placeholder
          const Icon(Icons.apple, color: Colors.white, size: 16),
          const SizedBox(width: 16),
          Text('Jess Cole — MacBook Pro', style: GoogleFonts.sora(
            fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white,
          )),
          const Spacer(),
          // Right menu items
          Row(children: [
            Text('Tue Sep 23 9:41 AM', style: GoogleFonts.sora(
              fontSize: 12, color: Colors.white.withOpacity(0.7),
            )),
            const SizedBox(width: 10),
            const Icon(Icons.wifi, color: Colors.white, size: 14),
            const SizedBox(width: 6),
            const Icon(Icons.battery_full, color: Colors.white, size: 14),
          ]),
        ],
      ),
    );
  }
}

// ── Desktop icon ──────────────────────────────────────────────────────────────
class _DesktopIcon {
  const _DesktopIcon({
    required this.label, required this.icon, required this.color,
    required this.route, required this.locked, required this.hasNew,
  });
  final String label, route;
  final IconData icon;
  final Color color;
  final bool locked, hasNew;
}

class _DesktopIconWidget extends StatelessWidget {
  const _DesktopIconWidget({required this.icon, required this.isPending, required this.onDoubleTap});
  final _DesktopIcon icon;
  final bool isPending;
  final VoidCallback onDoubleTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onDoubleTap: onDoubleTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: isPending ? Colors.white.withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 56, height: 56,
                  decoration: BoxDecoration(
                    color: icon.locked ? AppColors.bgCard : icon.color,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: icon.locked
                            ? Colors.black.withOpacity(0.3)
                            : icon.color.withOpacity(0.3),
                        blurRadius: 8, offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: icon.locked
                      ? const Center(child: Icon(Icons.lock, color: AppColors.textMuted, size: 24))
                      : Center(child: Icon(icon.icon, color: Colors.white, size: 28)),
                ),
                if (icon.hasNew)
                  Positioned(
                    top: -3, right: -3,
                    child: Container(
                      width: 14, height: 14,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle, color: AppColors.phoneRed,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            SizedBox(
              width: 68,
              child: Text(
                icon.label, textAlign: TextAlign.center, maxLines: 2,
                style: GoogleFonts.sora(
                  fontSize: 10,
                  color: icon.locked ? Colors.white.withOpacity(0.3) : Colors.white.withOpacity(0.85),
                  shadows: [const Shadow(color: Colors.black, blurRadius: 4)],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── macOS Dock ────────────────────────────────────────────────────────────────
class _MacDock extends StatelessWidget {
  const _MacDock({required this.context});
  final BuildContext context;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(40, 0, 40, 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.07),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.07)),
        boxShadow: [const BoxShadow(color: Color(0x33000000), blurRadius: 20)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _DockItem(icon: Icons.mail_outline, color: const Color(0xFF007AFF), label: 'Mail', onTap: () => context.push('/laptop/email')),
          _DockItem(icon: Icons.language, color: const Color(0xFF34C759), label: 'Safari', onTap: () => context.push('/laptop/browser')),
          _DockItem(icon: Icons.video_collection_outlined, color: const Color(0xFFFF9500), label: 'Project', onTap: () => context.push('/laptop/video')),
          _DockItem(icon: Icons.folder_outlined, color: const Color(0xFF8E8E93), label: 'Finder', onTap: () {}),
        ],
      ),
    );
  }
}

class _DockItem extends StatelessWidget {
  const _DockItem({required this.icon, required this.color, required this.label, required this.onTap});
  final IconData icon;
  final Color color;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Tooltip(
        message: label,
        child: Container(
          width: 48, height: 48,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [BoxShadow(color: color.withOpacity(0.35), blurRadius: 8, offset: const Offset(0, 3))],
          ),
          child: Icon(icon, color: Colors.white, size: 24),
        ),
      ),
    );
  }
}
