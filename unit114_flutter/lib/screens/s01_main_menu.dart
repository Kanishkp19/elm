import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/state/game_controller.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/cinematic.dart';
import '../widgets/shared_widgets.dart';

class MainMenuScreen extends ConsumerStatefulWidget {
  const MainMenuScreen({super.key});
  @override
  ConsumerState<MainMenuScreen> createState() => _MainMenuScreenState();
}

class _MainMenuScreenState extends ConsumerState<MainMenuScreen>
    with SingleTickerProviderStateMixin {
  bool _showDeleteConfirm = false;

  @override
  Widget build(BuildContext context) {
    final gameAsync = ref.watch(gameControllerProvider);
    final hasSave = gameAsync.whenOrNull(
      data: (state) => state.viewedNodeIds.isNotEmpty,
    ) ?? false;
    final saveProgress = gameAsync.whenOrNull(
      data: (state) {
        // Determine current chapter from the highest ch*_started flag
        var ch = 1;
        for (var i = 10; i >= 1; i--) {
          if (state.flags.contains('ch${i}_started')) { ch = i; break; }
        }
        return 'Chapter $ch of 10';
      },
    ) ?? '';

    return Scaffold(
      backgroundColor: AppColors.bgPrimary,
      body: Stack(
        children: [
          // Cinematic atmosphere — tungsten key light, grain, vignette.
          const Positioned.fill(child: Cinematic(child: SizedBox.expand())),

          // Corrugated storage-door texture over the mood layer.
          const Positioned.fill(child: _DoorTexture()),

          // Main content
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 24),

                // ── Title area (shrinks on short viewports instead of
                // overflowing) ───────────────────────────────────────────────
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: _TitleSection(hasSave: hasSave, saveProgress: saveProgress),
                  ),
                ).animate().fadeIn(duration: 800.ms).slideY(begin: -0.1, end: 0),

                const Spacer(),

                // ── Action list ─────────────────────────────────────────────
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (hasSave) ...[
                        _MenuAction(
                          label: 'Continue',
                          sublabel: saveProgress,
                          icon: Icons.play_arrow_rounded,
                          color: AppColors.accentBlue,
                          primary: true,
                          onTap: () {
                            final lastScreen = ref.read(gameControllerProvider.notifier).saveRow.lastActiveScreen;
                            context.go(lastScreen.isNotEmpty && lastScreen != '/' ? lastScreen : '/hub');
                          },
                        ).animate().fadeIn(delay: 200.ms, duration: 500.ms).slideX(begin: -0.05),
                        const SizedBox(height: 14),
                      ],
                      _MenuAction(
                        label: 'New Game',
                        icon: Icons.add_circle_outline_rounded,
                        color: hasSave ? AppColors.textSecondary : AppColors.accentBlue,
                        primary: !hasSave,
                        onTap: () {
                          if (hasSave) {
                            _showConfirmNewGame(context);
                          } else {
                            context.push('/cutscene');
                          }
                        },
                        onLongPress: hasSave ? () => _showConfirmNewGame(context) : null,
                      ).animate().fadeIn(delay: 300.ms, duration: 500.ms).slideX(begin: -0.05),
                      const SizedBox(height: 14),
                      _MenuAction(
                        label: 'Settings',
                        icon: Icons.tune_rounded,
                        color: AppColors.textMuted,
                        onTap: () => context.push('/settings'),
                      ).animate().fadeIn(delay: 400.ms, duration: 500.ms).slideX(begin: -0.05),
                    ],
                  ),
                ),

                const SizedBox(height: 48),

                // Version / credits
                Text(
                  'UNIT 114  ·  BUILD 1.0.0',
                  style: AppTheme.uiLabel.copyWith(fontSize: 11),
                ).animate().fadeIn(delay: 600.ms),

                const SizedBox(height: 28),
              ],
            ),
          ),

          // Delete confirm dialog
          if (_showDeleteConfirm)
            _DeleteConfirmOverlay(
              onCancel: () => setState(() => _showDeleteConfirm = false),
              onConfirm: () async {
                await ref.read(gameControllerProvider.notifier).newGame();
                setState(() => _showDeleteConfirm = false);
                if (mounted) context.go('/cutscene');
              },
            ),
        ],
      ),
    );
  }

  void _showConfirmNewGame(BuildContext context) {
    setState(() => _showDeleteConfirm = true);
  }
}

// ── Corrugated storage-door texture ────────────────────────────────────────────
class _DoorTexture extends StatelessWidget {
  const _DoorTexture();
  @override
  Widget build(BuildContext context) {
    return const IgnorePointer(
      child: CustomPaint(size: Size.infinite, painter: _VerticalLinesPainter()),
    );
  }
}

class _VerticalLinesPainter extends CustomPainter {
  const _VerticalLinesPainter();
  @override
  void paint(Canvas canvas, Size size) {
    const spacing = 30.0;
    for (double x = 0; x < size.width; x += spacing) {
      // Each ridge: a bright edge and a shadow edge → embossed corrugation.
      canvas.drawLine(Offset(x, 0), Offset(x, size.height),
          Paint()..color = const Color(0x0AFFFFFF)..strokeWidth = 1);
      canvas.drawLine(Offset(x + 1.5, 0), Offset(x + 1.5, size.height),
          Paint()..color = const Color(0x14000000)..strokeWidth = 1.5);
    }
  }

  @override
  bool shouldRepaint(_) => false;
}

