import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';

// ── Chapter Transition / Title Card ───────────────────────────────────────────
// Marks passage of in-fiction time. Centered text on otherwise empty screen.
// Tap anywhere to continue, or auto-advances.
class ChapterTransitionScreen extends StatefulWidget {
  // TODO(backend): receive chapterNumber, timeLabel, chapterTitle as params
  const ChapterTransitionScreen({
    super.key,
    this.chapterNumber = 4,
    this.timeLabel = 'Three weeks later.',
    this.chapterTitle = 'What the Water Knows',
    this.nextRoute = '/hub',
  });
  final int chapterNumber;
  final String timeLabel;
  final String chapterTitle;
  final String nextRoute;

  @override
  State<ChapterTransitionScreen> createState() => _ChapterTransitionScreenState();
}

class _ChapterTransitionScreenState extends State<ChapterTransitionScreen> {
  bool _dismissed = false;

  @override
  void initState() {
    super.initState();
    // Auto-advance after 4 seconds
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted && !_dismissed) _advance();
    });
  }

  void _advance() {
    if (_dismissed) return;
    _dismissed = true;
    context.pushReplacement(widget.nextRoute);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        onTap: _advance,
        behavior: HitTestBehavior.opaque,
        child: SizedBox.expand(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Time label
              Text(
                widget.timeLabel.toUpperCase(),
                style: GoogleFonts.sora(
                  fontSize: 11, color: Colors.white.withOpacity(0.35),
                  letterSpacing: 3, fontWeight: FontWeight.w400,
                ),
              ).animate().fadeIn(duration: 600.ms, delay: 200.ms),

              const SizedBox(height: 24),

              // Chapter number
              Text(
                'Chapter ${widget.chapterNumber}',
                style: GoogleFonts.sora(
                  fontSize: 14, color: AppColors.accentGold.withOpacity(0.7),
                  letterSpacing: 2,
                ),
              ).animate().fadeIn(duration: 600.ms, delay: 400.ms),

              const SizedBox(height: 8),

              // Chapter title
              Text(
                widget.chapterTitle,
                style: GoogleFonts.crimsonText(
                  fontSize: 38, fontWeight: FontWeight.w700,
                  color: Colors.white, fontStyle: FontStyle.italic,
                  letterSpacing: -0.5,
                ),
                textAlign: TextAlign.center,
              ).animate().fadeIn(duration: 800.ms, delay: 600.ms),

              const SizedBox(height: 48),

              // Decorative divider
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(width: 40, height: 1, color: Colors.white.withOpacity(0.15)),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    width: 4, height: 4,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withOpacity(0.3),
                    ),
                  ),
                  Container(width: 40, height: 1, color: Colors.white.withOpacity(0.15)),
                ],
              ).animate().fadeIn(duration: 400.ms, delay: 1000.ms),

              const SizedBox(height: 40),

              Text(
                'Tap to continue',
                style: GoogleFonts.sora(fontSize: 12, color: Colors.white.withOpacity(0.2)),
              ).animate().fadeIn(duration: 400.ms, delay: 1500.ms),
            ],
          ),
        ),
      ),
    );
  }
}
