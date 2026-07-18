import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/state/game_controller.dart';
import '../core/story_engine/story_node.dart';
import '../theme/app_colors.dart';
import '../widgets/shared_widgets.dart';
import 'dart:math' as math;

// ── Phone Voice Memo App ──────────────────────────────────────────────────────
// Recordings are the unlocked `voicememo` audio nodes; a node marked as a
// puzzle drives the reconstruction UI (Group 5). Selecting a memo marks it
// viewed (autosave + board pin).
class PhoneVoiceMemoScreen extends ConsumerStatefulWidget {
  const PhoneVoiceMemoScreen({super.key});
  @override
  ConsumerState<PhoneVoiceMemoScreen> createState() => _PhoneVoiceMemoScreenState();
}

class _PhoneVoiceMemoScreenState extends ConsumerState<PhoneVoiceMemoScreen> {
  _Memo? _activeMemo;

  void _select(_Memo m) {
    ref.read(gameControllerProvider.notifier).viewNode(m.id);
    setState(() => _activeMemo = m);
  }

  List<_Memo> _memos(List<StoryNode> nodes) => [
        for (final n in nodes)
          _Memo(
            id: n.nodeId,
            label: n.content ?? 'Recording',
            duration: '', date: '',
            isPuzzle: n.type == NodeType.puzzle,
            isLocked: false,
            transcript: n.type == NodeType.puzzle ? null : n.content,
          ),
      ];

  @override
  Widget build(BuildContext context) {
    final _memos = this._memos(
        ref.watch(unlockedNodesProvider(device: 'phone', app: 'voicememo')));
    return Scaffold(
      backgroundColor: AppColors.phoneBg,
      body: Column(
        children: [
          const FakeStatusBar(),
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 4, 16, 12),
            child: Row(children: [
              CupertinoBackButton(onTap: () {
                if (_activeMemo != null) {
                  setState(() => _activeMemo = null);
                } else {
                  Navigator.of(context).pop();
                }
              }),
              const Spacer(),
              Text(
                _activeMemo != null ? _activeMemo!.label : 'Voice Memos',
                style: GoogleFonts.sora(fontSize: 17, fontWeight: FontWeight.w600, color: Colors.white),
                maxLines: 1, overflow: TextOverflow.ellipsis,
              ),
              const Spacer(),
              const SizedBox(width: 60),
            ]),
          ),

          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 280),
              child: _activeMemo != null
                  ? _PlayerView(memo: _activeMemo!, onBack: () => setState(() => _activeMemo = null))
                  : _ListView(memos: _memos, onSelect: _select),
            ),
          ),
        ],
      ),
    );
  }
}

class _Memo {
  const _Memo({
    required this.id, required this.label, required this.duration,
    required this.date, required this.isPuzzle, required this.isLocked,
    required this.transcript,
  });
  final String id, label, duration, date;
  final bool isPuzzle, isLocked;
  final String? transcript;
}

// ── List view ─────────────────────────────────────────────────────────────────
class _ListView extends StatelessWidget {
  const _ListView({required this.memos, required this.onSelect});
  final List<_Memo> memos;
  final void Function(_Memo) onSelect;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: memos.length,
      separatorBuilder: (_, __) => Divider(
        color: Colors.white.withOpacity(0.06), height: 1, indent: 52,
      ),
      itemBuilder: (ctx, i) {
        final m = memos[i];
        return GestureDetector(
          onTap: m.isLocked ? null : () => onSelect(m),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 14),
            child: Row(children: [
              Container(
                width: 40, height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: m.isLocked
                      ? AppColors.bgCard
                      : m.isPuzzle
                          ? AppColors.accentGold.withOpacity(0.15)
                          : AppColors.phoneRed.withOpacity(0.12),
                ),
                child: Icon(
                  m.isLocked ? Icons.lock : m.isPuzzle ? Icons.build_outlined : Icons.mic,
                  color: m.isLocked
                      ? AppColors.textMuted
                      : m.isPuzzle ? AppColors.accentGold : AppColors.phoneRed,
                  size: 18,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(m.label, style: GoogleFonts.sora(
                    fontSize: 14, fontWeight: FontWeight.w500,
                    color: m.isLocked ? Colors.white.withOpacity(0.25) : Colors.white,
                  )),
                  const SizedBox(height: 2),
                  Row(children: [
                    Text(m.date, style: GoogleFonts.sora(
                      fontSize: 12, color: Colors.white.withOpacity(0.35),
                    )),
                    const SizedBox(width: 12),
                    Text(m.duration, style: GoogleFonts.sora(
                      fontSize: 12, color: m.isLocked
                          ? Colors.white.withOpacity(0.2) : Colors.white.withOpacity(0.5),
                    )),
                  ]),
                ]),
              ),
              if (!m.isLocked)
                Icon(Icons.chevron_right, color: Colors.white.withOpacity(0.2), size: 18),
            ]),
          ),
        ).animate(delay: Duration(milliseconds: i * 50)).fadeIn(duration: 250.ms);
      },
    );
  }
}

