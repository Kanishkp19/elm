import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

// ── Cinematic atmosphere ──────────────────────────────────────────────────────
// One wrapper that gives any screen the Elmwood-Trail "sitting at a desk under a
// single tungsten lamp" feel: warm key light, cold fill, film grain, vignette.
// Wrap a screen body in Cinematic(child: ...) and it inherits the whole mood.
class Cinematic extends StatelessWidget {
  const Cinematic({
    super.key,
    required this.child,
    this.warmKey = true,
    this.grain = true,
    this.vignette = true,
    this.keyAlignment = const Alignment(-0.55, -0.85),
  });

  final Widget child;
  final bool warmKey;   // tungsten desk-lamp pool, top-left
  final bool grain;     // static film grain
  final bool vignette;  // darkened corners → focuses the eye
  final Alignment keyAlignment;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // Base graded wash: cold shadow bottom-right, near-black overall.
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: Alignment(0.6, 0.9),
              radius: 1.4,
              colors: [Color(0xFF0A0B12), Color(0xFF050509)],
            ),
          ),
        ),

        // Warm tungsten key light — the single practical lamp on the desk.
        if (warmKey)
          Align(
            alignment: keyAlignment,
            child: FractionallySizedBox(
              widthFactor: 1.3,
              heightFactor: 0.9,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    radius: 0.7,
                    colors: [
                      AppColors.accentGold.withOpacity(0.10),
                      AppColors.accentGold.withOpacity(0.03),
                      Colors.transparent,
                    ],
                    stops: const [0, 0.4, 1],
                  ),
                ),
              ),
            ),
          ),

        // Cold investigative fill from the opposite corner.
        const Align(
          alignment: Alignment(0.95, 0.6),
          child: FractionallySizedBox(
            widthFactor: 0.9,
            heightFactor: 0.7,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  radius: 0.6,
                  colors: [Color(0x144C8EF5), Colors.transparent],
                ),
              ),
            ),
          ),
        ),

        child,

        // Grain + vignette sit on top of content but ignore pointers.
        if (grain)
          const IgnorePointer(
            child: CustomPaint(painter: _GrainPainter(), size: Size.infinite),
          ),
        if (vignette)
          const IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  radius: 1.1,
                  colors: [Colors.transparent, Color(0x00000000), Color(0x88000000)],
                  stops: [0.0, 0.65, 1.0],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

// Deterministic static grain — no per-frame repaint, cheap, reads as film stock.
class _GrainPainter extends CustomPainter {
  const _GrainPainter();
  @override
  void paint(Canvas canvas, Size size) {
    final rand = math.Random(114); // ponytail: fixed seed = stable grain, no jitter
    final light = Paint()..color = const Color(0x0AFFFFFF);
    final dark = Paint()..color = const Color(0x12000000);
    final count = (size.width * size.height / 900).clamp(0, 5000).toInt();
    for (int i = 0; i < count; i++) {
      final o = Offset(rand.nextDouble() * size.width, rand.nextDouble() * size.height);
      canvas.drawCircle(o, 0.6, rand.nextBool() ? light : dark);
    }
  }

  @override
  bool shouldRepaint(covariant _GrainPainter oldDelegate) => false;
}

// ── Scan-line overlay (screens that mimic a monitor/HUD) ──────────────────────
class ScanLines extends StatelessWidget {
  const ScanLines({super.key, this.opacity = 0.04});
  final double opacity;
  @override
  Widget build(BuildContext context) => IgnorePointer(
        child: CustomPaint(
          painter: _ScanLinePainter(opacity),
          size: Size.infinite,
        ),
      );
}

class _ScanLinePainter extends CustomPainter {
  const _ScanLinePainter(this.opacity);
  final double opacity;
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = Colors.black.withOpacity(opacity);
    for (double y = 0; y < size.height; y += 3) {
      canvas.drawRect(Rect.fromLTWH(0, y, size.width, 1), p);
    }
  }

  @override
  bool shouldRepaint(covariant _ScanLinePainter old) => old.opacity != opacity;
}
