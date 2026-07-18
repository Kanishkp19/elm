import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

// ── Fake status bar ───────────────────────────────────────────────────────────
class FakeStatusBar extends StatelessWidget {
  const FakeStatusBar({super.key, this.light = true, this.time = '9:41'});
  final bool light;
  final String time;

  @override
  Widget build(BuildContext context) {
    final color = light ? Colors.white : Colors.black;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(time, style: GoogleFonts.sora(
            fontSize: 15, fontWeight: FontWeight.w600, color: color,
          )),
          Row(children: [
            Icon(Icons.signal_cellular_alt, size: 16, color: color),
            const SizedBox(width: 4),
            Icon(Icons.wifi, size: 16, color: color),
            const SizedBox(width: 4),
            _BatteryIcon(color: color),
          ]),
        ],
      ),
    );
  }
}

class _BatteryIcon extends StatelessWidget {
  const _BatteryIcon({required this.color});
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Container(
        width: 22, height: 11,
        decoration: BoxDecoration(
          border: Border.all(color: color, width: 1),
          borderRadius: BorderRadius.circular(2),
        ),
        child: Row(children: [
          Expanded(
            flex: 7,
            child: Container(
              margin: const EdgeInsets.all(1.5),
              decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(1)),
            ),
          ),
          const Spacer(flex: 3),
        ]),
      ),
      Container(
        width: 2, height: 5,
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(1)),
      ),
    ]);
  }
}

// ── Unread badge ──────────────────────────────────────────────────────────────
class UnreadBadge extends StatelessWidget {
  const UnreadBadge({super.key, this.count = 0});
  final int count;

  @override
  Widget build(BuildContext context) {
    if (count == 0) return const SizedBox.shrink();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.phoneRed,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        count > 9 ? '9+' : '$count',
        style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700),
      ),
    );
  }
}

// ── Glow button ───────────────────────────────────────────────────────────────
class GlowButton extends StatefulWidget {
  const GlowButton({
    super.key,
    required this.label,
    required this.onTap,
    this.color = AppColors.accentBlue,
    this.outlined = false,
    this.icon,
    this.small = false,
  });
  final String label;
  final VoidCallback onTap;
  final Color color;
  final bool outlined;
  final IconData? icon;
  final bool small;

  @override
  State<GlowButton> createState() => _GlowButtonState();
}

class _GlowButtonState extends State<GlowButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 100));
    _scale = Tween(begin: 1.0, end: 0.95).animate(_ctrl);
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _ctrl.forward(),
      onTapUp: (_) { _ctrl.reverse(); widget.onTap(); },
      onTapCancel: () => _ctrl.reverse(),
      child: ScaleTransition(
        scale: _scale,
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: widget.small ? 16 : 24,
            vertical: widget.small ? 10 : 14,
          ),
          decoration: widget.outlined
              ? BoxDecoration(
                  border: Border.all(color: widget.color, width: 1.5),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [BoxShadow(color: widget.color.withOpacity(0.15), blurRadius: 16)],
                )
              : BoxDecoration(
                  color: widget.color,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [BoxShadow(color: widget.color.withOpacity(0.4), blurRadius: 20, offset: const Offset(0, 4))],
                ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.icon != null) ...[
                Icon(widget.icon, size: widget.small ? 16 : 18, color: widget.outlined ? widget.color : Colors.white),
                SizedBox(width: widget.small ? 6 : 8),
              ],
              Text(
                widget.label,
                style: GoogleFonts.sora(
                  fontSize: widget.small ? 13 : 15,
                  fontWeight: FontWeight.w600,
                  color: widget.outlined ? widget.color : Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Section divider ───────────────────────────────────────────────────────────
class SectionLabel extends StatelessWidget {
  const SectionLabel(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Container(width: 3, height: 14, decoration: BoxDecoration(
        color: AppColors.accentBlue, borderRadius: BorderRadius.circular(2),
      )),
      const SizedBox(width: 8),
      Text(text, style: AppTheme.uiLabel),
    ]);
  }
}

// ── Ambient glow overlay ──────────────────────────────────────────────────────
class AmbientGlow extends StatelessWidget {
  const AmbientGlow({super.key, required this.color, this.radius = 300, this.opacity = 0.08});
  final Color color;
  final double radius;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: radius * 2,
        height: radius * 2,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(colors: [color.withOpacity(opacity), Colors.transparent]),
        ),
      ),
    );
  }
}

