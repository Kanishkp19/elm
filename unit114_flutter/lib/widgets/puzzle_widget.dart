import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/puzzles/puzzle_controller.dart';
import '../core/puzzles/puzzle_spec.dart';
import '../theme/app_colors.dart';

/// Shared puzzle chrome (TRD §5): renders the registered spec for
/// [puzzleNodeId] with the matching mechanic body, tiered hints, and solved
/// state. Solving fires the node's on_view_effects through PuzzleController.
class PuzzleWidget extends ConsumerWidget {
  const PuzzleWidget({super.key, required this.puzzleNodeId, this.onSolved});

  final String puzzleNodeId;

  /// Optional screen-level callback (e.g. pop back, play unlock animation).
  final VoidCallback? onSolved;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(puzzleControllerProvider(puzzleNodeId));
    final ctrl = ref.read(puzzleControllerProvider(puzzleNodeId).notifier);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: state.isSolved
              ? const Color(0xFF34C759)
              : Colors.white.withOpacity(0.1),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (state.isSolved)
            _SolvedBanner()
          else ...[
            switch (state.spec) {
              CipherDecodeSpec s => _CipherBody(spec: s, ctrl: ctrl, onSolved: onSolved),
              PhotoMetadataSpec s => _MetadataBody(spec: s, ctrl: ctrl, onSolved: onSolved),
              AudioReconstructionSpec s =>
                _OrderBody(ids: s.correctOrder, labels: s.fragments, ctrl: ctrl, onSolved: onSolved),
              TimelineSortSpec s =>
                _OrderBody(ids: s.correctOrder, labels: s.items, ctrl: ctrl, onSolved: onSolved),
            },
            const SizedBox(height: 12),
            _HintPanel(state: state, onRequest: ctrl.requestHint),
          ],
        ],
      ),
    );
  }
}

class _SolvedBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Row(children: [
        const Icon(Icons.check_circle, color: Color(0xFF34C759), size: 18),
        const SizedBox(width: 8),
        Text('Solved', style: GoogleFonts.sora(
          fontSize: 14, fontWeight: FontWeight.w600, color: const Color(0xFF34C759),
        )),
      ]);
}

class _HintPanel extends StatelessWidget {
  const _HintPanel({required this.state, required this.onRequest});
  final PuzzleState state;
  final Future<void> Function() onRequest;

  @override
  Widget build(BuildContext context) {
    final exhausted = state.hintTierUsed >= state.spec.hints.length;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      for (final h in state.revealedHints)
        Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Text('• $h', style: GoogleFonts.sora(
            fontSize: 12, color: AppColors.accentGold.withOpacity(0.85),
          )),
        ),
      TextButton.icon(
        onPressed: exhausted ? null : onRequest,
        icon: const Icon(Icons.lightbulb_outline, size: 16),
        label: Text(
          exhausted
              ? 'No more hints'
              : 'Hint (${state.hintTierUsed}/${state.spec.hints.length} used)',
          style: GoogleFonts.sora(fontSize: 12),
        ),
      ),
    ]);
  }
}

/// Free-text answer (cipher decode / metadata repair prompt).
class _CipherBody extends StatefulWidget {
  const _CipherBody({required this.spec, required this.ctrl, this.onSolved});
  final CipherDecodeSpec spec;
  final PuzzleController ctrl;
  final VoidCallback? onSolved;

  @override
  State<_CipherBody> createState() => _CipherBodyState();
}

class _CipherBodyState extends State<_CipherBody> {
  final _input = TextEditingController();
  bool _wrong = false;

  @override
  void dispose() { _input.dispose(); super.dispose(); }

  Future<void> _submit() async {
    final ok = await widget.ctrl.submitText(_input.text);
    if (!mounted) return;
    if (ok) {
      widget.onSolved?.call();
    } else {
      setState(() => _wrong = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(widget.spec.prompt, style: GoogleFonts.sora(
        fontSize: 13, color: Colors.white.withOpacity(0.85), height: 1.5,
      )),
      const SizedBox(height: 12),
      TextField(
        controller: _input,
        onChanged: (_) => setState(() => _wrong = false),
        onSubmitted: (_) => _submit(),
        style: GoogleFonts.sora(fontSize: 14, color: Colors.white),
        decoration: InputDecoration(
          hintText: 'Enter answer…',
          errorText: _wrong ? 'Not quite — check the other device.' : null,
          filled: true,
          fillColor: Colors.white.withOpacity(0.06),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
        ),
      ),
      const SizedBox(height: 8),
      Align(
        alignment: Alignment.centerRight,
        child: FilledButton(
          onPressed: _submit,
          child: Text('Submit', style: GoogleFonts.sora(fontSize: 13)),
        ),
      ),
    ]);
  }
}

