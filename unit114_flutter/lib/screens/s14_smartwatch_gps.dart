import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/state/game_controller.dart';
import '../theme/app_colors.dart';

// ── Smartwatch GPS Map ─────────────────────────────────────────────────────────
// Pins = unlocked Ch3 `gps` nodes. Map coordinates and day grouping are
// presentation-only (schema has no geo data), keyed by node_id. Tapping a pin
// marks it viewed — Pin 2 retroactively unlocks the stakeout voice memo, Pin 3
// pins the HR-spike card to the board.
class SmartwatchGpsScreen extends ConsumerStatefulWidget {
  const SmartwatchGpsScreen({super.key});
  @override
  ConsumerState<SmartwatchGpsScreen> createState() => _SmartwatchGpsScreenState();
}

/// Map placement + day filter per pin node. Day indices follow the content
/// doc: Day 1 / 3 / 6 / 9 / 11 (two pins share Day 3).
const _pinMeta = <String, ({String label, String sublabel, String time, String duration, double x, double y, int day, bool flagged})>{
  'ch3_gps_pin_01': (label: "Fenn's Diner", sublabel: 'Millhaven Rd', time: '9:47 PM', duration: '2h 05m', x: 0.35, y: 0.38, day: 0, flagged: false),
  'ch3_gps_pin_02': (label: "Fenn's Diner", sublabel: 'Voice memo logged', time: '9:31 PM', duration: '2h 33m', x: 0.37, y: 0.40, day: 1, flagged: false),
  'ch3_gps_pin_03': (label: 'FLAGGED — HR spike', sublabel: '61→134bpm / 90s', time: '11:58 PM', duration: '—', x: 0.40, y: 0.36, day: 1, flagged: true),
  'ch3_gps_pin_04': (label: "Fenn's Diner", sublabel: 'Millhaven Rd', time: '8:15 PM', duration: '2h 25m', x: 0.35, y: 0.38, day: 2, flagged: false),
  'ch3_gps_pin_05': (label: "Fenn's Diner", sublabel: 'Longest session', time: '9:02 PM', duration: '4h 13m', x: 0.36, y: 0.39, day: 3, flagged: false),
  'ch3_gps_pin_06': (label: 'Canal trailhead', sublabel: 'No return visit', time: '—', duration: '14m', x: 0.55, y: 0.68, day: 4, flagged: false),
};

class _SmartwatchGpsScreenState extends ConsumerState<SmartwatchGpsScreen> {
  int _selectedDay = 1; // Day 3 — where the hook lives
  _GpsPin? _selectedPin;

  static const _days = ['Day 1', 'Day 3', 'Day 6', 'Day 9', 'Day 11'];

  List<_GpsPin> _pinsFor(int day) {
    final nodes = ref.watch(unlockedNodesProvider(device: 'watch', app: 'gps'));
    return [
      for (final n in nodes)
        if (_pinMeta[n.nodeId] case final m? when m.day == day)
          _GpsPin(
            id: n.nodeId,
            label: m.label, sublabel: m.sublabel,
            time: m.time, duration: m.duration,
            x: m.x, y: m.y,
            type: m.flagged ? _PinType.flagged : _PinType.normal,
            dayIndices: [m.day],
          ),
    ];
  }

  void _tapPin(_GpsPin p) {
    ref.read(gameControllerProvider.notifier).viewNode(p.id);
    setState(() => _selectedPin = _selectedPin?.id == p.id ? null : p);
  }

