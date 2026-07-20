import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/state/game_controller.dart';
import '../core/story_engine/story_node.dart';
import '../theme/app_colors.dart';
import '../widgets/puzzle_widget.dart';
import 'dart:math' as math;

// ── Laptop Video Editor Sim ────────────────────────────────────────────────────
// Clip bin = unlocked `video` nodes (Ch4). The corrupted clip's repaired state
// is the `untitled07_repaired` story flag, set by the Ch6 three-device puzzle.
class LaptopVideoEditorScreen extends ConsumerStatefulWidget {
  const LaptopVideoEditorScreen({super.key});
  @override
  ConsumerState<LaptopVideoEditorScreen> createState() =>
      _LaptopVideoEditorScreenState();
}

/// Clip-bin display names per node (filename style); transcript/description
/// comes from the node content.
const _clipMeta = <String, String>{
  'ch4_clip_millworker': 'interview_millworker_01.mp4',
  'ch4_clip_flyer': 'bulletin_board_flyer.mp4',
  'ch4_clip_canal': 'canal_bwalk.mp4',
  'ch4_clip_corrupted': 'UNTITLED_07.mp4 — [repair required]',
  'ch6_puzzle_repair': 'REPAIR PROMPT — enter source timestamp',
  'ch6_recovered_footage': 'UNTITLED_07.mp4 — RECOVERED',
};

class _LaptopVideoEditorScreenState
    extends ConsumerState<LaptopVideoEditorScreen> with TickerProviderStateMixin {
  int _selectedClipIndex = 0;
  bool _isPlaying = false;
  double _playPosition = 0;
  bool _glitching = false;

  late AnimationController _glitchCtrl;
  late AnimationController _playCtrl;

  List<_VideoClip> _clipsFrom(List<StoryNode> nodes) => [
        for (final n in nodes)
          _VideoClip(
            id: n.nodeId,
            label: _clipMeta[n.nodeId] ?? (n.content ?? 'clip'),
            duration: '',
            corrupted: n.nodeId == 'ch4_clip_corrupted',
          ),
      ];

  @override
  void initState() {
    super.initState();
    _glitchCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 120));
    _playCtrl = AnimationController(vsync: this, duration: const Duration(seconds: 30))
      ..addListener(() => setState(() => _playPosition = _playCtrl.value));
  }

  @override
  void dispose() { _glitchCtrl.dispose(); _playCtrl.dispose(); super.dispose(); }

  List<_VideoClip> _clips = const [];

  void _selectClip(int i) {
    // Viewing a clip node fires its effects (e.g. corrupted clip pins the
    // "unrecoverable (for now)" card; recovered footage sets hr_spike_resolved).
    ref.read(gameControllerProvider.notifier).viewNode(_clips[i].id);
    setState(() {
      _selectedClipIndex = i;
      _isPlaying = false;
      _playPosition = 0;
    });
    _playCtrl.reset();
  }

  void _togglePlay() {
    final clip = _clips[_selectedClipIndex];
    final repaired = ref.read(hasFlagProvider('untitled07_repaired'));
    if (clip.corrupted && !repaired) {
      // Glitch effect
      _triggerGlitch();
      return;
    }
    setState(() => _isPlaying = !_isPlaying);
    if (_isPlaying) {
      _playCtrl.forward(from: _playPosition);
    } else {
      _playCtrl.stop();
    }
  }

  void _triggerGlitch() async {
    setState(() => _glitching = true);
    await _glitchCtrl.forward(from: 0);
    await Future.delayed(const Duration(milliseconds: 300));
    if (mounted) setState(() => _glitching = false);
  }

  @override
  Widget build(BuildContext context) {
    _clips = _clipsFrom(
        ref.watch(unlockedNodesProvider(device: 'laptop', app: 'video')));
    final _corruptedClipRepaired = ref.watch(hasFlagProvider('untitled07_repaired'));
    if (_clips.isEmpty) {
      return const Scaffold(
        backgroundColor: Color(0xFF141420),
        body: Center(
          child: Text('No project files found',
              style: TextStyle(color: Colors.white38)),
        ),
      );
    }
    if (_selectedClipIndex >= _clips.length) _selectedClipIndex = 0;
    final selectedClip = _clips[_selectedClipIndex];

    return Scaffold(
      backgroundColor: const Color(0xFF141420),
      body: Column(
        children: [
          // Window chrome
          _VideoWindowBar(),

          Expanded(
            child: Column(
              children: [
                // ── Preview player ─────────────────────────────────────────
                Expanded(
                  flex: 3,
                  child: Stack(children: [
                    _PreviewPlayer(
                      clip: selectedClip,
                      isPlaying: _isPlaying,
                      position: _playPosition,
                      glitching: _glitching,
                      repaired: _corruptedClipRepaired,
                      onTogglePlay: _togglePlay,
                      onScrub: (v) {
                        setState(() => _playPosition = v);
                        _playCtrl.stop();
                        setState(() => _isPlaying = false);
                      },
                    ),
                    // Repair prompt overlays the corrupted clip once the Ch6
                    // puzzle node is unlocked (dashcam timestamp found).
                    if (selectedClip.corrupted &&
                        !_corruptedClipRepaired &&
                        _clips.any((c) => c.id == 'ch6_puzzle_repair'))
                      Positioned(
                        left: 16, right: 16, bottom: 16,
                        child: PuzzleWidget(puzzleNodeId: 'ch6_puzzle_repair'),
                      ),
                  ]),
                ),

                // ── Clip bin / timeline ────────────────────────────────────
                Container(
                  height: 130,
                  color: const Color(0xFF0E0E1A),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
                        child: Text('CLIP BIN', style: GoogleFonts.sora(
                          fontSize: 10, color: Colors.white.withOpacity(0.35), letterSpacing: 2,
                        )),
                      ),
                      Expanded(
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          itemCount: _clips.length,
                          itemBuilder: (ctx, i) => _ClipThumbnail(
                            clip: _clips[i],
                            isSelected: i == _selectedClipIndex,
                            repaired: _corruptedClipRepaired,
                            onTap: () => _selectClip(i),
                          ).animate(delay: Duration(milliseconds: i * 60)).fadeIn(duration: 200.ms),
                        ),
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

class _VideoClip {
  const _VideoClip({required this.id, required this.label, required this.duration, required this.corrupted});
  final String id, label, duration;
  final bool corrupted;
}

class _VideoWindowBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      color: const Color(0xFF262636),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(children: [
        Container(width: 12, height: 12, decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFFFF5F56))),
        const SizedBox(width: 6),
        Container(width: 12, height: 12, decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFFFFBD2E))),
        const SizedBox(width: 6),
        Container(width: 12, height: 12, decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFF27C93F))),
        const SizedBox(width: 16),
        Expanded(child: Center(
          child: Text('Jess Cole — Article Draft Project.fcp', style: GoogleFonts.sora(
            fontSize: 12, color: Colors.white.withOpacity(0.6),
          )),
        )),
        GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: const Icon(Icons.close, color: AppColors.textMuted, size: 16),
        ),
      ]),
    );
  }
}

