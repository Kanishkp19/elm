import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';

// ── Evidence Board ─────────────────────────────────────────────────────────────
// Pan/zoomable cork-board. Draggable pins. Red string connections.
// Auto-organizes on story beats. CustomPainter for connections.
class EvidenceBoardScreen extends StatefulWidget {
  const EvidenceBoardScreen({super.key});
  @override
  State<EvidenceBoardScreen> createState() => _EvidenceBoardScreenState();
}

class _EvidenceBoardScreenState extends State<EvidenceBoardScreen>
    with TickerProviderStateMixin {
  final TransformationController _transformCtrl = TransformationController();
  _EvidencePin? _selectedPin;
  _EvidencePin? _connectingFrom;
  bool _showPinDetail = false;

  // TODO(backend): load pins + connections from save state (Isar)
  late final List<_EvidencePin> _pins;
  late final List<_Connection> _connections;

  @override
  void initState() {
    super.initState();
    _pins = [
      _EvidencePin(id: 'jess', label: 'Jess Cole', sublabel: 'Investigator — Missing', color: AppColors.accentBlue, x: 300, y: 200, type: _PinType.person),
      _EvidencePin(id: 'ray', label: 'Ray Holt', sublabel: 'Diner owner — ???', color: AppColors.accentRed, x: 600, y: 150, type: _PinType.person),
      _EvidencePin(id: 'danny', label: 'Danny Marsh', sublabel: 'Died 1999 — or did he?', color: AppColors.accentGold, x: 600, y: 350, type: _PinType.person),
      _EvidencePin(id: 'ellen', label: 'Ellen Grant', sublabel: 'Mayor — present 1999', color: AppColors.accentRed, x: 900, y: 250, type: _PinType.person),
      _EvidencePin(id: 'canal', label: 'Canal Incident 1999', sublabel: 'Drum disposal — witnessed', color: AppColors.accentGold, x: 750, y: 450, type: _PinType.event),
      _EvidencePin(id: 'hospital', label: 'Hospital Records', sublabel: 'Low Row illness cluster', color: AppColors.textSecondary, x: 150, y: 400, type: _PinType.document),
      _EvidencePin(id: 'dob_mismatch', label: 'DOB Mismatch', sublabel: 'Holt = no birth record', color: AppColors.accentRed, x: 800, y: 80, type: _PinType.clue),
      _EvidencePin(id: 'gps_canal', label: 'GPS — Canal 11:58 PM', sublabel: 'HR spike — unexplained', color: AppColors.accentGold, x: 450, y: 500, type: _PinType.clue),
      _EvidencePin(id: 'sam_father', label: "Sam's Father", sublabel: 'T. Reid — signed report', color: AppColors.accentPurple, x: 150, y: 150, type: _PinType.person),
      _EvidencePin(id: 'dashcam', label: 'Dashcam — Sep 18', sublabel: 'Flagged session — diner', color: AppColors.accentBlue, x: 450, y: 300, type: _PinType.document),
    ];

    _connections = [
      _Connection(fromId: 'ray', toId: 'danny', label: 'Same person?'),
      _Connection(fromId: 'jess', toId: 'canal', label: 'Was investigating'),
      _Connection(fromId: 'ellen', toId: 'canal', label: 'Present 1999'),
      _Connection(fromId: 'danny', toId: 'canal', label: 'Witnessed'),
      _Connection(fromId: 'ray', toId: 'dob_mismatch', label: 'No birth record'),
      _Connection(fromId: 'gps_canal', toId: 'canal', label: 'Same location'),
      _Connection(fromId: 'sam_father', toId: 'canal', label: 'Signed off'),
      _Connection(fromId: 'dashcam', toId: 'jess', label: 'Jess watching'),
    ];
  }

  @override
  void dispose() { _transformCtrl.dispose(); super.dispose(); }

  void _onPinTap(_EvidencePin pin) {
    HapticFeedback.selectionClick();
    setState(() {
      if (_selectedPin?.id == pin.id) {
        _selectedPin = null;
        _showPinDetail = false;
      } else {
        _selectedPin = pin;
        _showPinDetail = true;
      }
    });
  }

  void _onPinDragEnd(_EvidencePin pin, Offset newPosition) {
    // TODO(backend): save new pin position to Isar
    setState(() {
      final idx = _pins.indexWhere((p) => p.id == pin.id);
      if (idx != -1) {
        _pins[idx] = _EvidencePin(
          id: pin.id, label: pin.label, sublabel: pin.sublabel,
          color: pin.color, x: newPosition.dx, y: newPosition.dy, type: pin.type,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cork,
      body: Stack(
        children: [
          // ── Cork board ─────────────────────────────────────────────────
          InteractiveViewer(
            transformationController: _transformCtrl,
            boundaryMargin: const EdgeInsets.all(400),
            minScale: 0.4,
            maxScale: 2.5,
            child: SizedBox(
              width: 1200,
              height: 900,
              child: Stack(
                children: [
                  // Cork background
                  Positioned.fill(child: CustomPaint(painter: _CorkBoardPainter())),

                  // ── String connections ──────────────────────────────────
                  CustomPaint(
                    size: const Size(1200, 900),
                    painter: _ConnectionPainter(
                      pins: _pins,
                      connections: _connections,
                      selectedPinId: _selectedPin?.id,
                    ),
                  ),

                  // ── Draggable pins ──────────────────────────────────────
                  ..._pins.map((pin) => _DraggablePin(
                    pin: pin,
                    isSelected: _selectedPin?.id == pin.id,
                    onTap: () => _onPinTap(pin),
                    onDragEnd: (pos) => _onPinDragEnd(pin, pos),
                  )),
                ],
              ),
            ),
          ),

          // ── Top nav bar ─────────────────────────────────────────────────
          _BoardTopBar(context: context),

          // ── Pin detail card ─────────────────────────────────────────────
          if (_showPinDetail && _selectedPin != null)
            Positioned(
              bottom: 24,
              left: 16, right: 16,
              child: _PinDetailCard(
                pin: _selectedPin!,
                connections: _connections.where((c) => c.fromId == _selectedPin!.id || c.toId == _selectedPin!.id).toList(),
                pins: _pins,
                onClose: () => setState(() { _showPinDetail = false; _selectedPin = null; }),
              ).animate().fadeIn(duration: 200.ms).slideY(begin: 0.2),
            ),
        ],
      ),
    );
  }
}

class _EvidencePin {
  _EvidencePin({
    required this.id, required this.label, required this.sublabel,
    required this.color, required this.x, required this.y, required this.type,
  });
  final String id, label, sublabel;
  final Color color;
  double x, y;
  final _PinType type;
}

enum _PinType { person, event, document, clue }

class _Connection {
  const _Connection({required this.fromId, required this.toId, required this.label});
  final String fromId, toId, label;
}

// ── Cork painter ──────────────────────────────────────────────────────────────
class _CorkBoardPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height),
        Paint()..color = const Color(0xFF1C1408));
    // Cork grain
    final p = Paint()..color = const Color(0x08FFFFFF)..strokeWidth = 1;
    for (int i = 0; i < 500; i++) {
      final x = (i * 2371 % 1200).toDouble();
      final y = (i * 1847 % 900).toDouble();
      final w = (i * 131 % 60 + 20).toDouble();
      canvas.drawLine(Offset(x, y), Offset(x + w, y + 2), p);
    }
    // Border
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Paint()..color = const Color(0xFF2A1E0A)..style = PaintingStyle.stroke..strokeWidth = 12,
    );
  }
  @override
  bool shouldRepaint(_) => false;
}