// ── Back nav bar (used in device apps) ───────────────────────────────────────
class DeviceNavBar extends StatelessWidget implements PreferredSizeWidget {
  const DeviceNavBar({super.key, required this.title, this.actions, this.onBack});
  final String title;
  final List<Widget>? actions;
  final VoidCallback? onBack;

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: 56,
          child: Row(
            children: [
              CupertinoBackButton(onTap: onBack ?? () => Navigator.of(context).pop()),
              const SizedBox(width: 8),
              Expanded(
                child: Text(title, style: GoogleFonts.sora(
                  fontSize: 17, fontWeight: FontWeight.w600, color: AppColors.textPrimary,
                )),
              ),
              if (actions != null) ...actions!,
            ],
          ),
        ),
      ),
    );
  }
}

class CupertinoBackButton extends StatelessWidget {
  const CupertinoBackButton({super.key, this.onTap});
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ?? () => Navigator.of(context).pop(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          const Icon(Icons.chevron_left, color: AppColors.phoneAccent, size: 24),
          Text('Back', style: GoogleFonts.sora(fontSize: 17, color: AppColors.phoneAccent)),
        ]),
      ),
    );
  }
}

// ── Locked overlay for inert devices ─────────────────────────────────────────
class LockedOverlay extends StatelessWidget {
  const LockedOverlay({super.key, this.label = 'Locked'});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.bgPrimary.withOpacity(0.75),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        const Icon(Icons.lock_outline, color: AppColors.textMuted, size: 28),
        const SizedBox(height: 8),
        Text(label, style: GoogleFonts.sora(fontSize: 11, color: AppColors.textMuted, letterSpacing: 0.5)),
      ]),
    );
  }
}

// ── Hint pill ────────────────────────────────────────────────────────────────
class HintPill extends StatelessWidget {
  const HintPill({super.key, required this.onTap, this.tiersUsed = 0});
  final VoidCallback onTap;
  final int tiersUsed;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: AppColors.bgElevated,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.accentGold.withOpacity(0.4)),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(Icons.lightbulb_outline, color: AppColors.accentGold, size: 14),
          const SizedBox(width: 5),
          Text(
            tiersUsed == 0 ? 'Hint' : 'Hint ${tiersUsed + 1}',
            style: GoogleFonts.sora(fontSize: 12, color: AppColors.accentGold, fontWeight: FontWeight.w600),
          ),
          if (tiersUsed > 0) ...[
            const SizedBox(width: 5),
            Row(children: List.generate(3, (i) => Container(
              width: 5, height: 5,
              margin: const EdgeInsets.only(right: 2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: i < tiersUsed ? AppColors.accentGold : AppColors.textMuted,
              ),
            ))),
          ],
        ]),
      ),
    );
  }
}

// ── Typing indicator ─────────────────────────────────────────────────────────
class TypingIndicator extends StatefulWidget {
  const TypingIndicator({super.key});
  @override
  State<TypingIndicator> createState() => _TypingIndicatorState();
}

class _TypingIndicatorState extends State<TypingIndicator> with TickerProviderStateMixin {
  late final List<AnimationController> _ctrls;
  late final List<Animation<double>> _anims;

  @override
  void initState() {
    super.initState();
    _ctrls = List.generate(3, (i) => AnimationController(
      vsync: this, duration: const Duration(milliseconds: 600),
    )..repeat(reverse: true, period: Duration(milliseconds: 600 + i * 150)));
    _anims = _ctrls.map((c) => Tween(begin: 0.3, end: 1.0).animate(c)).toList();
  }

  @override
  void dispose() { for (final c in _ctrls) c.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(left: 16, bottom: 4),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.phoneBubbleThem,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(18), topRight: Radius.circular(18), bottomRight: Radius.circular(18),
          ),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: List.generate(3, (i) =>
          FadeTransition(
            opacity: _anims[i],
            child: Container(
              width: 6, height: 6,
              margin: const EdgeInsets.symmetric(horizontal: 2),
              decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.textSecondary),
            ),
          ),
        )),
      ),
    );
  }
}
