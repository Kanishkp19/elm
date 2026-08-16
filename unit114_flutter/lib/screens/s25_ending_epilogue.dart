import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';

// ── Ending Epilogue ────────────────────────────────────────────────────────────
// Full-bleed sequential montage. Mirrors Opening Cutscene structure.
// Three endings, each with distinct visual tone and pacing.
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/state/game_controller.dart';

class EndingEpilogueScreen extends ConsumerStatefulWidget {
  const EndingEpilogueScreen({super.key, this.ending = 'a'});
  final String ending;

  @override
  ConsumerState<EndingEpilogueScreen> createState() => _EndingEpilogueScreenState();
}

class _EndingEpilogueScreenState extends ConsumerState<EndingEpilogueScreen>
    with SingleTickerProviderStateMixin {
  int _frameIndex = 0;
  bool _showSkip = false;
  bool _isTransitioning = false;
  late final AnimationController _fadeCtrl;
  late final Animation<double> _fadeAnim;

  late final List<_EpilogueFrame> _frames;

  @override
  void initState() {
    super.initState();
    _frames = _getFrames(widget.ending);
    _fadeCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 800));
    _fadeAnim = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeInOut);
    _fadeCtrl.forward();

    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) setState(() => _showSkip = true);
    });
    _scheduleNext();
  }

  void _scheduleNext() {
    if (_frameIndex >= _frames.length - 1) return;
    Future.delayed(const Duration(seconds: 5), () {
      if (mounted) _advance();
    });
  }

  void _advance() {
    if (_isTransitioning) return;
    if (_frameIndex >= _frames.length - 1) { _finish(); return; }
    setState(() => _isTransitioning = true);
    _fadeCtrl.reverse().then((_) {
      if (mounted) {
        setState(() { _frameIndex++; _isTransitioning = false; });
        _fadeCtrl.forward();
        _scheduleNext();
      }
    });
  }

  void _finish() {
    ref.read(gameControllerProvider.notifier).viewNode('ch10_ending_${widget.ending}');
    context.go('/');
  }

  @override
  void dispose() { _fadeCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final frame = _frames[_frameIndex];
    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        onTap: _advance,
        child: Stack(
          children: [
            FadeTransition(
              opacity: _fadeAnim,
              child: _EpilogueFrameWidget(frame: frame, ending: widget.ending),
            ),

            // Frame dots
            Positioned(
              bottom: 55, left: 0, right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(_frames.length, (i) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: i == _frameIndex ? 24 : 6,
                  height: 6,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  decoration: BoxDecoration(
                    color: i == _frameIndex ? Colors.white : Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(3),
                  ),
                )),
              ),
            ),

            // Skip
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
                          border: Border.all(color: Colors.white.withOpacity(0.15)),
                        ),
                        child: Text('Skip', style: GoogleFonts.sora(
                          fontSize: 13, color: Colors.white.withOpacity(0.7),
                        )),
                      ),
                    ),
                  ),
                ),
              ).animate().fadeIn(duration: 400.ms),

            // Ending label
            Positioned(
              bottom: 28, left: 0, right: 0,
              child: Text(
                'Ending ${widget.ending.toUpperCase()}',
                textAlign: TextAlign.center,
                style: GoogleFonts.sora(
                  fontSize: 11, color: Colors.white.withOpacity(0.2), letterSpacing: 2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<_EpilogueFrame> _getFrames(String ending) {
    switch (ending) {
      case 'b':
        return [
          _EpilogueFrame(title: 'The Evidence Changes Hands', caption: 'Ellen Grant receives the files. The cleanup begins — quietly.', accent: const Color(0xFF4C8EF5), icon: Icons.folder_shared),
          _EpilogueFrame(title: "Danny Stays", caption: 'Ray Holt keeps his name. His life. He tells Cole the truth.', accent: const Color(0xFF34C759), icon: Icons.home),
          _EpilogueFrame(title: 'The Low Row', caption: 'Remediation begins six weeks later. No press release. No trial.', accent: const Color(0xFF888888), icon: Icons.water),
          _EpilogueFrame(title: 'Jess', caption: "She publishes something else. Under a different name. She doesn't stop.", accent: const Color(0xFF4C8EF5), icon: Icons.edit),
        ];
      case 'c':
        return [
          _EpilogueFrame(title: 'The Document Stays Buried', caption: "Sam removes the page with their father's signature.", accent: const Color(0xFF4A2A10), icon: Icons.delete_outline),
          _EpilogueFrame(title: 'The Case Runs Thin', caption: 'Ellen Grant acknowledges nothing. Her lawyers handle the rest.', accent: const Color(0xFF222222), icon: Icons.gavel),
          _EpilogueFrame(title: 'Jess Knows', caption: "She doesn't say it. But she knows.", accent: const Color(0xFF444444), icon: Icons.visibility_off),
          _EpilogueFrame(title: 'Some Things Stay Buried', caption: "Like father, like Sam.", accent: const Color(0xFF1A1010), icon: Icons.lock),
        ];
      default: // Ending A
        return [
          _EpilogueFrame(title: 'The Story Runs', caption: "Jess's investigation is published. National pick-up in 48 hours.", accent: const Color(0xFF4C8EF5), icon: Icons.newspaper),
          _EpilogueFrame(title: 'Ellen Grant', caption: 'Charged. Resigned. No comment from the Grant family lawyers.', accent: const Color(0xFFE03E3E), icon: Icons.gavel),
          _EpilogueFrame(title: 'Danny Marsh', caption: 'Ray Holt no longer exists. Danny comes forward. The town remembers.', accent: const Color(0xFFE8A020), icon: Icons.person),
          _EpilogueFrame(title: 'The Low Row', caption: 'State environmental agency begins independent investigation. 20 years late.', accent: const Color(0xFF34C759), icon: Icons.nature_people),
          _EpilogueFrame(title: "Sam's Father", caption: "T. Reid's name appears in the article — once. Footnote.", accent: const Color(0xFF8B5CF6), icon: Icons.history_edu),
          _EpilogueFrame(title: 'Unit 114', caption: 'Sold. Emptied. Lock cut. A different stranger buys it this time.', accent: const Color(0xFF4C8EF5), icon: Icons.storage),
        ];
    }
  }
}

class _EpilogueFrame {
  const _EpilogueFrame({required this.title, required this.caption, required this.accent, required this.icon});
  final String title, caption;
  final Color accent;
  final IconData icon;
}

class _EpilogueFrameWidget extends StatelessWidget {
  const _EpilogueFrameWidget({required this.frame, required this.ending});
  final _EpilogueFrame frame;
  final String ending;

  @override
  Widget build(BuildContext context) {
    // Ending C has desaturated, cold tone
    final isC = ending == 'c';

    return Container(
      color: Colors.black,
      child: Stack(
        children: [
          // Atmospheric glow
          Center(
            child: Container(
              width: 500, height: 500,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [frame.accent.withOpacity(isC ? 0.04 : 0.07), Colors.transparent],
                ),
              ),
            ),
          ),

          // Icon / illustration placeholder
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 100, height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: frame.accent.withOpacity(0.25), width: 1),
                  ),
                  child: Icon(frame.icon, color: frame.accent.withOpacity(isC ? 0.3 : 0.5), size: 44),
                ),
                const SizedBox(height: 60),
              ],
            ),
          ),

          // Bottom text
          Positioned(
            bottom: 80, left: 32, right: 32,
            child: Column(
              children: [
                Text(
                  frame.title,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.crimsonText(
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    color: Colors.white.withOpacity(isC ? 0.6 : 0.9),
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  frame.caption,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.sora(
                    fontSize: 14,
                    color: Colors.white.withOpacity(isC ? 0.35 : 0.55),
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),

          // Vignette
          Container(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment.center,
                radius: 1.3,
                colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
