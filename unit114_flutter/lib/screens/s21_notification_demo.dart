import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';

// ── Notification Banner (System-Wide Overlay) ──────────────────────────────────
// Appears over any screen. Slide-down + settle. Tap to open, swipe to dismiss.
// This screen demonstrates the notification system and serves as a test view.

// The actual widget to overlay on any screen:
class NotificationBannerOverlay extends StatefulWidget {
  const NotificationBannerOverlay({
    super.key,
    required this.sender,
    required this.preview,
    required this.onTap,
    required this.onDismiss,
  });
  final String sender, preview;
  final VoidCallback onTap;
  final VoidCallback onDismiss;

  @override
  State<NotificationBannerOverlay> createState() => _NotificationBannerOverlayState();
}

class _NotificationBannerOverlayState extends State<NotificationBannerOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<Offset> _slide;
  late final Animation<double> _fade;
  double _dragY = 0;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 400));
    _slide = Tween(begin: const Offset(0, -1.2), end: Offset.zero)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));
    _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeIn);
    _ctrl.forward();

    // Auto-dismiss after 4s
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) _dismiss();
    });
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  void _dismiss() async {
    await _ctrl.reverse();
    if (mounted) widget.onDismiss();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0, left: 0, right: 0,
      child: SafeArea(
        bottom: false,
        child: FadeTransition(
          opacity: _fade,
          child: SlideTransition(
            position: _slide,
            child: GestureDetector(
              onTap: widget.onTap,
              onVerticalDragUpdate: (d) => setState(() => _dragY += d.delta.dy),
              onVerticalDragEnd: (d) {
                if (_dragY < -20 || d.primaryVelocity! < -200) _dismiss();
                else setState(() => _dragY = 0);
              },
              child: Transform.translate(
                offset: Offset(0, _dragY < 0 ? _dragY : 0),
                child: Container(
                  margin: const EdgeInsets.fromLTRB(12, 8, 12, 0),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1C1C1E).withOpacity(0.96),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white.withOpacity(0.08)),
                    boxShadow: [const BoxShadow(color: Color(0x55000000), blurRadius: 20, offset: Offset(0, 8))],
                  ),
                  child: Row(children: [
                    // App icon
                    Container(
                      width: 36, height: 36,
                      decoration: BoxDecoration(
                        color: AppColors.phoneAccent,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.message, color: Colors.white, size: 20),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(widget.sender, style: GoogleFonts.sora(
                          fontSize: 13, fontWeight: FontWeight.w600,
                          color: Colors.white.withOpacity(0.9),
                        )),
                        const SizedBox(height: 1),
                        Text(
                          widget.preview,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.sora(fontSize: 12, color: Colors.white.withOpacity(0.5)),
                        ),
                      ]),
                    ),
                    const SizedBox(width: 8),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('now', style: GoogleFonts.sora(fontSize: 11, color: Colors.white.withOpacity(0.3))),
                        const SizedBox(height: 12),
                        const Icon(Icons.chevron_left, color: Colors.white24, size: 14),
                      ],
                    ),
                  ]),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ── Demo screen showing notification in action ────────────────────────────────
class NotificationDemoScreen extends StatefulWidget {
  const NotificationDemoScreen({super.key});
  @override
  State<NotificationDemoScreen> createState() => _NotificationDemoScreenState();
}

class _NotificationDemoScreenState extends State<NotificationDemoScreen> {
  bool _showBanner = false;
  int _demoIndex = 0;

  static const _demos = [
    _NotifDemo(sender: 'Unknown Number', preview: "You shouldn't have opened that unit. But since you did — keep going."),
    _NotifDemo(sender: 'Unknown Number', preview: 'Start with the hospital records.'),
    _NotifDemo(sender: 'Ray Holt', preview: "Don't come by the diner again. Please."),
    _NotifDemo(sender: 'Unknown Number', preview: 'Are you still at the unit? Look inside the phone case.'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgPrimary,
      body: Stack(
        children: [
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      const Icon(Icons.arrow_back, color: AppColors.textSecondary, size: 20),
                      const SizedBox(width: 8),
                      Text('Back', style: GoogleFonts.sora(color: AppColors.textSecondary, fontSize: 15)),
                    ]),
                  ),

                  const SizedBox(height: 32),

                  Text('Notification System', style: GoogleFonts.sora(
                    fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.textPrimary,
                  )),
                  const SizedBox(height: 8),
                  Text(
                    'In-game, notification banners appear over any active screen — simulating real phone notifications arriving mid-investigation.',
                    style: GoogleFonts.sora(fontSize: 14, color: AppColors.textSecondary, height: 1.5),
                  ),

                  const SizedBox(height: 32),

                  // Current notification preview
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.bgCard,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('Next notification:', style: GoogleFonts.sora(
                        fontSize: 11, color: AppColors.textMuted, letterSpacing: 1,
                      )),
                      const SizedBox(height: 8),
                      Text(_demos[_demoIndex].sender, style: GoogleFonts.sora(
                        fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.textPrimary,
                      )),
                      Text(_demos[_demoIndex].preview, style: GoogleFonts.sora(
                        fontSize: 13, color: AppColors.textSecondary, height: 1.4,
                      )),
                    ]),
                  ),

                  const SizedBox(height: 24),

                  // Trigger button
                  GestureDetector(
                    onTap: _showBanner ? null : () {
                      setState(() => _showBanner = true);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                      decoration: BoxDecoration(
                        color: AppColors.accentBlue,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [BoxShadow(color: AppColors.accentBlue.withOpacity(0.3), blurRadius: 16)],
                      ),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        const Icon(Icons.notifications_active, color: Colors.white, size: 18),
                        const SizedBox(width: 8),
                        Text('Trigger Notification', style: GoogleFonts.sora(
                          fontSize: 15, fontWeight: FontWeight.w600, color: Colors.white,
                        )),
                      ]),
                    ),
                  ),

                  const SizedBox(height: 32),

                  Text('HOW IT WORKS', style: GoogleFonts.sora(
                    fontSize: 10, color: AppColors.textMuted, letterSpacing: 2,
                  )),
                  const SizedBox(height: 12),
                  _BehaviorItem(icon: Icons.touch_app, text: 'Tap banner → deep-link into relevant thread'),
                  _BehaviorItem(icon: Icons.swipe_up, text: 'Swipe up → dismiss (message stays unread)'),
                  _BehaviorItem(icon: Icons.timer, text: 'Auto-dismiss after ~4 seconds'),
                  _BehaviorItem(icon: Icons.schedule, text: 'Randomized delay on delivery (feels alive)'),
                ],
              ),
            ),
          ),

          // Banner overlay
          if (_showBanner)
            NotificationBannerOverlay(
              sender: _demos[_demoIndex].sender,
              preview: _demos[_demoIndex].preview,
              onTap: () => setState(() {
                _showBanner = false;
                _demoIndex = (_demoIndex + 1) % _demos.length;
              }),
              onDismiss: () => setState(() {
                _showBanner = false;
                _demoIndex = (_demoIndex + 1) % _demos.length;
              }),
            ),
        ],
      ),
    );
  }
}

class _NotifDemo {
  const _NotifDemo({required this.sender, required this.preview});
  final String sender, preview;
}

class _BehaviorItem extends StatelessWidget {
  const _BehaviorItem({required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(children: [
        Icon(icon, color: AppColors.accentBlue, size: 16),
        const SizedBox(width: 10),
        Expanded(child: Text(text, style: GoogleFonts.sora(fontSize: 13, color: AppColors.textSecondary))),
      ]),
    );
  }
}