// ── Connection painter ────────────────────────────────────────────────────────
class _ConnectionPainter extends CustomPainter {
  _ConnectionPainter({required this.pins, required this.connections, required this.selectedPinId});
  final List<_EvidencePin> pins;
  final List<_Connection> connections;
  final String? selectedPinId;

  @override
  void paint(Canvas canvas, Size size) {
    for (final conn in connections) {
      final from = pins.firstWhere((p) => p.id == conn.fromId, orElse: () => pins.first);
      final to = pins.firstWhere((p) => p.id == conn.toId, orElse: () => pins.last);

      final isActive = selectedPinId == conn.fromId || selectedPinId == conn.toId;
      final paint = Paint()
        ..color = isActive
            ? AppColors.accentGold.withOpacity(0.8)
            : AppColors.stringRed.withOpacity(0.5)
        ..strokeWidth = isActive ? 2.5 : 1.5
        ..style = PaintingStyle.stroke;

      final start = Offset(from.x + 50, from.y + 30);
      final end = Offset(to.x + 50, to.y + 30);

      // Slightly curved string (uses a quadratic bezier with subtle droop)
      final midX = (start.dx + end.dx) / 2;
      final midY = (start.dy + end.dy) / 2 + 20; // sag
      final path = Path()
        ..moveTo(start.dx, start.dy)
        ..quadraticBezierTo(midX, midY, end.dx, end.dy);
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(_ConnectionPainter o) => o.selectedPinId != selectedPinId;
}

// ── Draggable pin ─────────────────────────────────────────────────────────────
class _DraggablePin extends StatefulWidget {
  const _DraggablePin({
    required this.pin, required this.isSelected,
    required this.onTap, required this.onDragEnd,
  });
  final _EvidencePin pin;
  final bool isSelected;
  final VoidCallback onTap;
  final void Function(Offset) onDragEnd;

  @override
  State<_DraggablePin> createState() => _DraggablePinState();
}

class _DraggablePinState extends State<_DraggablePin> {
  late Offset _position;

  @override
  void initState() {
    super.initState();
    _position = Offset(widget.pin.x, widget.pin.y);
  }

  @override
  void didUpdateWidget(covariant _DraggablePin old) {
    super.didUpdateWidget(old);
    _position = Offset(widget.pin.x, widget.pin.y);
  }

  IconData _iconFor(_PinType type) {
    switch (type) {
      case _PinType.person: return Icons.person_outline;
      case _PinType.event: return Icons.event_note;
      case _PinType.document: return Icons.description_outlined;
      case _PinType.clue: return Icons.search;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: _position.dx,
      top: _position.dy,
      child: GestureDetector(
        onTap: widget.onTap,
        onPanUpdate: (d) => setState(() => _position = _position + d.delta),
        onPanEnd: (_) => widget.onDragEnd(_position),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 100,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFFF5F0E4),
            borderRadius: BorderRadius.circular(4),
            border: Border.all(
              color: widget.isSelected ? widget.pin.color : Colors.transparent,
              width: 2,
            ),
            boxShadow: [
              BoxShadow(
                color: widget.isSelected
                    ? widget.pin.color.withOpacity(0.3)
                    : Colors.black.withOpacity(0.4),
                blurRadius: widget.isSelected ? 16 : 8,
                offset: const Offset(2, 3),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Push pin
              Container(
                width: 10, height: 10,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: widget.pin.color,
                  boxShadow: [BoxShadow(color: widget.pin.color.withOpacity(0.5), blurRadius: 4)],
                ),
              ),
              const SizedBox(height: 5),
              // Icon
              Icon(_iconFor(widget.pin.type), color: widget.pin.color, size: 14),
              const SizedBox(height: 3),
              // Label
              Text(
                widget.pin.label,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 9, fontWeight: FontWeight.w700,
                  color: Color(0xFF1A1206),
                  height: 1.2,
                ),
                maxLines: 2,
              ),
              // Sublabel
              Text(
                widget.pin.sublabel,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 7, color: Color(0xFF4A3A1A), height: 1.3),
                maxLines: 2,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Board top bar ─────────────────────────────────────────────────────────────
class _BoardTopBar extends StatelessWidget {
  const _BoardTopBar({required this.context});
  final BuildContext context;

  @override
  Widget build(BuildContext ctx) {
    return Positioned(
      top: 0, left: 0, right: 0,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
          child: Row(children: [
            GestureDetector(
              onTap: () => ctx.pop(),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  const Icon(Icons.arrow_back, color: Colors.white, size: 16),
                  const SizedBox(width: 6),
                  Text('Hub', style: GoogleFonts.sora(fontSize: 13, color: Colors.white)),
                ]),
              ),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.5),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                const Icon(Icons.push_pin, color: AppColors.accentRed, size: 14),
                const SizedBox(width: 6),
                Text('EVIDENCE BOARD', style: GoogleFonts.sora(
                  fontSize: 11, color: Colors.white, letterSpacing: 1.5,
                )),
              ]),
            ),
          ]),
        ),
      ),
    );
  }
}