  @override
  Widget build(BuildContext context) {
    // Entering the map views the watch intro node once, unlocking the pins
    // and the watch device itself.
    if (!ref.watch(nodeViewedProvider('ch3_watch_intro')) &&
        ref.watch(unlockedNodesProvider(device: 'watch', app: 'gps'))
            .any((n) => n.nodeId == 'ch3_watch_intro')) {
      WidgetsBinding.instance.addPostFrameCallback((_) =>
          ref.read(gameControllerProvider.notifier).viewNode('ch3_watch_intro'));
    }
    final visiblePins = _pinsFor(_selectedDay);

    return Scaffold(
      backgroundColor: AppColors.watchBg,
      body: Column(
        children: [
          // ── Device top bar ─────────────────────────────────────────────
          _WatchTopBar(context: context),

          // ── Map ────────────────────────────────────────────────────────
          Expanded(
            child: Stack(
              children: [
                // Map surface
                _MapCanvas(
                  pins: visiblePins,
                  selectedPin: _selectedPin,
                  selectedDay: _selectedDay,
                  onPinTap: _tapPin,
                ),

                // Pin detail card
                if (_selectedPin != null)
                  Positioned(
                    bottom: 100,
                    left: 16, right: 16,
                    child: _PinDetailCard(
                      pin: _selectedPin!,
                      onClose: () => setState(() => _selectedPin = null),
                      onCrossRef: () => context.push('/watch/bio'),
                    ).animate().fadeIn(duration: 200.ms).slideY(begin: 0.2),
                  ),
              ],
            ),
          ),

          // ── Day selector ───────────────────────────────────────────────
          _DaySelector(
            days: _days,
            selected: _selectedDay,
            onSelect: (i) => setState(() { _selectedDay = i; _selectedPin = null; }),
          ),
        ],
      ),
    );
  }
}

// ── Watch top bar with device switcher ────────────────────────────────────────
class _WatchTopBar extends StatelessWidget {
  const _WatchTopBar({required this.context});
  final BuildContext context;

  @override
  Widget build(BuildContext ctx) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 48, 16, 12),
      child: Row(children: [
        GestureDetector(
          onTap: () => ctx.pop(),
          child: Container(
            width: 32, height: 32,
            decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.bgCard),
            child: const Icon(Icons.arrow_back, color: Colors.white, size: 18),
          ),
        ),
        const SizedBox(width: 12),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('SMARTWATCH', style: GoogleFonts.sora(
            fontSize: 10, color: AppColors.watchAccent.withOpacity(0.7), letterSpacing: 2,
          )),
          Text('GPS Trail', style: GoogleFonts.sora(
            fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white,
          )),
        ]),
        const Spacer(),
        // Tab switcher
        GestureDetector(
          onTap: () => ctx.pushReplacement('/watch/bio'),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.bgCard,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              const Icon(Icons.monitor_heart_outlined, color: AppColors.accentRed, size: 14),
              const SizedBox(width: 5),
              Text('Biometrics', style: GoogleFonts.sora(fontSize: 12, color: AppColors.textSecondary)),
            ]),
          ),
        ),
      ]),
    );
  }
}

// ── Map canvas ────────────────────────────────────────────────────────────────
class _MapCanvas extends StatelessWidget {
  const _MapCanvas({required this.pins, required this.selectedPin, required this.selectedDay, required this.onPinTap});
  final List<_GpsPin> pins;
  final _GpsPin? selectedPin;
  final int selectedDay;
  final void Function(_GpsPin) onPinTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {}, // Clear selection on map tap
      child: Stack(
        children: [
          // Map background
          CustomPaint(size: Size.infinite, painter: _MillhavenMapPainter(selectedDay: selectedDay)),

          // Route trail
          CustomPaint(
            size: Size.infinite,
            painter: _RoutePainter(pins: pins, selectedDay: selectedDay),
          ),

          // Location pins
          ...pins.map((pin) => Positioned.fill(
            child: Align(
              alignment: Alignment(pin.x * 2 - 1, pin.y * 2 - 1),
              child: _PinMarker(
                pin: pin,
                isSelected: selectedPin?.id == pin.id,
                onTap: () => onPinTap(pin),
              ).animate(delay: Duration(milliseconds: pins.indexOf(pin) * 100))
                  .fadeIn(duration: 300.ms).scale(begin: const Offset(0.5, 0.5)),
            ),
          )),
        ],
      ),
    );
  }
}

class _MillhavenMapPainter extends CustomPainter {
  _MillhavenMapPainter({required this.selectedDay});
  final int selectedDay;

