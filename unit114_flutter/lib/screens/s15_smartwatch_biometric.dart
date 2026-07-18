import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
import 'dart:math' as math;

// ── Smartwatch Biometric Graph ─────────────────────────────────────────────────
// Heart rate over two weeks. Tappable spikes cross-reference GPS map.
class SmartwatchBiometricScreen extends StatefulWidget {
  const SmartwatchBiometricScreen({super.key});
  @override
  State<SmartwatchBiometricScreen> createState() => _SmartwatchBiometricScreenState();
}

class _SmartwatchBiometricScreenState extends State<SmartwatchBiometricScreen> {
  _HrSpike? _selectedSpike;
  double _scrubPosition = 0.65; // 0–1

  // TODO(backend): load real biometric data from story engine
  static const _spikes = [
    _HrSpike(id: 's1', label: 'Sep 14, 11:58 PM', value: 142, note: 'Unexplained — matches canal GPS ping', flagged: true, x: 0.28),
    _HrSpike(id: 's2', label: 'Sep 17, 11:21 PM', value: 118, note: 'Elevated — diner vicinity', flagged: false, x: 0.44),
    _HrSpike(id: 's3', label: 'Sep 18, 2:10 PM', value: 131, note: 'Moderate spike — medical records office', flagged: false, x: 0.56),
    _HrSpike(id: 's4', label: 'Sep 21, 11:47 PM', value: 156, note: 'PEAK — final logged activity', flagged: true, x: 0.82),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.watchBg,
      body: Column(
        children: [
          // ── Top bar ───────────────────────────────────────────────────
          Container(
            padding: const EdgeInsets.fromLTRB(16, 48, 16, 12),
            child: Row(children: [
              GestureDetector(
                onTap: () => context.pop(),
                child: Container(
                  width: 32, height: 32,
                  decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.bgCard),
                  child: const Icon(Icons.arrow_back, color: Colors.white, size: 18),
                ),
              ),
              const SizedBox(width: 12),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('SMARTWATCH', style: GoogleFonts.sora(
                  fontSize: 10, color: AppColors.accentRed.withOpacity(0.7), letterSpacing: 2,
                )),
                Text('Heart Rate', style: GoogleFonts.sora(
                  fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white,
                )),
              ]),
              const Spacer(),
              GestureDetector(
                onTap: () => context.pushReplacement('/watch/gps'),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.bgCard,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    const Icon(Icons.map_outlined, color: AppColors.accentBlue, size: 14),
                    const SizedBox(width: 5),
                    Text('GPS Map', style: GoogleFonts.sora(fontSize: 12, color: AppColors.textSecondary)),
                  ]),
                ),
              ),
            ]),
          ),

          // ── Summary stats ────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(children: [
              _StatCard(label: 'RESTING AVG', value: '68', unit: 'bpm', color: AppColors.accentGreen),
              const SizedBox(width: 8),
              _StatCard(label: 'PEAK', value: '156', unit: 'bpm', color: AppColors.accentRed),
              const SizedBox(width: 8),
              _StatCard(label: 'FLAGGED', value: '${_spikes.where((s) => s.flagged).length}', unit: 'spikes', color: AppColors.accentGold),
            ]),
          ),

          const SizedBox(height: 16),

          // ── Heart rate graph ──────────────────────────────────────────
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Stack(
                children: [
                  // Graph
                  CustomPaint(
                    size: Size.infinite,
                    painter: _HrGraphPainter(
                      spikes: _spikes,
                      scrubPosition: _scrubPosition,
                      selectedSpike: _selectedSpike,
                    ),
                  ),

                  // Spike tap targets
                  ..._spikes.map((s) => Positioned.fill(
                    child: Align(
                      alignment: Alignment(s.x * 2 - 1, -0.3),
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedSpike = _selectedSpike?.id == s.id ? null : s),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          width: 24, height: 24,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: s.flagged
                                ? AppColors.accentGold.withOpacity(0.2)
                                : AppColors.accentRed.withOpacity(0.15),
                            border: Border.all(
                              color: _selectedSpike?.id == s.id
                                  ? Colors.white : s.flagged
                                      ? AppColors.accentGold : AppColors.accentRed,
                              width: 1.5,
                            ),
                          ),
                          child: s.flagged
                              ? const Center(child: Icon(Icons.flag, color: AppColors.accentGold, size: 10))
                              : null,
                        ),
                      ),
                    ),
                  )),

                  // Scrub line
                  Positioned.fill(
                    child: GestureDetector(
                      onPanUpdate: (d) {
                        final w = context.size?.width ?? 1;
                        setState(() => _scrubPosition = (_scrubPosition + d.delta.dx / w).clamp(0.0, 1.0));
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Date range label ──────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Sep 8', style: GoogleFonts.sora(fontSize: 11, color: AppColors.textMuted)),
                Text('2 weeks • Last 14 days', style: GoogleFonts.sora(fontSize: 11, color: AppColors.textMuted)),
                Text('Sep 21', style: GoogleFonts.sora(fontSize: 11, color: AppColors.textMuted)),
              ],
            ),
          ),

          // ── Spike detail ──────────────────────────────────────────────
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            height: _selectedSpike != null ? 100 : 0,
            child: _selectedSpike != null
                ? _SpikeDetail(spike: _selectedSpike!, onGps: () => context.pushReplacement('/watch/gps'))
                : null,
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _HrSpike {
  const _HrSpike({required this.id, required this.label, required this.value, required this.note, required this.flagged, required this.x});
  final String id, label, note;
  final int value;
  final bool flagged;
  final double x; // 0–1 horizontal position
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.label, required this.value, required this.unit, required this.color});
  final String label, value, unit;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.bgCard,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: GoogleFonts.sora(fontSize: 8, color: AppColors.textMuted, letterSpacing: 1)),
          const SizedBox(height: 2),
          Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text(value, style: GoogleFonts.sora(fontSize: 20, fontWeight: FontWeight.w700, color: color)),
            const SizedBox(width: 3),
            Padding(
              padding: const EdgeInsets.only(bottom: 2),
              child: Text(unit, style: GoogleFonts.sora(fontSize: 10, color: AppColors.textMuted)),
            ),
          ]),
        ]),
      ),
    );
  }
}

