import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
import '../widgets/shared_widgets.dart';

// ── Dashcam Video Player ───────────────────────────────────────────────────────
// Session list → full-screen player with fast-skim + frame nudge scrubber.
class DashcamPlayerScreen extends StatefulWidget {
  const DashcamPlayerScreen({super.key});
  @override
  State<DashcamPlayerScreen> createState() => _DashcamPlayerScreenState();
}

class _DashcamPlayerScreenState extends State<DashcamPlayerScreen> {
  _DashcamSession? _activeSession;
  bool _isPlaying = false;
  double _position = 0;
  bool _showHud = true;

  // TODO(backend): load session list + flag states from story engine
  static const _sessions = [
    _DashcamSession(
      id: 'dc1', date: 'Sep 14 — 11:18 PM', duration: '4h 22m',
      location: 'Main St (Diner) — parked', locked: false, flagged: false,
    ),
    _DashcamSession(
      id: 'dc2', date: 'Sep 17 — 10:54 PM', duration: '3h 47m',
      location: 'Main St (Diner) — parked', locked: false, flagged: false,
    ),
    _DashcamSession(
      id: 'dc3', date: 'Sep 18 — 11:23 PM', duration: '2h 11m',
      location: 'Main St (Diner) — parked', locked: false, flagged: true,
      // This is the pivotal session — flagged once player has context
    ),
    _DashcamSession(
      id: 'dc4', date: 'Sep 20 — 9:01 PM', duration: '0h 34m',
      location: 'Canal Road — unknown stop', locked: false, flagged: false,
    ),
    _DashcamSession(
      id: 'dc5', date: 'Sep 21 — [LOCKED]', duration: '--:--',
      location: 'Requires further investigation', locked: true, flagged: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.dashcamBg,
      body: _activeSession != null
          ? _PlayerView(
              session: _activeSession!,
              isPlaying: _isPlaying,
              position: _position,
              showHud: _showHud,
              onBack: () => setState(() { _activeSession = null; _isPlaying = false; _position = 0; }),
              onTogglePlay: () => setState(() => _isPlaying = !_isPlaying),
              onScrub: (v) => setState(() { _position = v; _isPlaying = false; }),
              onToggleHud: () => setState(() => _showHud = !_showHud),
            )
          : _SessionListView(
              sessions: _sessions,
              onSelect: (s) => setState(() => _activeSession = s),
            ),
    );
  }
}

class _DashcamSession {
  const _DashcamSession({
    required this.id, required this.date, required this.duration,
    required this.location, required this.locked, required this.flagged,
  });
  final String id, date, duration, location;
  final bool locked, flagged;
}

// ── Session list ──────────────────────────────────────────────────────────────
class _SessionListView extends StatelessWidget {
  const _SessionListView({required this.sessions, required this.onSelect});
  final List<_DashcamSession> sessions;
  final void Function(_DashcamSession) onSelect;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Header
        Container(
          padding: const EdgeInsets.fromLTRB(16, 52, 16, 16),
          child: Row(children: [
            GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: Container(
                width: 32, height: 32,
                decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.bgCard),
                child: const Icon(Icons.arrow_back, color: Colors.white, size: 18),
              ),
            ),
            const SizedBox(width: 12),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('DASHCAM SD CARD', style: GoogleFonts.sora(
                fontSize: 10, color: AppColors.dashcamHud.withOpacity(0.7), letterSpacing: 2,
              )),
              Text('Recorded Sessions', style: GoogleFonts.sora(
                fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white,
              )),
            ]),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.dashcamHud.withOpacity(0.08),
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: AppColors.dashcamHud.withOpacity(0.3)),
              ),
              child: Text('32 GB', style: const TextStyle(
                fontFamily: 'monospace', fontSize: 11, color: AppColors.dashcamHud,
              )),
            ),
          ]),
        ),

        // List
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: sessions.length,
            separatorBuilder: (_, __) => Divider(color: Colors.white.withOpacity(0.05), height: 1),
            itemBuilder: (ctx, i) => _SessionRow(
              session: sessions[i],
              onTap: sessions[i].locked ? null : () => onSelect(sessions[i]),
            ).animate(delay: Duration(milliseconds: i * 50)).fadeIn(duration: 250.ms),
          ),
        ),
      ],
    );
  }
}

class _SessionRow extends StatelessWidget {
  const _SessionRow({required this.session, required this.onTap});
  final _DashcamSession session;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Row(children: [
          // Session icon / thumbnail
          Container(
            width: 56, height: 40,
            decoration: BoxDecoration(
              color: session.locked ? AppColors.bgCard : const Color(0xFF0A0F0A),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                color: session.flagged
                    ? AppColors.accentGold.withOpacity(0.5)
                    : AppColors.border,
              ),
            ),
            child: session.locked
                ? const Center(child: Icon(Icons.lock, color: AppColors.textMuted, size: 16))
                : Stack(
                    children: [
                      const Center(child: Icon(Icons.videocam, color: AppColors.dashcamHud, size: 16)),
                      if (session.flagged)
                        Positioned(
                          top: 2, right: 2,
                          child: Container(
                            width: 8, height: 8,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle, color: AppColors.accentGold,
                            ),
                          ),
                        ),
                    ],
                  ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Expanded(
                  child: Text(session.date, style: GoogleFonts.sora(
                    fontSize: 14, fontWeight: FontWeight.w600,
                    color: session.locked ? Colors.white.withOpacity(0.25) : Colors.white,
                  )),
                ),
                Text(session.duration, style: TextStyle(
                  fontSize: 12, color: Colors.white.withOpacity(0.35),
                  fontFamily: 'monospace',
                )),
              ]),
              const SizedBox(height: 3),
              Text(
                session.location,
                style: GoogleFonts.sora(
                  fontSize: 12,
                  color: session.locked
                      ? Colors.white.withOpacity(0.2)
                      : session.flagged
                          ? AppColors.accentGold
                          : Colors.white.withOpacity(0.4),
                ),
              ),
            ]),
          ),

          const SizedBox(width: 8),
          if (!session.locked)
            const Icon(Icons.play_circle_outline, color: AppColors.dashcamHud, size: 22),
        ]),
      ),
    );
  }
}