// ── Preview player ─────────────────────────────────────────────────────────────
class _PreviewPlayer extends StatelessWidget {
  const _PreviewPlayer({
    required this.clip, required this.isPlaying, required this.position,
    required this.glitching, required this.repaired,
    required this.onTogglePlay, required this.onScrub,
  });
  final _VideoClip clip;
  final bool isPlaying, glitching, repaired;
  final double position;
  final VoidCallback onTogglePlay;
  final ValueChanged<double> onScrub;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      child: Stack(
        children: [
          // Video placeholder / glitch display
          SizedBox.expand(
            child: clip.corrupted && !repaired
                ? _GlitchDisplay(glitching: glitching)
                : _VideoPlaceholder(clip: clip, isPlaying: isPlaying, position: position),
          ),

          // Controls overlay (bottom)
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [Colors.black.withOpacity(0.9), Colors.transparent],
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Clip label
                  Text(
                    clip.corrupted && !repaired ? '⚠ CORRUPTED — Cannot play' : clip.label,
                    style: GoogleFonts.sora(
                      fontSize: 13, color: clip.corrupted && !repaired
                          ? AppColors.accentRed : Colors.white.withOpacity(0.8),
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Scrub bar
                  if (!clip.corrupted || repaired)
                    Slider(
                      value: position,
                      onChanged: onScrub,
                      activeColor: AppColors.accentBlue,
                      inactiveColor: Colors.white.withOpacity(0.2),
                    ),

                  // Transport row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _TransBtn(icon: Icons.skip_previous_rounded, onTap: () {}),
                      const SizedBox(width: 16),
                      GestureDetector(
                        onTap: onTogglePlay,
                        child: Container(
                          width: 52, height: 52,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: clip.corrupted && !repaired
                                ? AppColors.accentRed.withOpacity(0.3)
                                : Colors.white.withOpacity(0.12),
                          ),
                          child: Icon(
                            isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                            color: Colors.white, size: 30,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      _TransBtn(icon: Icons.skip_next_rounded, onTap: () {}),
                    ],
                  ),

                  // Duration
                  Text(clip.duration, style: GoogleFonts.sora(
                    fontSize: 11, color: Colors.white.withOpacity(0.35),
                  )),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _VideoPlaceholder extends StatelessWidget {
  const _VideoPlaceholder({required this.clip, required this.isPlaying, required this.position});
  final _VideoClip clip;
  final bool isPlaying;
  final double position;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF080810),
      child: Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(Icons.videocam_outlined, color: Colors.white.withOpacity(0.08), size: 64),
          const SizedBox(height: 12),
          Text(
            isPlaying ? 'PLAYING' : 'PAUSED',
            style: GoogleFonts.sora(
              fontSize: 10, color: Colors.white.withOpacity(0.2),
              letterSpacing: 3,
            ),
          ),
          // TODO: load actual video here
        ]),
      ),
    );
  }
}