  @override
  void paint(Canvas canvas, Size size) {
    // Dark map background
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height),
        Paint()..color = const Color(0xFF0A0E1A));

    final roadPaint = Paint()
      ..color = const Color(0xFF1A2030)
      ..strokeWidth = 12
      ..strokeCap = StrokeCap.round;

    final roadPaintLight = Paint()
      ..color = const Color(0xFF222840)
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;

    // Main street grid
    _drawRoad(canvas, size, 0.1, 0.1, 0.9, 0.1, roadPaint); // Top
    _drawRoad(canvas, size, 0.3, 0.0, 0.3, 1.0, roadPaint); // Vertical 1
    _drawRoad(canvas, size, 0.6, 0.0, 0.6, 1.0, roadPaint); // Vertical 2
    _drawRoad(canvas, size, 0.0, 0.4, 1.0, 0.4, roadPaint); // Horizontal mid
    _drawRoad(canvas, size, 0.0, 0.7, 1.0, 0.7, roadPaint); // Horizontal low
    _drawRoad(canvas, size, 0.1, 0.1, 0.1, 0.9, roadPaint); // Left edge
    _drawRoad(canvas, size, 0.85, 0.2, 0.85, 0.9, roadPaintLight); // Right road

    // Canal (wavy line)
    final canalPath = Path()
      ..moveTo(size.width * 0.4, size.height * 0.6)
      ..quadraticBezierTo(
        size.width * 0.5, size.height * 0.65,
        size.width * 0.6, size.height * 0.7,
      )
      ..quadraticBezierTo(
        size.width * 0.7, size.height * 0.73,
        size.width * 0.8, size.height * 0.68,
      );
    canvas.drawPath(canalPath, Paint()
      ..color = const Color(0xFF1A3A5A)
      ..strokeWidth = 8
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round);

    // Mill building
    final millRect = Rect.fromLTWH(size.width * 0.56, size.height * 0.42, 40, 28);
    canvas.drawRRect(RRect.fromRectAndRadius(millRect, const Radius.circular(4)),
        Paint()..color = const Color(0xFF2A2040));
    canvas.drawRRect(RRect.fromRectAndRadius(millRect, const Radius.circular(4)),
        Paint()..color = AppColors.accentPurple.withOpacity(0.2)..style = PaintingStyle.stroke..strokeWidth = 1.5);

    // Labels
    _drawLabel(canvas, 'MAIN ST', size.width * 0.35, size.height * 0.36, size);
    _drawLabel(canvas, 'LOW ROW', size.width * 0.55, size.height * 0.72, size);
    _drawLabel(canvas, 'MILL', size.width * 0.6, size.height * 0.47, size);
  }

  void _drawRoad(Canvas canvas, Size size, double x1, double y1, double x2, double y2, Paint paint) {
    canvas.drawLine(Offset(x1 * size.width, y1 * size.height), Offset(x2 * size.width, y2 * size.height), paint);
  }

  void _drawLabel(Canvas canvas, String text, double x, double y, Size size) {
    final tp = TextPainter(
      text: TextSpan(text: text, style: const TextStyle(
        fontSize: 8, color: Color(0xFF3A4060), letterSpacing: 1,
        fontWeight: FontWeight.w600,
      )),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, Offset(x - tp.width / 2, y));
  }

  @override
  bool shouldRepaint(_MillhavenMapPainter o) => o.selectedDay != selectedDay;
}

class _RoutePainter extends CustomPainter {
  _RoutePainter({required this.pins, required this.selectedDay});
  final List<_GpsPin> pins;
  final int selectedDay;

  @override
  void paint(Canvas canvas, Size size) {
    if (pins.length < 2) return;
    final path = Path();
    final paint = Paint()
      ..color = AppColors.routeTrail.withOpacity(0.5)
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i < pins.length; i++) {
      final p = Offset(pins[i].x * size.width, pins[i].y * size.height);
      if (i == 0) path.moveTo(p.dx, p.dy);
      else path.lineTo(p.dx, p.dy);
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_RoutePainter o) => o.pins != pins;
}

enum _PinType { normal, flagged, finale }

class _GpsPin {
  const _GpsPin({
    required this.id, required this.label, required this.sublabel,
    required this.time, required this.duration,
    required this.x, required this.y,
    required this.type, required this.dayIndices,
  });
  final String id, label, sublabel, time, duration;
  final double x, y;
  final _PinType type;
  final List<int> dayIndices;
}

class _PinMarker extends StatelessWidget {
  const _PinMarker({required this.pin, required this.isSelected, required this.onTap});
  final _GpsPin pin;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    Color c;
    switch (pin.type) {
      case _PinType.flagged: c = AppColors.pinFlagged; break;
      case _PinType.finale: c = AppColors.pinFinale; break;
      case _PinType.normal: c = AppColors.pinNormal; break;
    }

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: isSelected ? 20 : 14,
        height: isSelected ? 20 : 14,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: c,
          border: Border.all(color: Colors.white, width: isSelected ? 2 : 1.5),
          boxShadow: [
            BoxShadow(color: c.withOpacity(0.5), blurRadius: isSelected ? 16 : 8),
          ],
        ),
        child: pin.type == _PinType.flagged
            ? const Center(child: Icon(Icons.flag, color: Colors.white, size: 8))
            : null,
      ),
    );
  }
}