class _HrGraphPainter extends CustomPainter {
  _HrGraphPainter({required this.spikes, required this.scrubPosition, required this.selectedSpike});
  final List<_HrSpike> spikes;
  final double scrubPosition;
  final _HrSpike? selectedSpike;

  @override
  void paint(Canvas canvas, Size size) {
    // Grid
    final gridPaint = Paint()..color = const Color(0xFF1A1A2A)..strokeWidth = 1;
    for (int i = 0; i <= 4; i++) {
      final y = size.height * i / 4;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    // HR line path
    final rand = math.Random(99);
    final linePaint = Paint()
      ..color = AppColors.accentRed.withOpacity(0.7)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path();
    final fillPath = Path();
    const baseline = 0.72; // resting at ~72% from top

    for (int i = 0; i <= 100; i++) {
      final t = i / 100.0;
      // Base resting HR with noise
      double hr = baseline + (rand.nextDouble() * 0.04 - 0.02);

      // Add spike shapes
      for (final spike in spikes) {
        final dist = (t - spike.x).abs();
        if (dist < 0.06) {
          final spikeH = (spike.value - 68) / 100.0;
          hr -= spikeH * math.exp(-dist * dist / 0.001);
        }
      }

      hr = hr.clamp(0.0, 1.0);
      final x = t * size.width;
      final y = hr * size.height;

      if (i == 0) {
        path.moveTo(x, y);
        fillPath.moveTo(x, y);
      } else {
        path.lineTo(x, y);
        fillPath.lineTo(x, y);
      }
    }

    // Fill gradient
    fillPath.lineTo(size.width, size.height);
    fillPath.lineTo(0, size.height);
    fillPath.close();
    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [AppColors.accentRed.withOpacity(0.15), Colors.transparent],
      ).createShader(Offset.zero & size);
    canvas.drawPath(fillPath, fillPaint);
    canvas.drawPath(path, linePaint);

    // Scrub line
    final scrubX = scrubPosition * size.width;
    canvas.drawLine(
      Offset(scrubX, 0),
      Offset(scrubX, size.height),
      Paint()..color = Colors.white.withOpacity(0.3)..strokeWidth = 1,
    );
    canvas.drawCircle(Offset(scrubX, size.height * 0.5), 4,
        Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(_HrGraphPainter o) =>
      o.scrubPosition != scrubPosition || o.selectedSpike?.id != selectedSpike?.id;
}

class _SpikeDetail extends StatelessWidget {
  const _SpikeDetail({required this.spike, required this.onGps});
  final _HrSpike spike;
  final VoidCallback onGps;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: spike.flagged ? AppColors.accentGold.withOpacity(0.4) : AppColors.border,
        ),
      ),
      child: Row(children: [
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(spike.label, style: GoogleFonts.sora(fontSize: 12, color: AppColors.textSecondary)),
          const SizedBox(height: 2),
          Row(children: [
            const Icon(Icons.monitor_heart_outlined, color: AppColors.accentRed, size: 14),
            const SizedBox(width: 5),
            Text('${spike.value} bpm', style: GoogleFonts.sora(
              fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.accentRed,
            )),
          ]),
          const SizedBox(height: 2),
          Text(spike.note, style: GoogleFonts.sora(
            fontSize: 11, color: spike.flagged ? AppColors.accentGold : AppColors.textMuted,
          )),
        ]),
        const Spacer(),
        if (spike.flagged)
          GestureDetector(
            onTap: onGps,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              decoration: BoxDecoration(
                color: AppColors.accentGold.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.accentGold.withOpacity(0.3)),
              ),
              child: Column(children: [
                const Icon(Icons.map_outlined, color: AppColors.accentGold, size: 18),
                Text('GPS', style: GoogleFonts.sora(fontSize: 9, color: AppColors.accentGold)),
              ]),
            ),
          ),
      ]),
    );
  }
}