class _GlitchDisplay extends StatefulWidget {
  const _GlitchDisplay({required this.glitching});
  final bool glitching;

  @override
  State<_GlitchDisplay> createState() => _GlitchDisplayState();
}

class _GlitchDisplayState extends State<_GlitchDisplay>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 200))
      ..repeat();
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, __) => CustomPaint(
        size: Size.infinite,
        painter: _GlitchPainter(t: _ctrl.value, active: widget.glitching),
      ),
    );
  }
}

class _GlitchPainter extends CustomPainter {
  _GlitchPainter({required this.t, required this.active});
  final double t;
  final bool active;

  @override
  void paint(Canvas canvas, Size size) {
    // Background
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height),
        Paint()..color = const Color(0xFF080808));

    if (!active) {
      // Static corruption lines
      final r = math.Random(42);
      final paint = Paint();
      for (int i = 0; i < 8; i++) {
        final y = r.nextDouble() * size.height;
        final w = r.nextDouble() * size.width * 0.8;
        final x = r.nextDouble() * size.width * 0.2;
        paint.color = Color.fromRGBO(
          r.nextInt(100), r.nextInt(200), r.nextInt(255),
          0.1 + r.nextDouble() * 0.2,
        );
        canvas.drawRect(Rect.fromLTWH(x, y, w, 2 + r.nextDouble() * 4), paint);
      }
      return;
    }

    // Active glitch
    final r = math.Random((t * 100).toInt());
    final paint = Paint();
    for (int i = 0; i < 20; i++) {
      final y = r.nextDouble() * size.height;
      final w = r.nextDouble() * size.width;
      final x = r.nextDouble() * size.width * 0.5 - w * 0.5;
      paint.color = Color.fromRGBO(
        r.nextInt(255), r.nextInt(100), r.nextInt(100),
        0.3 + r.nextDouble() * 0.5,
      );
      canvas.drawRect(Rect.fromLTWH(x, y, w, 1 + r.nextDouble() * 8), paint);
    }

    // Scanlines
    paint.color = Colors.white.withOpacity(0.05);
    for (double y = 0; y < size.height; y += 3) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint..strokeWidth = 1);
    }
  }

  @override
  bool shouldRepaint(_GlitchPainter o) => o.t != t || o.active != active;
}

class _ClipThumbnail extends StatelessWidget {
  const _ClipThumbnail({required this.clip, required this.isSelected, required this.repaired, required this.onTap});
  final _VideoClip clip;
  final bool isSelected, repaired;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isCorrupted = clip.corrupted && !repaired;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 110,
        margin: const EdgeInsets.only(right: 8, top: 4, bottom: 4),
        decoration: BoxDecoration(
          color: isCorrupted ? AppColors.accentRed.withOpacity(0.08) : AppColors.bgCard,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected
                ? AppColors.accentBlue
                : isCorrupted
                    ? AppColors.accentRed.withOpacity(0.4)
                    : AppColors.border,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Stack(
          children: [
            // Thumbnail area
            Positioned.fill(
              bottom: 30,
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
                child: isCorrupted
                    ? Container(
                        color: const Color(0xFF100808),
                        child: const Center(child: Icon(Icons.warning_amber_rounded, color: AppColors.accentRed, size: 24)),
                      )
                    : Container(
                        color: const Color(0xFF101020),
                        child: Center(child: Icon(Icons.videocam_outlined, color: Colors.white.withOpacity(0.1), size: 20)),
                      ),
              ),
            ),

            // Label
            Positioned(
              bottom: 0, left: 0, right: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 5),
                decoration: BoxDecoration(
                  color: isCorrupted ? AppColors.accentRed.withOpacity(0.12) : AppColors.bgElevated,
                  borderRadius: const BorderRadius.vertical(bottom: Radius.circular(8)),
                ),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(
                    clip.label,
                    style: GoogleFonts.sora(
                      fontSize: 9,
                      color: isCorrupted ? AppColors.accentRed : Colors.white.withOpacity(0.7),
                    ),
                    maxLines: 1, overflow: TextOverflow.ellipsis,
                  ),
                  Text(clip.duration, style: GoogleFonts.sora(
                    fontSize: 9, color: Colors.white.withOpacity(0.35),
                  )),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TransBtn extends StatelessWidget {
  const _TransBtn({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Icon(icon, color: Colors.white.withOpacity(0.5), size: 28),
  );
}