// ── Player view ───────────────────────────────────────────────────────────────
class _PlayerView extends StatefulWidget {
  const _PlayerView({required this.memo, required this.onBack});
  final _Memo memo;
  final VoidCallback onBack;

  @override
  State<_PlayerView> createState() => _PlayerViewState();
}

class _PlayerViewState extends State<_PlayerView>
    with SingleTickerProviderStateMixin {
  bool _isPlaying = false;
  double _position = 0.0; // 0–1
  late AnimationController _waveCtrl;

  // For puzzle mode: draggable fragment order
  late List<int> _fragmentOrder;
  final int _fragmentCount = 5;

  @override
  void initState() {
    super.initState();
    _waveCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 800))
      ..repeat(reverse: true);
    _fragmentOrder = List.generate(_fragmentCount, (i) => i)..shuffle();
  }

  @override
  void dispose() { _waveCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          // Recording info
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.bgCard,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(children: [
              // Title
              Text(widget.memo.label, style: GoogleFonts.sora(
                fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white,
              ), textAlign: TextAlign.center),
              const SizedBox(height: 4),
              Text(widget.memo.date, style: GoogleFonts.sora(
                fontSize: 12, color: Colors.white.withOpacity(0.4),
              )),
            ]),
          ),

          const SizedBox(height: 24),

          // Waveform
          widget.memo.isPuzzle
              ? _PuzzleWaveform(
                  fragmentOrder: _fragmentOrder,
                  fragmentCount: _fragmentCount,
                  onReorder: (newOrder) => setState(() => _fragmentOrder = newOrder),
                )
              : _Waveform(position: _position, waveCtrl: _waveCtrl, isPlaying: _isPlaying),

          const SizedBox(height: 16),

          // Progress
          if (!widget.memo.isPuzzle) ...[
            Slider(
              value: _position,
              onChanged: (v) => setState(() => _position = v),
              activeColor: AppColors.phoneRed,
              inactiveColor: Colors.white.withOpacity(0.15),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(_formatTime(_position * 257), style: GoogleFonts.sora(
                    fontSize: 12, color: Colors.white.withOpacity(0.4),
                  )),
                  Text(widget.memo.duration, style: GoogleFonts.sora(
                    fontSize: 12, color: Colors.white.withOpacity(0.4),
                  )),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],

          // Transport controls
          if (!widget.memo.isPuzzle)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _TransportBtn(icon: Icons.skip_previous_rounded, size: 36, onTap: () {}),
                const SizedBox(width: 24),
                GestureDetector(
                  onTap: () => setState(() => _isPlaying = !_isPlaying),
                  child: Container(
                    width: 64, height: 64,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle, color: AppColors.phoneRed,
                    ),
                    child: Icon(
                      _isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                      color: Colors.white, size: 36,
                    ),
                  ),
                ),
                const SizedBox(width: 24),
                _TransportBtn(icon: Icons.skip_next_rounded, size: 36, onTap: () {}),
              ],
            ),

          // Transcript (if available)
          if (widget.memo.transcript != null) ...[
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.accentGold.withOpacity(0.06),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.accentGold.withOpacity(0.2)),
              ),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('KEY TRANSCRIPT', style: GoogleFonts.sora(
                  fontSize: 10, color: AppColors.accentGold, letterSpacing: 2, fontWeight: FontWeight.w600,
                )),
                const SizedBox(height: 8),
                Text(widget.memo.transcript!, style: GoogleFonts.sora(
                  fontSize: 14, color: Colors.white.withOpacity(0.8),
                  fontStyle: FontStyle.italic, height: 1.5,
                )),
              ]),
            ),
          ],

          if (widget.memo.isPuzzle) ...[
            const SizedBox(height: 16),
            Text(
              'Drag segments to reconstruct the recording in correct order',
              textAlign: TextAlign.center,
              style: GoogleFonts.sora(fontSize: 12, color: AppColors.textMuted),
            ),
          ],

          const Spacer(),
          HintPill(onTap: () {}, tiersUsed: 0),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  String _formatTime(double seconds) {
    final s = seconds.toInt();
    return '${(s ~/ 60).toString().padLeft(1, '0')}:${(s % 60).toString().padLeft(2, '0')}';
  }
}