/// EXIF-style field list; tapping the correct field solves.
class _MetadataBody extends StatefulWidget {
  const _MetadataBody({required this.spec, required this.ctrl, this.onSolved});
  final PhotoMetadataSpec spec;
  final PuzzleController ctrl;
  final VoidCallback? onSolved;

  @override
  State<_MetadataBody> createState() => _MetadataBodyState();
}

class _MetadataBodyState extends State<_MetadataBody> {
  String? _wrongField;

  Future<void> _tap(String field) async {
    final ok = await widget.ctrl.submitField(field);
    if (!mounted) return;
    if (ok) {
      widget.onSolved?.call();
    } else {
      setState(() => _wrongField = field);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      for (final e in widget.spec.fields.entries)
        GestureDetector(
          onTap: () => _tap(e.key),
          child: Container(
            margin: const EdgeInsets.only(bottom: 6),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: _wrongField == e.key
                  ? AppColors.accentRed.withOpacity(0.15)
                  : Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(children: [
              Text(e.key, style: GoogleFonts.sora(
                fontSize: 12, fontWeight: FontWeight.w600,
                color: Colors.white.withOpacity(0.6),
              )),
              const Spacer(),
              Flexible(child: Text(e.value, style: GoogleFonts.sora(
                fontSize: 12, color: Colors.white.withOpacity(0.9),
              ), textAlign: TextAlign.right)),
            ]),
          ),
        ),
      Text('Tap the field that proves the inconsistency.',
          style: GoogleFonts.sora(
            fontSize: 11, color: Colors.white.withOpacity(0.4),
          )),
    ]);
  }
}

/// Reorderable chips (audio fragments / timeline items); submit checks order.
class _OrderBody extends StatefulWidget {
  const _OrderBody({
    required this.ids, required this.labels, required this.ctrl, this.onSolved,
  });
  final List<String> ids;
  final Map<String, String> labels;
  final PuzzleController ctrl;
  final VoidCallback? onSolved;

  @override
  State<_OrderBody> createState() => _OrderBodyState();
}

class _OrderBodyState extends State<_OrderBody> {
  late List<String> _order;
  bool _wrong = false;

  @override
  void initState() {
    super.initState();
    // Deterministic scramble: rotate so the start position is never the
    // solution but is stable across rebuilds/restores.
    _order = [...widget.ids.skip(1), widget.ids.first];
  }

  Future<void> _submit() async {
    final ok = await widget.ctrl.submitOrder(_order);
    if (!mounted) return;
    if (ok) {
      widget.onSolved?.call();
    } else {
      setState(() => _wrong = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      SizedBox(
        height: widget.ids.length * 52.0,
        child: ReorderableListView(
          physics: const NeverScrollableScrollPhysics(),
          onReorder: (oldIndex, newIndex) => setState(() {
            _wrong = false;
            if (newIndex > oldIndex) newIndex--;
            _order.insert(newIndex, _order.removeAt(oldIndex));
          }),
          children: [
            for (final id in _order)
              Container(
                key: ValueKey(id),
                margin: const EdgeInsets.only(bottom: 6),
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.06),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(children: [
                  const Icon(Icons.drag_indicator,
                      size: 16, color: Colors.white38),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(widget.labels[id] ?? id,
                        style: GoogleFonts.sora(
                          fontSize: 12,
                          color: Colors.white.withOpacity(0.9),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis),
                  ),
                ]),
              ),
          ],
        ),
      ),
      if (_wrong)
        Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text('Order not right yet.', style: GoogleFonts.sora(
            fontSize: 11, color: AppColors.accentRed,
          )),
        ),
      const SizedBox(height: 4),
      Align(
        alignment: Alignment.centerRight,
        child: FilledButton(
          onPressed: _submit,
          child: Text('Check order', style: GoogleFonts.sora(fontSize: 13)),
        ),
      ),
    ]);
  }
}