// ── Pin detail card ────────────────────────────────────────────────────────────
class _PinDetailCard extends StatelessWidget {
  const _PinDetailCard({required this.pin, required this.connections, required this.pins, required this.onClose});
  final _EvidencePin pin;
  final List<_Connection> connections;
  final List<_EvidencePin> pins;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final linkedPins = connections.map((c) {
      final otherId = c.fromId == pin.id ? c.toId : c.fromId;
      return (pins.firstWhere((p) => p.id == otherId, orElse: () => pin), c.label);
    }).toList();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F0E4),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: pin.color.withOpacity(0.4), width: 2),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.5), blurRadius: 20)],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(
            width: 10, height: 10,
            decoration: BoxDecoration(shape: BoxShape.circle, color: pin.color),
          ),
          const SizedBox(width: 8),
          Expanded(child: Text(pin.label, style: const TextStyle(
            fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF1A1206),
          ))),
          GestureDetector(onTap: onClose, child: const Icon(Icons.close, color: Color(0xFF4A3A1A), size: 18)),
        ]),
        const SizedBox(height: 4),
        Text(pin.sublabel, style: const TextStyle(fontSize: 12, color: Color(0xFF6A5A3A))),
        if (linkedPins.isNotEmpty) ...[
          const SizedBox(height: 10),
          const Text('Connected to:', style: TextStyle(fontSize: 10, color: Color(0xFF9A8A6A), letterSpacing: 1)),
          const SizedBox(height: 6),
          Wrap(
            spacing: 6, runSpacing: 4,
            children: linkedPins.map((pair) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: pair.$1.color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: pair.$1.color.withOpacity(0.3)),
              ),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Text(pair.$1.label, style: TextStyle(fontSize: 10, color: pair.$1.color, fontWeight: FontWeight.w600)),
                const SizedBox(width: 4),
                Text('(${pair.$2})', style: const TextStyle(fontSize: 9, color: Color(0xFF6A5A3A))),
              ]),
            )).toList(),
          ),
        ],
      ]),
    );
  }
}
