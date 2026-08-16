import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/state/game_controller.dart';
import '../theme/app_colors.dart';
import '../widgets/shared_widgets.dart';

// ── Phone Lock Screen ─────────────────────────────────────────────────────────
// Passcode gate. Shows notifications. First entry requires puzzle solve.
// Subsequent entries from hub skip straight to home screen.
class PhoneLockScreen extends ConsumerStatefulWidget {
  const PhoneLockScreen({super.key});
  @override
  ConsumerState<PhoneLockScreen> createState() => _PhoneLockScreenState();
}

class _PhoneLockScreenState extends ConsumerState<PhoneLockScreen>
    with TickerProviderStateMixin {
  // The tote photo carries "04-17" on its back (gameplay_design.md §"First
  // puzzle") — the passcode is that date. Solving views the puzzle node,
  // which sets phone_unlocked + unlocks the phone device.
  static const String _correctCode = '0417';
  static const String _puzzleNodeId = 'ch1_phone_locked';
  String _entered = '';
  bool _unlocked = false;

  late final FocusNode _focusNode;
  late final AnimationController _shakeCtrl;
  late final Animation<double> _shake;
  late final AnimationController _unlockCtrl;
  late final Animation<double> _unlockFade;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    // Already solved on a previous session → skip the puzzle entirely.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && ref.read(hasFlagProvider('phone_unlocked'))) {
        context.pushReplacement('/phone/home');
      } else if (mounted) {
        _focusNode.requestFocus();
      }
    });
    _shakeCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
    _shake = TweenSequence([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: -10.0), weight: 1),
      TweenSequenceItem(tween: Tween(begin: -10.0, end: 10.0), weight: 2),
      TweenSequenceItem(tween: Tween(begin: 10.0, end: -6.0), weight: 2),
      TweenSequenceItem(tween: Tween(begin: -6.0, end: 0.0), weight: 1),
    ]).animate(CurvedAnimation(parent: _shakeCtrl, curve: Curves.easeOut));

    _unlockCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 600));
    _unlockFade = CurvedAnimation(parent: _unlockCtrl, curve: Curves.easeIn);
  }

  @override
  void dispose() {
    _focusNode.dispose();
    _shakeCtrl.dispose();
    _unlockCtrl.dispose();
    super.dispose();
  }

  void _onDigit(String digit) {
    if (_entered.length >= 4 || _unlocked) return;
    HapticFeedback.lightImpact();
    setState(() => _entered += digit);
    if (_entered.length == 4) _checkCode();
  }

  void _onDelete() {
    if (_entered.isEmpty || _unlocked) return;
    HapticFeedback.lightImpact();
    setState(() => _entered = _entered.substring(0, _entered.length - 1));
  }

  void _checkCode() async {
    if (_entered == _correctCode) {
      // Ensure ch1_intro_cutscene is viewed if missing so ch1_started is active
      if (!ref.read(hasFlagProvider('ch1_started'))) {
        await ref
            .read(gameControllerProvider.notifier)
            .viewNode('ch1_intro_cutscene');
      }
      // Unlock animation + persist: viewing the puzzle node sets
      // phone_unlocked and unlocks the phone device (autosaved).
      HapticFeedback.mediumImpact();
      setState(() => _unlocked = true);
      await ref
          .read(gameControllerProvider.notifier)
          .viewNode(_puzzleNodeId);
      await _unlockCtrl.forward();
      if (mounted) context.pushReplacement('/phone/home');
    } else {
      // Wrong — shake feedback
      HapticFeedback.heavyImpact();
      await _shakeCtrl.forward(from: 0);
      if (mounted) setState(() => _entered = '');
    }
  }

  @override
  Widget build(BuildContext context) {
    return KeyboardListener(
      focusNode: _focusNode,
      autofocus: true,
      onKeyEvent: (event) {
        if (event is KeyDownEvent) {
          final label = event.logicalKey.keyLabel;
          if (RegExp(r'^[0-9]$').hasMatch(label)) {
            _onDigit(label);
          } else if (event.logicalKey == LogicalKeyboardKey.backspace ||
                     event.logicalKey == LogicalKeyboardKey.delete) {
            _onDelete();
          }
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.phoneBg,
        body: Stack(
          children: [
            // Blurred background gradient (wallpaper simulation)
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF0D0D1A), Color(0xFF06060D), Color(0xFF0A0A12)],
                ),
              ),
            ),

            // Subtle background illustration (storage unit door bars)
            CustomPaint(size: Size.infinite, painter: _WallpaperPainter()),

          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 20),
                const FakeStatusBar(),

                const SizedBox(height: 24),

                // ── Date / Time ────────────────────────────────────────────
                _DateTimeDisplay().animate().fadeIn(duration: 600.ms),

                const SizedBox(height: 24),

                // ── Notification previews: unread unlocked messages ────────
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Consumer(builder: (_, ref, __) {
                    final unread = ref
                        .watch(unlockedNodesProvider(
                            device: 'phone', app: 'messages'))
                        .where((n) =>
                            !ref.watch(nodeViewedProvider(n.nodeId)))
                        .toList();
                    return Column(
                      children: [
                        for (final n in unread)
                          _NotificationPreview(
                            notif: _LockNotif(
                              sender: n.sender ?? 'Unknown Number',
                              preview: n.content ?? '',
                              time: '',
                            ),
                          ),
                      ],
                    );
                  }),
                ).animate().fadeIn(delay: 200.ms, duration: 500.ms).slideY(begin: 0.1),

                const Spacer(),

                // ── Passcode dots ─────────────────────────────────────────
                AnimatedBuilder(
                  animation: _shake,
                  builder: (_, __) => Transform.translate(
                    offset: Offset(_shake.value, 0),
                    child: _PasscodeDots(length: _entered.length),
                  ),
                ),

                const SizedBox(height: 32),

                // ── Keypad ────────────────────────────────────────────────
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: _Keypad(
                    onDigit: _onDigit,
                    onDelete: _onDelete,
                  ),
                ),

                const SizedBox(height: 28),

                // Face ID / biometric label
                Text(
                  'Enter Passcode',
                  style: GoogleFonts.sora(
                    fontSize: 13, color: Colors.white.withOpacity(0.4),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),

          // Unlock flash overlay
          if (_unlocked)
            FadeTransition(
              opacity: _unlockFade,
              child: Container(color: Colors.white),
            ),
        ],
      ),
    ),
    );
  }
}

