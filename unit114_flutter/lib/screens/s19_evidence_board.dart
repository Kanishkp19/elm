import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/state/game_controller.dart';
import '../theme/app_colors.dart';

// ── Evidence Board ─────────────────────────────────────────────────────────────
// Pan/zoomable cork-board. Pins + strings come from GameSave.boardPins /
// boardConnections (written by GameController.viewNode as pin_to_board effects
// fire). Drags persist exact positions; story reorgs animate pins to authored
// layouts over ~1.5s (TRD §7) exactly once each.
class EvidenceBoardScreen extends ConsumerStatefulWidget {
  const EvidenceBoardScreen({super.key});
  @override
  ConsumerState<EvidenceBoardScreen> createState() => _EvidenceBoardScreenState();
}

/// Ch6 "SAME PERSON — UNCONFIRMED" reorganization (content doc §Ch6): the
/// identity pins pull together at center; supporting evidence orbits them.
/// Pins not listed keep their player-chosen positions.
const _reorgLayouts = <String, Map<String, ({double x, double y})>>{
  'board_reorg_ch6': {
    'ch5_board_split': (x: 460, y: 260),      // ??? (true identity)
    'ch4_search_drowning': (x: 720, y: 260),  // Danny Marsh pin
    'ch6_board_reorg': (x: 590, y: 400),      // SAME PERSON card between them
    'ch6_recovered_footage': (x: 590, y: 560),
    'ch6_dashcam_day3': (x: 320, y: 480),
    'ch3_gps_pin_03': (x: 860, y: 480),
  },
};

/// Pin color/icon presentation by node-id prefix (board data carries only
/// id/label/position).
({Color color, _PinType type}) _pinStyle(String nodeId) {
  if (nodeId.contains('puzzle')) return (color: AppColors.accentGold, type: _PinType.clue);
  if (nodeId.contains('board') || nodeId.contains('reorg')) {
    return (color: AppColors.accentRed, type: _PinType.clue);
  }
  if (nodeId.contains('cutscene') || nodeId.contains('footage')) {
    return (color: AppColors.accentBlue, type: _PinType.event);
  }
  if (nodeId.contains('search') || nodeId.contains('email') ||
      nodeId.contains('intake')) {
    return (color: AppColors.textSecondary, type: _PinType.document);
  }
  return (color: AppColors.accentGold, type: _PinType.clue);
}

class _EvidenceBoardScreenState extends ConsumerState<EvidenceBoardScreen>
    with TickerProviderStateMixin {
  final TransformationController _transformCtrl = TransformationController();
  _EvidencePin? _selectedPin;
  bool _showPinDetail = false;
  // While a story reorg is animating, pin positions tween instead of jumping.
  bool _reorgAnimating = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _maybeRunReorg());
  }

  /// If a reorg flag is set and not yet applied, persist the new layout and
  /// let the pins' AnimatedPositioned tween carry the move (TRD §7: ~1.5s,
  /// an emotional beat — never an instant snap).
  Future<void> _maybeRunReorg() async {
    for (final entry in _reorgLayouts.entries) {
      if (!ref.read(hasFlagProvider(entry.key))) continue;
      setState(() => _reorgAnimating = true);
      final applied = await ref
          .read(gameControllerProvider.notifier)
          .applyBoardReorg(entry.key, entry.value);
      if (applied) {
        HapticFeedback.mediumImpact();
        await Future.delayed(_EvidenceBoardScreenState.reorgDuration);
      }
      if (mounted) setState(() => _reorgAnimating = false);
    }
  }

  static const reorgDuration = Duration(milliseconds: 1500);

  List<_EvidencePin> _pinsFromSave() {
    if (ref.watch(gameControllerProvider).value == null) return const [];
    final save = ref.read(gameControllerProvider.notifier).saveRow;
    return [
      for (final p in save.boardPins)
        _EvidencePin(
          id: p.nodeId,
          label: p.label,
          sublabel: '',
          color: _pinStyle(p.nodeId).color,
          x: p.x,
          y: p.y,
          type: _pinStyle(p.nodeId).type,
        ),
    ];
  }

  List<_Connection> _connectionsFromSave(List<_EvidencePin> pins) {
    if (ref.watch(gameControllerProvider).value == null) return const [];
    final save = ref.read(gameControllerProvider.notifier).saveRow;
    final ids = {for (final p in pins) p.id};
    return [
      // Only draw strings whose both endpoints are pinned; connects_to may
      // reference nodes not yet on the board.
      for (final c in save.boardConnections)
        if (ids.contains(c.fromNodeId) && ids.contains(c.toNodeId))
          _Connection(fromId: c.fromNodeId, toId: c.toNodeId, label: ''),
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
    // Persist the exact dropped position (TRD §7); provider refresh redraws.
    ref
        .read(gameControllerProvider.notifier)
        .movePin(pin.id, newPosition.dx, newPosition.dy);
  }

  @override
  Widget build(BuildContext context) {
    final _pins = _pinsFromSave();
    final _connections = _connectionsFromSave(_pins);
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
                    key: ValueKey(pin.id),
                    pin: pin,
                    isSelected: _selectedPin?.id == pin.id,
                    animateMove: _reorgAnimating,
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
    super.key,
    required this.pin, required this.isSelected,
    required this.animateMove,
    required this.onTap, required this.onDragEnd,
  });
  final _EvidencePin pin;
  final bool isSelected;
  /// True while a story reorg is in flight — position changes tween over
  /// ~1.5s instead of jumping (TRD §7).
  final bool animateMove;
  final VoidCallback onTap;
  final void Function(Offset) onDragEnd;

  @override
  State<_DraggablePin> createState() => _DraggablePinState();
}

class _DraggablePinState extends State<_DraggablePin> {
  late Offset _position;
  bool _dragging = false;

  @override
  void initState() {
    super.initState();
    _position = Offset(widget.pin.x, widget.pin.y);
  }

  @override
  void didUpdateWidget(covariant _DraggablePin old) {
    super.didUpdateWidget(old);
    if (!_dragging) _position = Offset(widget.pin.x, widget.pin.y);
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
    return AnimatedPositioned(
      // Instant while dragging; the TRD §7 emotional beat while reorganizing.
      duration: widget.animateMove && !_dragging
          ? _EvidenceBoardScreenState.reorgDuration
          : Duration.zero,
      curve: Curves.easeInOutCubic,
      left: _position.dx,
      top: _position.dy,
      child: GestureDetector(
        onTap: widget.onTap,
        onPanStart: (_) => _dragging = true,
        onPanUpdate: (d) => setState(() => _position = _position + d.delta),
        onPanEnd: (_) {
          _dragging = false;
          widget.onDragEnd(_position);
        },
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