// ── Player view ────────────────────────────────────────────────────────────────
class _PlayerView extends StatelessWidget {
  const _PlayerView({
    required this.session, required this.isPlaying, required this.position,
    required this.showHud, required this.onBack, required this.onTogglePlay,
    required this.onScrub, required this.onToggleHud,
  });
  final _DashcamSession session;
  final bool isPlaying, showHud;
  final double position;
  final VoidCallback onBack, onTogglePlay, onToggleHud;
  final ValueChanged<double> onScrub;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onToggleHud,
      child: Stack(
        children: [
          // Video feed placeholder (full bleed)
          Container(
            color: AppColors.dashcamBg,
            child: Center(
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                const Icon(Icons.videocam, color: Color(0xFF00FF41), size: 48),
                const SizedBox(height: 8),
                Text(isPlaying ? 'PLAYING' : 'PAUSED', style: AppTheme.monoSmall),
                const SizedBox(height: 4),
                Text(session.location, style: GoogleFonts.sora(
                  fontSize: 11, color: Colors.white.withOpacity(0.3),
                )),
                // TODO: render actual video asset
              ]),
            ),
          ),

          // Dashcam HUD overlay
          if (showHud) ...[
            // Top HUD bar
            Positioned(
              top: 0, left: 0, right: 0,
              child: Container(
                padding: const EdgeInsets.fromLTRB(16, 48, 16, 12),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.black.withOpacity(0.8), Colors.transparent],
                  ),
                ),
                child: Row(children: [
                  GestureDetector(onTap: onBack, child: const Icon(Icons.arrow_back, color: Colors.white, size: 22)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(session.date, style: const TextStyle(
                        fontFamily: 'monospace', fontSize: 13, color: AppColors.dashcamHud,
                      )),
                      Text(session.location, style: GoogleFonts.sora(fontSize: 11, color: Colors.white.withOpacity(0.5))),
                    ]),
                  ),
                  // Timestamp
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.5),
                      border: Border.all(color: AppColors.dashcamHud.withOpacity(0.3)),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      _formatTimestamp(position),
                      style: AppTheme.monoSmall,
                    ),
                  ),
                ]),
              ),
            ),

            // Bottom controls
            Positioned(
              bottom: 0, left: 0, right: 0,
              child: Container(
                padding: const EdgeInsets.fromLTRB(16, 30, 16, 32),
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
                    // Main scrub bar
                    SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        activeTrackColor: AppColors.dashcamHud,
                        inactiveTrackColor: Colors.white.withOpacity(0.15),
                        thumbColor: AppColors.dashcamHud,
                        overlayColor: AppColors.dashcamHud.withOpacity(0.2),
                        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
                        trackHeight: 3,
                      ),
                      child: Slider(value: position, onChanged: onScrub),
                    ),

                    // Transport row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Rewind fast
                        _HudBtn(icon: Icons.fast_rewind_rounded, onTap: () {}),
                        const SizedBox(width: 12),
                        // Frame back
                        _HudBtn(icon: Icons.skip_previous_rounded, small: true, onTap: () {
                          onScrub((position - 0.01).clamp(0, 1));
                        }),
                        const SizedBox(width: 20),
                        // Play/pause
                        GestureDetector(
                          onTap: onTogglePlay,
                          child: Container(
                            width: 56, height: 56,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: AppColors.dashcamHud, width: 2),
                            ),
                            child: Icon(
                              isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                              color: AppColors.dashcamHud, size: 32,
                            ),
                          ),
                        ),
                        const SizedBox(width: 20),
                        // Frame forward
                        _HudBtn(icon: Icons.skip_next_rounded, small: true, onTap: () {
                          onScrub((position + 0.01).clamp(0, 1));
                        }),
                        const SizedBox(width: 12),
                        // Fast forward
                        _HudBtn(icon: Icons.fast_forward_rounded, onTap: () {}),
                      ],
                    ),

                    const SizedBox(height: 8),

                    // Duration
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(_formatTimestamp(position), style: AppTheme.monoSmall),
                        Text(session.duration, style: AppTheme.monoSmall.copyWith(color: Colors.white.withOpacity(0.3))),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  String _formatTimestamp(double pos) {
    // Convert 0–1 position to HH:MM:SS
    final totalSeconds = (pos * 15720).toInt(); // 4h 22m in seconds
    final h = totalSeconds ~/ 3600;
    final m = (totalSeconds % 3600) ~/ 60;
    final s = totalSeconds % 60;
    return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }
}

class _HudBtn extends StatelessWidget {
  const _HudBtn({required this.icon, required this.onTap, this.small = false});
  final IconData icon;
  final VoidCallback onTap;
  final bool small;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Icon(icon, color: Colors.white.withOpacity(0.6), size: small ? 22 : 30),
  );
}

// Import missing AppTheme
class AppTheme {
  static TextStyle get monoSmall => const TextStyle(
    fontFamily: 'monospace',
    fontSize: 12,
    color: AppColors.dashcamHud,
    letterSpacing: 1.2,
  );
}