class _PinDetailCard extends StatelessWidget {
  const _PinDetailCard({required this.pin, required this.onClose, required this.onCrossRef});
  final _GpsPin pin;
  final VoidCallback onClose;
  final VoidCallback onCrossRef;

  @override
  Widget build(BuildContext context) {
    final isFlagged = pin.type == _PinType.flagged;
    final isFinale = pin.type == _PinType.finale;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isFlagged
            ? AppColors.accentGold.withOpacity(0.5)
            : isFinale
                ? AppColors.accentRed.withOpacity(0.5)
                : AppColors.border),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.5), blurRadius: 20)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(pin.label, style: GoogleFonts.sora(
                  fontSize: 15, fontWeight: FontWeight.w700, color: Colors.white,
                )),
                Text(pin.sublabel, style: GoogleFonts.sora(
                  fontSize: 12, color: AppColors.textMuted,
                )),
              ]),
            ),
            GestureDetector(onTap: onClose, child: const Icon(Icons.close, color: AppColors.textMuted, size: 20)),
          ]),
          const SizedBox(height: 12),
          Row(children: [
            _MetaPill(icon: Icons.access_time, label: pin.time, color: AppColors.accentBlue),
            const SizedBox(width: 8),
            _MetaPill(icon: Icons.timer_outlined, label: pin.duration, color: AppColors.textSecondary),
          ]),
          if (isFlagged) ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.accentGold.withOpacity(0.08),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.accentGold.withOpacity(0.3)),
              ),
              child: Row(children: [
                const Icon(Icons.warning_amber_rounded, color: AppColors.accentGold, size: 16),
                const SizedBox(width: 8),
                Expanded(child: Text('Unexplained HR spike at this timestamp. Cross-reference biometrics.',
                    style: GoogleFonts.sora(fontSize: 12, color: AppColors.accentGold))),
              ]),
            ),
            const SizedBox(height: 8),
            GestureDetector(
              onTap: onCrossRef,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.accentGold.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  const Icon(Icons.sync, color: AppColors.accentGold, size: 14),
                  const SizedBox(width: 6),
                  Text('View in Biometric Graph', style: GoogleFonts.sora(
                    fontSize: 12, color: AppColors.accentGold, fontWeight: FontWeight.w600,
                  )),
                ]),
              ),
            ),
          ],
          if (isFinale) ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.accentRed.withOpacity(0.08),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.accentRed.withOpacity(0.4)),
              ),
              child: Row(children: [
                const Icon(Icons.place, color: AppColors.accentRed, size: 16),
                const SizedBox(width: 8),
                Expanded(child: Text('NEVER PREVIOUSLY LOGGED — This ping was withheld. It only appeared now.',
                    style: GoogleFonts.sora(fontSize: 12, color: AppColors.accentRed))),
              ]),
            ),
          ],
        ],
      ),
    );
  }
}

class _MetaPill extends StatelessWidget {
  const _MetaPill({required this.icon, required this.label, required this.color});
  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, color: color, size: 12),
        const SizedBox(width: 4),
        Text(label, style: GoogleFonts.sora(fontSize: 12, color: color)),
      ]),
    );
  }
}

class _DaySelector extends StatelessWidget {
  const _DaySelector({required this.days, required this.selected, required this.onSelect});
  final List<String> days;
  final int selected;
  final void Function(int) onSelect;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      color: AppColors.bgSecondary,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: days.length,
        itemBuilder: (_, i) => GestureDetector(
          onTap: () => onSelect(i),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            margin: const EdgeInsets.only(right: 8),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: i == selected ? AppColors.watchAccent.withOpacity(0.12) : AppColors.bgCard,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: i == selected ? AppColors.watchAccent.withOpacity(0.5) : AppColors.border,
              ),
            ),
            child: Text(days[i], style: GoogleFonts.sora(
              fontSize: 12, fontWeight: i == selected ? FontWeight.w700 : FontWeight.w400,
              color: i == selected ? AppColors.watchAccent : AppColors.textMuted,
            )),
          ),
        ),
      ),
    );
  }
}