class _WallpaperPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0x05FFFFFF)
      ..strokeWidth = 1;
    const spacing = 30.0;
    for (double y = 0; y < size.height; y += spacing) {
      for (double x = 0; x < size.width; x += spacing) {
        canvas.drawRect(Rect.fromLTWH(x, y, 28, 28), paint);
      }
    }
  }
  @override
  bool shouldRepaint(_) => false;
}

class _DateTimeDisplay extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          '9:41',
          style: GoogleFonts.sora(
            fontSize: 72, fontWeight: FontWeight.w200,
            color: Colors.white, height: 1,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Tuesday, September 23',
          style: GoogleFonts.sora(
            fontSize: 16, color: Colors.white.withOpacity(0.7),
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}

class _LockNotif {
  const _LockNotif({required this.sender, required this.preview, required this.time});
  final String sender, preview, time;
}

class _NotificationPreview extends StatelessWidget {
  const _NotificationPreview({required this.notif});
  final _LockNotif notif;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 10)],
      ),
      child: Row(
        children: [
          Container(
            width: 36, height: 36,
            decoration: BoxDecoration(
              color: AppColors.phoneAccent.withOpacity(0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.message, color: AppColors.phoneAccent, size: 18),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  Expanded(
                    child: Text(notif.sender, style: GoogleFonts.sora(
                      fontSize: 13, fontWeight: FontWeight.w600,
                      color: Colors.white.withOpacity(0.9),
                    )),
                  ),
                  Text(notif.time, style: GoogleFonts.sora(
                    fontSize: 11, color: Colors.white.withOpacity(0.4),
                  )),
                ]),
                const SizedBox(height: 2),
                Text(
                  notif.preview,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.sora(
                    fontSize: 12, color: Colors.white.withOpacity(0.45),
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

class _PasscodeDots extends StatelessWidget {
  const _PasscodeDots({required this.length});
  final int length;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(4, (i) => AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        width: 14, height: 14,
        margin: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: i < length ? Colors.white : Colors.transparent,
          border: Border.all(color: Colors.white.withOpacity(0.5), width: 1.5),
        ),
      )),
    );
  }
}

class _Keypad extends StatelessWidget {
  const _Keypad({required this.onDigit, required this.onDelete});
  final void Function(String) onDigit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final keys = [
      ['1', '2', '3'],
      ['4', '5', '6'],
      ['7', '8', '9'],
      ['', '0', 'del'],
    ];
    return Column(
      children: keys.map((row) => Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: row.map((key) => _KeyButton(
            label: key,
            onTap: key == 'del'
                ? () => onDelete()
                : key.isEmpty ? null
                : () => onDigit(key),
          )).toList(),
        ),
      )).toList(),
    );
  }
}

class _KeyButton extends StatefulWidget {
  const _KeyButton({required this.label, required this.onTap});
  final String label;
  final VoidCallback? onTap;

  @override
  State<_KeyButton> createState() => _KeyButtonState();
}

class _KeyButtonState extends State<_KeyButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 80));
  }
  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    if (widget.label.isEmpty) return const SizedBox(width: 72, height: 72);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: widget.onTap,
      onTapDown: (_) { if (widget.onTap != null) _ctrl.forward(); },
      onTapUp: (_) { _ctrl.reverse(); },
      onTapCancel: () => _ctrl.reverse(),
      child: AnimatedBuilder(
        animation: _ctrl,
        builder: (_, __) => Transform.scale(
          scale: 1.0 - _ctrl.value * 0.08,
          child: Container(
            width: 72, height: 72,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.12 - _ctrl.value * 0.05),
            ),
            child: Center(
              child: widget.label == 'del'
                  ? Icon(Icons.backspace_outlined, color: Colors.white.withOpacity(0.7), size: 22)
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(widget.label, style: GoogleFonts.sora(
                          fontSize: 28, fontWeight: FontWeight.w300,
                          color: Colors.white,
                        )),
                        // Subtle letter labels (like iOS keypad)
                        if (['2','3','4','5','6','7','8','9'].contains(widget.label))
                          Text(_keyLabels[widget.label]!, style: GoogleFonts.sora(
                            fontSize: 8, color: Colors.white.withOpacity(0.4),
                            letterSpacing: 1.5,
                          )),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }

  static const _keyLabels = {
    '2': 'ABC', '3': 'DEF', '4': 'GHI', '5': 'JKL',
    '6': 'MNO', '7': 'PQRS', '8': 'TUV', '9': 'WXYZ',
  };
}
