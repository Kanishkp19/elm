import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/state/game_controller.dart';
import '../theme/app_colors.dart';

// ── Opening Cutscene Player ───────────────────────────────────────────────────
// Wordless establishing sequence: auction → unit → tote → phone lighting up.
// Full-bleed illustrated frames, auto-advancing, skip appears after 3s.
class OpeningCutsceneScreen extends ConsumerStatefulWidget {
  const OpeningCutsceneScreen({super.key});
  @override
  ConsumerState<OpeningCutsceneScreen> createState() => _OpeningCutsceneScreenState();
}

class _OpeningCutsceneScreenState extends ConsumerState<OpeningCutsceneScreen>
    with SingleTickerProviderStateMixin {
  int _frameIndex = 0;
  bool _showSkip = false;
  bool _isTransitioning = false;
  late final AnimationController _fadeCtrl;
  late final Animation<double> _fadeAnim;

  // TODO(backend): replace with actual illustrated frame assets
  static const _frames = [
    _CutsceneFrame(
      label: 'Auction House',
      caption: 'Millhaven Municipal Auction Hall — Unit 114',
      icon: Icons.gavel,
      accent: Color(0xFF4C8EF5),
      bg: Color(0xFF08080F),
    ),
    _CutsceneFrame(
      label: 'Storage Unit Door',
      caption: 'Lot 114 — Eight months unpaid',
      icon: Icons.storage,
      accent: Color(0xFFE8A020),
      bg: Color(0xFF0A0805),
    ),
    _CutsceneFrame(
      label: 'The Tote',
      caption: 'A plastic tote. A duffel bag.',
      icon: Icons.luggage,
      accent: Color(0xFF888888),
      bg: Color(0xFF070707),
    ),
    _CutsceneFrame(
      label: 'The Phone',
      caption: 'Then — a screen lights up.',
      icon: Icons.smartphone,
      accent: Color(0xFF4C8EF5),
      bg: Color(0xFF030309),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _fadeCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 600));
    _fadeAnim = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeInOut);
    _fadeCtrl.forward();

    // Show skip button after 3 seconds
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) setState(() => _showSkip = true);
    });

    // Auto-advance frames
    _scheduleNext();
  }

  void _scheduleNext() {
    final durations = [4000, 4500, 4000, 3500];
    if (_frameIndex >= _frames.length - 1) return;
    Future.delayed(Duration(milliseconds: durations[_frameIndex]), () {
      if (mounted) _advance();
    });
  }

  void _advance() {
    if (_isTransitioning) return;
    if (_frameIndex >= _frames.length - 1) {
      _finish();
      return;
    }
    setState(() => _isTransitioning = true);
    _fadeCtrl.reverse().then((_) {
      if (mounted) {
        setState(() {
          _frameIndex++;
          _isTransitioning = false;
        });
        _fadeCtrl.forward();
        _scheduleNext();
      }
    });
  }

  void _finish() {
    // Fire the opening node's effects (sets ch1_started, unlocks phone)
    ref.read(gameControllerProvider.notifier).viewNode('ch1_intro_cutscene');
    // Hard cut into Phone Lock Screen — last cutscene frame matches first lock screen frame
    context.go('/phone/lock');
  }

  @override
  void dispose() {
    _fadeCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final frame = _frames[_frameIndex];
    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        onTap: _advance,
        child: Stack(
          children: [
            // ── Full-bleed frame ────────────────────────────────────────────
            FadeTransition(
              opacity: _fadeAnim,
              child: _FrameContent(frame: frame, index: _frameIndex),
            ),

            // ── Frame progress dots ─────────────────────────────────────────
            Positioned(
              bottom: 60,
              left: 0, right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(_frames.length, (i) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: i == _frameIndex ? 24 : 6,
                  height: 6,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  decoration: BoxDecoration(
                    color: i == _frameIndex
                        ? Colors.white
                        : Colors.white.withOpacity(0.25),
                    borderRadius: BorderRadius.circular(3),
                  ),
                )),
              ),
            ),

            // ── Skip button (appears after 3s) ──────────────────────────────
            if (_showSkip)
              Positioned(
                top: 0, right: 0,
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: GestureDetector(
                      onTap: _finish,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.white.withOpacity(0.2)),
                        ),
                        child: Text('Skip', style: GoogleFonts.sora(
                          fontSize: 13, color: Colors.white.withOpacity(0.7),
                          fontWeight: FontWeight.w500,
                        )),
                      ),
                    ),
                  ),
                ),
              ).animate().fadeIn(duration: 400.ms),
          ],
        ),
      ),
    );
  }
}

class _CutsceneFrame {
  const _CutsceneFrame({
    required this.label,
    required this.caption,
    required this.icon,
    required this.accent,
    required this.bg,
  });
  final String label;
  final String caption;
  final IconData icon;
  final Color accent;
  final Color bg;
}

class _FrameContent extends StatelessWidget {
  const _FrameContent({required this.frame, required this.index});
  final _CutsceneFrame frame;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: frame.bg,
      child: Stack(
        children: [
          // Atmospheric radial glow
          Center(
            child: Container(
              width: 500, height: 500,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [frame.accent.withOpacity(0.08), Colors.transparent],
                ),
              ),
            ),
          ),

          // Grain texture overlay (simulated)
          CustomPaint(size: Size.infinite, painter: _GrainPainter(seed: index)),

          // Main frame illustration placeholder
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Icon stands in for illustrated frame asset
                Container(
                  width: 120, height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: frame.accent.withOpacity(0.3), width: 1),
                  ),
                  child: Icon(frame.icon, color: frame.accent.withOpacity(0.6), size: 52),
                ),

                const SizedBox(height: 60),
              ],
            ),
          ),

          // Bottom caption area
          Positioned(
            bottom: 90,
            left: 32, right: 32,
            child: Column(
              children: [
                // Scene label
                Text(
                  frame.label.toUpperCase(),
                  style: GoogleFonts.sora(
                    fontSize: 10, color: frame.accent.withOpacity(0.7),
                    letterSpacing: 3, fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                // Caption text
                Text(
                  frame.caption,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.crimsonText(
                    fontSize: 22,
                    color: Colors.white.withOpacity(0.85),
                    fontStyle: FontStyle.italic,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),

          // Vignette overlay
          Container(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment.center,
                radius: 1.2,
                colors: [Colors.transparent, Colors.black.withOpacity(0.6)],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GrainPainter extends CustomPainter {
  _GrainPainter({required this.seed});
  final int seed;

  @override
  void paint(Canvas canvas, Size size) {
    // Subtle grain — just a faint noise layer
    final paint = Paint()..color = Colors.white.withOpacity(0.015);
    final rand = seed * 137;
    for (int i = 0; i < 2000; i++) {
      final x = ((rand * (i + 1) * 9301 + 49297) % 233280) / 233280 * size.width;
      final y = ((rand * (i + 1) * 7919 + 48271) % 233280) / 233280 * size.height;
      canvas.drawCircle(Offset(x, y), 0.7, paint);
    }
  }

  @override
  bool shouldRepaint(_GrainPainter o) => o.seed != seed;
}
