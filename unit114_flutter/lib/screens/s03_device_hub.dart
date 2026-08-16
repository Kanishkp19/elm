import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/state/game_controller.dart';
import '../core/story_engine/story_engine.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/cinematic.dart';
import '../widgets/shared_widgets.dart';

// ── Device Hub ────────────────────────────────────────────────────────────────
// The "table" — five physical devices arranged on a surface, non-grid layout.
// Evidence board as a corkboard leaning to the side.
class DeviceHubScreen extends ConsumerStatefulWidget {
  const DeviceHubScreen({super.key});
  @override
  ConsumerState<DeviceHubScreen> createState() => _DeviceHubScreenState();
}

// Static layout config (device positions/rotation/icons never change)
const _deviceMeta = <String, ({String label, String sublabel, IconData icon, String route, double rotation, Offset offset})>{
  'phone':    (label: "Jess's Phone",     sublabel: 'iPhone',                icon: Icons.smartphone, route: '/phone/lock', rotation: -4, offset: Offset(-60, -80)),
  'laptop':   (label: "Jess's Laptop",    sublabel: 'MacBook Pro',           icon: Icons.laptop_mac, route: '/laptop/desktop', rotation: 3, offset: Offset(60, -20)),
  'watch':    (label: 'Smartwatch',        sublabel: 'GPS + Biometrics',      icon: Icons.watch,       route: '/watch/gps',  rotation: -2, offset: Offset(-80, 80)),
  'dashcam':  (label: 'Dashcam SD Card',   sublabel: '32GB — Partial data',   icon: Icons.sd_card,     route: '/dashcam',    rotation: 6, offset: Offset(70, 100)),
  'notebook': (label: 'Notebook',          sublabel: 'Handwritten — shorthand', icon: Icons.menu_book, route: '/notebook',   rotation: -7, offset: Offset(0, 160)),
};