class _Waveform extends StatelessWidget {
  const _Waveform({required this.position, required this.waveCtrl, required this.isPlaying});
  final double position;
  final AnimationController waveCtrl;
  final bool isPlaying;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: waveCtrl,
      builder: (_, __) => CustomPaint(
        size: const Size(double.infinity, 80),
        painter: _WaveformPainter(
          position: position,
          animValue: waveCtrl.value,
          isPlaying: isPlaying,
        ),
      ),
    );
  }
}

class _WaveformPainter extends CustomPainter {
  _WaveformPainter({required this.position, required this.animValue, required this.isPlaying});
  final double position, animValue;
  final bool isPlaying;

  @override
  void paint(Canvas canvas, Size size) {
    final paintPlayed = Paint()..color = AppColors.phoneRed.withOpacity(0.9);
    final paintUnplayed = Paint()..color = Colors.white.withOpacity(0.2);

    final barCount = (size.width / 4).toInt();
    final playedBars = (barCount * position).toInt();
    final rand = math.Random(42);

    for (int i = 0; i < barCount; i++) {
      final baseH = rand.nextDouble() * 0.7 + 0.15;
      final animatedH = isPlaying && i == playedBars
          ? baseH + (animValue * 0.2)
          : baseH;
      final h = size.height * animatedH;
      final x = i * 4.0;
      final paint = i < playedBars ? paintPlayed : paintUnplayed;
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x, (size.height - h) / 2, 2.5, h),
          const Radius.circular(2),
        ),
        paint,
      );
    }

    // Playhead
    final headX = size.width * position;
    canvas.drawRect(Rect.fromLTWH(headX - 1, 0, 2, size.height),
        Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(_WaveformPainter o) =>
      o.position != position || o.animValue != animValue;
}

// ── Puzzle waveform (draggable fragments) ────────────────────────────────────
class _PuzzleWaveform extends StatelessWidget {
  const _PuzzleWaveform({required this.fragmentOrder, required this.fragmentCount, required this.onReorder});
  final List<int> fragmentOrder;
  final int fragmentCount;
  final void Function(List<int>) onReorder;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.accentGold.withOpacity(0.3)),
      ),
      child: ReorderableListView(
        scrollDirection: Axis.horizontal,
        onReorder: (oldIndex, newIndex) {
          final list = List<int>.from(fragmentOrder);
          if (newIndex > oldIndex) newIndex--;
          final item = list.removeAt(oldIndex);
          list.insert(newIndex, item);
          onReorder(list);
        },
        children: fragmentOrder.map((fragIndex) => _WaveFragment(
          key: ValueKey(fragIndex),
          index: fragIndex,
          fragmentCount: fragmentCount,
        )).toList(),
      ),
    );
  }
}

class _WaveFragment extends StatelessWidget {
  const _WaveFragment({super.key, required this.index, required this.fragmentCount});
  final int index, fragmentCount;

  @override
  Widget build(BuildContext context) {
    final rand = math.Random(index * 13);
    return Container(
      width: MediaQuery.of(context).size.width / fragmentCount - 6,
      margin: const EdgeInsets.symmetric(horizontal: 3, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.accentGold.withOpacity(0.08),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: AppColors.accentGold.withOpacity(0.3)),
      ),
      child: CustomPaint(
        painter: _FragmentPainter(seed: index, rand: rand),
      ),
    );
  }
}

class _FragmentPainter extends CustomPainter {
  _FragmentPainter({required this.seed, required this.rand});
  final int seed;
  final math.Random rand;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = AppColors.accentGold.withOpacity(0.6);
    final r = math.Random(seed);
    final barCount = (size.width / 5).toInt();
    for (int i = 0; i < barCount; i++) {
      final h = size.height * (r.nextDouble() * 0.6 + 0.2);
      final x = i * 5.0;
      canvas.drawRRect(
        RRect.fromRectAndRadius(Rect.fromLTWH(x, (size.height - h) / 2, 3, h), const Radius.circular(2)),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_) => false;
}

class _TransportBtn extends StatelessWidget {
  const _TransportBtn({required this.icon, required this.size, required this.onTap});
  final IconData icon;
  final double size;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Icon(icon, color: Colors.white.withOpacity(0.6), size: size),
    );
  }
}