// ── Title section ─────────────────────────────────────────────────────────────
class _TitleSection extends StatelessWidget {
  const _TitleSection({required this.hasSave, required this.saveProgress});
  final bool hasSave;
  final String saveProgress;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Unit number — the storage unit label
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.accentGold.withOpacity(0.5), width: 1),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            'STORAGE UNIT',
            style: GoogleFonts.sora(
              fontSize: 11, fontWeight: FontWeight.w700,
              color: AppColors.accentGold, letterSpacing: 3,
            ),
          ),
        ),

        const SizedBox(height: 20),

        // Main title — stencilled unit number glowing under the lamp.
        Stack(
          alignment: Alignment.center,
          children: [
            // Warm halo bleeding off the numerals.
            Container(
              width: 220,
              height: 140,
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  colors: [AppColors.accentGold.withOpacity(0.12), Colors.transparent],
                ),
              ),
            ),
            ShaderMask(
              shaderCallback: (bounds) => const LinearGradient(
                colors: [Color(0xFFF6F1E7), Color(0xFF8A8298)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ).createShader(bounds),
              child: Text(
                '114',
                style: GoogleFonts.crimsonText(
                  fontSize: 104,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: -4,
                  height: 0.9,
                  shadows: [
                    Shadow(color: AppColors.accentGold.withOpacity(0.25), blurRadius: 32),
                    const Shadow(color: Colors.black, blurRadius: 8, offset: Offset(0, 4)),
                  ],
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 8),

        // Subtitle
        Text(
          'A MULTI-DEVICE MYSTERY',
          style: GoogleFonts.sora(
            fontSize: 12, fontWeight: FontWeight.w400,
            color: AppColors.textMuted, letterSpacing: 3,
          ),
        ),

        const SizedBox(height: 24),

        // Decorative divider
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(width: 40, height: 1, color: AppColors.border),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 10),
              width: 5, height: 5,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.accentGold,
              ),
            ),
            Container(width: 40, height: 1, color: AppColors.border),
          ],
        ),
      ],
    );
  }
}

// ── Menu action row ───────────────────────────────────────────────────────────
class _MenuAction extends StatefulWidget {
  const _MenuAction({
    required this.label,
    required this.onTap,
    this.sublabel,
    required this.icon,
    required this.color,
    this.primary = false,
    this.onLongPress,
  });
  final String label;
  final String? sublabel;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;
  final IconData icon;
  final Color color;
  final bool primary;

  @override
  State<_MenuAction> createState() => _MenuActionState();
}

class _MenuActionState extends State<_MenuAction>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 80));
    _scale = Tween(begin: 1.0, end: 0.97).animate(_ctrl);
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _ctrl.forward(),
      onTapUp: (_) { _ctrl.reverse(); widget.onTap(); },
      onTapCancel: () => _ctrl.reverse(),
      onLongPress: widget.onLongPress,
      child: ScaleTransition(
        scale: _scale,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            color: widget.primary
                ? widget.color.withOpacity(0.12)
                : AppColors.bgSurface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: widget.primary
                  ? widget.color.withOpacity(0.5)
                  : AppColors.border,
              width: widget.primary ? 1.5 : 1,
            ),
            boxShadow: widget.primary
                ? [BoxShadow(color: widget.color.withOpacity(0.15), blurRadius: 24, offset: const Offset(0, 6))]
                : null,
          ),
          child: Row(
            children: [
              Container(
                width: 40, height: 40,
                decoration: BoxDecoration(
                  color: widget.color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(widget.icon, color: widget.color, size: 20),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.label,
                      style: GoogleFonts.sora(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: widget.primary ? widget.color : AppColors.textPrimary,
                      ),
                    ),
                    if (widget.sublabel != null) ...[
                      const SizedBox(height: 2),
                      Text(widget.sublabel!, style: GoogleFonts.sora(
                        fontSize: 12, color: AppColors.textMuted,
                      )),
                    ],
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                color: widget.primary ? widget.color : AppColors.textMuted,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Delete confirm overlay ────────────────────────────────────────────────────
class _DeleteConfirmOverlay extends StatelessWidget {
  const _DeleteConfirmOverlay({required this.onCancel, required this.onConfirm});
  final VoidCallback onCancel;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.overlayDark,
      child: Center(
        child: Container(
          margin: const EdgeInsets.all(32),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.bgCard,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.accentRed.withOpacity(0.4)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 52, height: 52,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.accentRed.withOpacity(0.12),
                ),
                child: const Icon(Icons.warning_amber_rounded, color: AppColors.accentRed, size: 28),
              ),
              const SizedBox(height: 16),
              Text('Overwrite Save?', style: GoogleFonts.sora(
                fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textPrimary,
              )),
              const SizedBox(height: 8),
              Text(
                'Starting a new game will permanently erase your current save. This cannot be undone.',
                textAlign: TextAlign.center,
                style: GoogleFonts.sora(fontSize: 14, color: AppColors.textSecondary, height: 1.5),
              ),
              const SizedBox(height: 24),
              Row(children: [
                Expanded(
                  child: GestureDetector(
                    onTap: onCancel,
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      decoration: BoxDecoration(
                        color: AppColors.bgElevated,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text('Cancel', textAlign: TextAlign.center, style: GoogleFonts.sora(
                        fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.textSecondary,
                      )),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: GestureDetector(
                    onTap: onConfirm,
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      decoration: BoxDecoration(
                        color: AppColors.accentRed,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [BoxShadow(color: AppColors.accentRed.withOpacity(0.4), blurRadius: 16)],
                      ),
                      child: Text('Start Fresh', textAlign: TextAlign.center, style: GoogleFonts.sora(
                        fontSize: 15, fontWeight: FontWeight.w600, color: Colors.white,
                      )),
                    ),
                  ),
                ),
              ]),
            ],
          ),
        ),
      ),
    ).animate().fadeIn(duration: 200.ms);
  }
}