class _DeviceHubScreenState extends ConsumerState<DeviceHubScreen>
    with TickerProviderStateMixin {

  late final List<AnimationController> _pulseControllers;

  @override
  void initState() {
    super.initState();
    // One pulse controller per device slot (5 total)
    _pulseControllers = List.generate(_deviceMeta.length, (_) {
      return AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 1800),
      );
    });
  }

  @override
  void dispose() {
    for (final c in _pulseControllers) c.dispose();
    super.dispose();
  }

  void _onDeviceTap(_DeviceConfig device) {
    if (!device.unlocked) {
      HapticFeedback.lightImpact();
      // Non-modal "not yet" response — brief shake is handled by device widget
      return;
    }
    HapticFeedback.selectionClick();
    context.push(device.route);
  }

  @override
  Widget build(BuildContext context) {
    final gameState = ref.watch(gameControllerProvider).value;

    // Build live device configs from real state
    final deviceEntries = _deviceMeta.entries.toList();
    final devices = <_DeviceConfig>[];
    for (var i = 0; i < deviceEntries.length; i++) {
      final e = deviceEntries[i];
      final id = e.key;
      final meta = e.value;
      final unlocked = ref.watch(deviceUnlockedProvider(id));
      final allNodes = ref.watch(unlockedNodesProvider(device: id));
      final unreadCount = gameState == null ? 0 : allNodes.where(
        (n) => !gameState.viewedNodeIds.contains(n.nodeId),
      ).length;
      final hasUnread = unreadCount > 0;

      // Drive pulse animation based on real unread state
      if (hasUnread && !_pulseControllers[i].isAnimating) {
        _pulseControllers[i].repeat(reverse: true);
      } else if (!hasUnread && _pulseControllers[i].isAnimating) {
        _pulseControllers[i].stop();
        _pulseControllers[i].value = 0;
      }

      devices.add(_DeviceConfig(
        id: id,
        label: meta.label,
        sublabel: meta.sublabel,
        icon: meta.icon,
        route: meta.route,
        unlocked: unlocked,
        hasUnread: hasUnread,
        unreadCount: unreadCount,
        rotation: meta.rotation,
        offset: meta.offset,
      ));
    }

    return Scaffold(
      backgroundColor: AppColors.bgSecondary,
      body: Stack(
        children: [
          _TableBackground(),
          SafeArea(
            child: Column(
              children: [
                _HubTopBar(gameState: gameState),
                Expanded(
                  child: Stack(
                    children: [
                      ...List.generate(devices.length, (i) {
                        final d = devices[i];
                        return Positioned.fill(
                          child: Align(
                            alignment: Alignment(
                              d.offset.dx / 200,
                              d.offset.dy / 300,
                            ),
                            child: _DeviceObject(
                              device: d,
                              pulseCtrl: _pulseControllers[i],
                              onTap: () => _onDeviceTap(d),
                              animDelay: Duration(milliseconds: i * 80),
                            ),
                          ),
                        );
                      }),
                      Positioned(
                        right: 16,
                        top: 60,
                        child: _EvidenceBoardAccess(
                          onTap: () => context.push('/board'),
                        ).animate().fadeIn(delay: 500.ms).slideX(begin: 0.1),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Table background ──────────────────────────────────────────────────────────
class _TableBackground extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Cinematic(
      // Lamp sits upper-left over the desk; devices below catch its edge.
      keyAlignment: Alignment(-0.6, -0.7),
      child: IgnorePointer(
        child: CustomPaint(size: Size.infinite, painter: _TableGrainPainter()),
      ),
    );
  }
}

class _TableGrainPainter extends CustomPainter {
  const _TableGrainPainter();
  @override
  void paint(Canvas canvas, Size size) {
    // Faint horizontal wood-grain streaks on the desk surface.
    final paint = Paint()..color = const Color(0x08000000)..strokeWidth = 1;
    for (double y = 0; y < size.height; y += 5) {
      final wobble = (y % 17) - 8;
      canvas.drawLine(Offset(0, y), Offset(size.width, y + wobble * 0.15), paint);
    }
  }

  @override
  bool shouldRepaint(_) => false;
}

// ── Top bar ───────────────────────────────────────────────────────────────────
class _HubTopBar extends StatelessWidget {
  const _HubTopBar({this.gameState});
  final GameState? gameState;

  @override
  Widget build(BuildContext context) {
    // Determine current chapter from real flags
    var ch = 1;
    if (gameState != null) {
      for (var i = 10; i >= 1; i--) {
        if (gameState!.flags.contains('ch${i}_started')) { ch = i; break; }
      }
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
      child: Row(
        children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('CASE FILES', style: GoogleFonts.sora(
              fontSize: 10, color: AppColors.textMuted, letterSpacing: 3, fontWeight: FontWeight.w600,
            )),
            Text('Unit 114', style: GoogleFonts.crimsonText(
              fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.textPrimary,
            )),
          ]),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.bgCard,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.border),
            ),
            child: Text('Chapter $ch', style: GoogleFonts.sora(
              fontSize: 12, color: AppColors.textSecondary, fontWeight: FontWeight.w500,
            )),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () => context.push('/settings'),
            child: Container(
              width: 36, height: 36,
              decoration: BoxDecoration(
                color: AppColors.bgCard,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.border),
              ),
              child: const Icon(Icons.tune_rounded, color: AppColors.textMuted, size: 18),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Device object ─────────────────────────────────────────────────────────────
class _DeviceConfig {
  const _DeviceConfig({
    required this.id,
    required this.label,
    required this.sublabel,
    required this.icon,
    required this.route,
    required this.unlocked,
    required this.hasUnread,
    required this.unreadCount,
    required this.rotation,
    required this.offset,
  });
  final String id, label, sublabel, route;
  final IconData icon;
  final bool unlocked, hasUnread;
  final int unreadCount;
  final double rotation;
  final Offset offset;
}

class _DeviceObject extends StatefulWidget {
  const _DeviceObject({
    required this.device,
    required this.pulseCtrl,
    required this.onTap,
    required this.animDelay,
  });
  final _DeviceConfig device;
  final AnimationController pulseCtrl;
  final VoidCallback onTap;
  final Duration animDelay;

  @override
  State<_DeviceObject> createState() => _DeviceObjectState();
}

class _DeviceObjectState extends State<_DeviceObject>
    with SingleTickerProviderStateMixin {
  late final AnimationController _shakeCtrl;
  late final Animation<double> _shake;

  @override
  void initState() {
    super.initState();
    _shakeCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 400));
    _shake = TweenSequence([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: -6.0), weight: 1),
      TweenSequenceItem(tween: Tween(begin: -6.0, end: 6.0), weight: 2),
      TweenSequenceItem(tween: Tween(begin: 6.0, end: -4.0), weight: 2),
      TweenSequenceItem(tween: Tween(begin: -4.0, end: 0.0), weight: 1),
    ]).animate(CurvedAnimation(parent: _shakeCtrl, curve: Curves.easeOut));
  }

  @override
  void dispose() { _shakeCtrl.dispose(); super.dispose(); }

  void _handleTap() {
    if (!widget.device.unlocked) {
      HapticFeedback.lightImpact();
      _shakeCtrl.forward(from: 0);
      return;
    }
    widget.onTap();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([widget.pulseCtrl, _shake]),
      builder: (context, _) {
        final pulse = widget.pulseCtrl.value;
        return Transform.translate(
          offset: Offset(_shake.value, 0),
          child: GestureDetector(
            onTap: _handleTap,
            child: Transform.rotate(
              angle: widget.device.rotation * 3.14159 / 180,
              child: Container(
                width: 138,
                height: 96,
                decoration: AppDecorations.deskObject(
                  surface: widget.device.unlocked
                      ? AppColors.bgCard
                      : AppColors.bgSurface,
                  radius: 14,
                  lit: widget.device.hasUnread,
                  litColor: Color.lerp(
                    AppColors.accentBlue.withOpacity(0.4),
                    AppColors.accentBlue,
                    pulse,
                  )!,
                ),
                child: Stack(
                  children: [
                    // Locked overlay
                    if (!widget.device.unlocked)
                      const Positioned.fill(child: LockedOverlay()),

                    if (widget.device.unlocked)
                      Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Icon sits on a recessed lens/screen circle.
                            Container(
                              width: 40, height: 40,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: RadialGradient(colors: [
                                  (widget.device.hasUnread
                                          ? AppColors.accentBlue
                                          : AppColors.textSecondary)
                                      .withOpacity(0.14),
                                  Colors.transparent,
                                ]),
                              ),
                              child: Icon(
                                widget.device.icon,
                                color: widget.device.hasUnread
                                    ? AppColors.accentBlue
                                    : AppColors.textSecondary,
                                size: 26,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(widget.device.label, style: GoogleFonts.sora(
                              fontSize: 10, fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            )),
                            Text(widget.device.sublabel, style: GoogleFonts.sora(
                              fontSize: 9, color: AppColors.textMuted,
                            )),
                          ],
                        ),
                      ),

                    // Unread badge
                    if (widget.device.unreadCount > 0)
                      Positioned(
                        top: 8, right: 8,
                        child: UnreadBadge(count: widget.device.unreadCount),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ).animate(delay: widget.animDelay)
            .fadeIn(duration: 400.ms)
            .scale(begin: const Offset(0.85, 0.85), duration: 400.ms, curve: Curves.easeOut);
      },
    );
  }
}

// ── Evidence board access point ───────────────────────────────────────────────
class _EvidenceBoardAccess extends StatelessWidget {
  const _EvidenceBoardAccess({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 80,
        height: 110,
        decoration: BoxDecoration(
          color: AppColors.cork,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: AppColors.corkLight, width: 2),
          boxShadow: [
            const BoxShadow(color: Color(0x55000000), blurRadius: 12, offset: Offset(3, 5)),
          ],
        ),
        child: Stack(
          children: [
            // Cork texture lines
            CustomPaint(size: const Size(80, 110), painter: _CorkPainter()),

            // Push-pin at top
            Positioned(
              top: -4, left: 0, right: 0,
              child: Center(
                child: Container(
                  width: 12, height: 12,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.pinRed,
                  ),
                ),
              ),
            ),

            // Board label
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.push_pin, color: AppColors.accentRed, size: 18),
                const SizedBox(height: 4),
                Text(
                  'EVIDENCE\nBOARD',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.sora(
                    fontSize: 8, color: AppColors.accentGold,
                    fontWeight: FontWeight.w700, letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  width: 30, height: 1.5,
                  color: AppColors.accentRed.withOpacity(0.5),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CorkPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0x15FFFFFF)
      ..strokeWidth = 0.5;
    for (double y = 0; y < size.height; y += 8) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y + 2), paint);
    }
  }
  @override
  bool shouldRepaint(_) => false;
}
