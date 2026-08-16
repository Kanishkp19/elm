import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
import '../widgets/shared_widgets.dart';

// ── Notebook Decode Overlay ────────────────────────────────────────────────────
// Cipher puzzle. Player builds substitution key by matching decoded fragments.
// Remaining marks auto-resolve as key fills in.
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/state/game_controller.dart';

class NotebookDecodeScreen extends ConsumerStatefulWidget {
  const NotebookDecodeScreen({super.key});
  @override
  ConsumerState<NotebookDecodeScreen> createState() => _NotebookDecodeScreenState();
}

class _NotebookDecodeScreenState extends ConsumerState<NotebookDecodeScreen> {
  final Map<String, String> _confirmedMappings = {}; // symbol → meaning
  _CipherEntry? _selectedEntry;
  bool _showHint = false;
  int _hintTier = 0;

  // TODO(backend): load cipher state + correct mappings from story engine
  static const _entries = [
    _CipherEntry(symbol: '∆', meaning: 'SUBJECT / PERSON', context: 'Used before names', candidates: ['SUBJECT', 'PERSON', 'TARGET', 'NAMED']),
    _CipherEntry(symbol: '⊕', meaning: 'AT / LOCATION', context: 'Followed by a place', candidates: ['AT', 'NEAR', 'LOCATION', 'PLACE']),
    _CipherEntry(symbol: 'ε', meaning: 'CHECK / VERIFY', context: 'Action marker', candidates: ['CHECK', 'VERIFY', 'CONFIRM', 'LOOK']),
    _CipherEntry(symbol: '∞', meaning: 'CONNECTED TO', context: 'Relationship marker', candidates: ['CONNECTED', 'LINKED', 'RELATED', 'TIED TO']),
    _CipherEntry(symbol: '★', meaning: 'KEY PERSON', context: 'High importance', candidates: ['KEY PERSON', 'IMPORTANT', 'PRIMARY', 'SUSPECT']),
    _CipherEntry(symbol: '◈', meaning: 'DATE / YEAR', context: 'Precedes dates', candidates: ['DATE', 'YEAR', 'WHEN', 'TIME']),
    _CipherEntry(symbol: '✦', meaning: 'EVIDENCE', context: 'Marks clues', candidates: ['EVIDENCE', 'CLUE', 'PROOF', 'FOUND']),
    _CipherEntry(symbol: '⊗', meaning: 'CONFIRMED', context: 'Verification mark', candidates: ['CONFIRMED', 'VERIFIED', 'PROVEN', 'YES']),
    _CipherEntry(symbol: 'σ', meaning: 'LOCATION / PLACE', context: 'Geographic marker', candidates: ['LOCATION', 'PLACE', 'SITE', 'ADDRESS']),
    _CipherEntry(symbol: '⊞', meaning: 'DOCUMENT / RECORD', context: 'File reference', candidates: ['DOCUMENT', 'RECORD', 'FILE', 'REPORT']),
  ];

  int get _confirmedCount => _confirmedMappings.length;
  int get _totalCount => _entries.length;
  bool get _isComplete => _confirmedCount >= _totalCount;

  void _confirmMapping(String symbol, String meaning) {
    setState(() {
      _confirmedMappings[symbol] = meaning;
      _selectedEntry = null;
    });
    if (_isComplete) {
      ref.read(gameControllerProvider.notifier).viewNode('ch7_decode_page1');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.paperWarm,
      body: Column(
        children: [
          // ── Header ─────────────────────────────────────────────────────
          _DecodeHeader(
            confirmed: _confirmedCount,
            total: _totalCount,
            isComplete: _isComplete,
            onClose: () => context.pop(),
          ),

          // ── Progress bar ───────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: _confirmedCount / _totalCount,
                backgroundColor: AppColors.paperLine,
                color: AppColors.accentGold,
                minHeight: 4,
              ),
            ),
          ),

          const SizedBox(height: 8),

          // ── Current page context ───────────────────────────────────────
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF1E180A),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.paperLine),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('CURRENT PAGE', style: GoogleFonts.sora(
                fontSize: 9, color: AppColors.inkColor.withOpacity(0.4), letterSpacing: 2,
              )),
              const SizedBox(height: 6),
              Text(
                '∆ RH — ⊕ diner 4× / ε timeline → Nov 14 ???',
                style: GoogleFonts.caveat(fontSize: 16, color: AppColors.inkColor, height: 1.4),
              ),
            ]),
          ),

          const SizedBox(height: 12),

          // ── Cipher key grid ────────────────────────────────────────────
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 2.8,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
              ),
              itemCount: _entries.length,
              itemBuilder: (ctx, i) {
                final entry = _entries[i];
                final isConfirmed = _confirmedMappings.containsKey(entry.symbol);
                final isSelected = _selectedEntry?.symbol == entry.symbol;
                return _CipherCell(
                  entry: entry,
                  confirmedMeaning: _confirmedMappings[entry.symbol],
                  isSelected: isSelected,
                  onTap: isConfirmed ? null : () {
                    setState(() => _selectedEntry = isSelected ? null : entry);
                  },
                ).animate(delay: Duration(milliseconds: i * 30)).fadeIn(duration: 200.ms);
              },
            ),
          ),

          // ── Selection panel (when a symbol is selected) ───────────────
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            height: _selectedEntry != null ? 180 : 0,
            child: _selectedEntry != null
                ? _CandidatePanel(
                    entry: _selectedEntry!,
                    onConfirm: (meaning) => _confirmMapping(_selectedEntry!.symbol, meaning),
                    onDismiss: () => setState(() => _selectedEntry = null),
                  ).animate().slideY(begin: 0.3).fadeIn(duration: 200.ms)
                : null,
          ),

          // ── Bottom controls ────────────────────────────────────────────
          if (!_isComplete)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  HintPill(onTap: () => setState(() => _showHint = !_showHint), tiersUsed: _hintTier),
                  Text('Tap a symbol to begin decoding', style: GoogleFonts.sora(
                    fontSize: 12, color: AppColors.inkColor.withOpacity(0.4),
                  )),
                ],
              ),
            )
          else
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              child: GlowButton(
                label: 'Apply to Notebook',
                icon: Icons.auto_fix_high,
                onTap: () => context.pop(),
                color: AppColors.accentGold,
              ),
            ),
        ],
      ),
    );
  }
}

class _CipherEntry {
  const _CipherEntry({required this.symbol, required this.meaning, required this.context, required this.candidates});
  final String symbol, meaning, context;
  final List<String> candidates;
}

class _DecodeHeader extends StatelessWidget {
  const _DecodeHeader({required this.confirmed, required this.total, required this.isComplete, required this.onClose});
  final int confirmed, total;
  final bool isComplete;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 52, 16, 12),
      child: Row(children: [
        GestureDetector(onTap: onClose, child: const Icon(Icons.close, color: AppColors.inkColor, size: 22)),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('CIPHER DECODER', style: GoogleFonts.sora(
              fontSize: 10, color: AppColors.accentGold.withOpacity(0.7), letterSpacing: 2,
            )),
            Text("Jess's Shorthand Key", style: GoogleFonts.caveat(fontSize: 16, color: AppColors.inkColor)),
          ]),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: isComplete ? AppColors.accentGreen.withOpacity(0.12) : AppColors.bgCard,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: isComplete ? AppColors.accentGreen.withOpacity(0.4) : AppColors.border),
          ),
          child: Text(
            '$confirmed / $total',
            style: GoogleFonts.sora(
              fontSize: 13, fontWeight: FontWeight.w700,
              color: isComplete ? AppColors.accentGreen : AppColors.accentGold,
            ),
          ),
        ),
      ]),
    );
  }
}

class _CipherCell extends StatelessWidget {
  const _CipherCell({required this.entry, required this.confirmedMeaning, required this.isSelected, required this.onTap});
  final _CipherEntry entry;
  final String? confirmedMeaning;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isConfirmed = confirmedMeaning != null;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: isConfirmed
              ? AppColors.accentGold.withOpacity(0.08)
              : isSelected
                  ? AppColors.bgHighlight
                  : AppColors.bgCard,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isConfirmed
                ? AppColors.accentGold.withOpacity(0.5)
                : isSelected
                    ? AppColors.accentBlue.withOpacity(0.6)
                    : AppColors.border,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            // Symbol
            Text(entry.symbol, style: GoogleFonts.caveat(
              fontSize: 24, color: isConfirmed ? AppColors.accentGold : AppColors.inkColor,
            )),
            const SizedBox(width: 10),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(
                  isConfirmed ? confirmedMeaning! : '???',
                  style: GoogleFonts.sora(
                    fontSize: 11, fontWeight: FontWeight.w600,
                    color: isConfirmed ? AppColors.accentGold : AppColors.textMuted,
                  ),
                  maxLines: 1, overflow: TextOverflow.ellipsis,
                ),
                Text(entry.context, style: GoogleFonts.sora(
                  fontSize: 9, color: AppColors.textMuted.withOpacity(0.6),
                )),
              ]),
            ),
            if (isConfirmed)
              const Icon(Icons.check_circle, color: AppColors.accentGold, size: 14),
          ],
        ),
      ),
    );
  }
}

class _CandidatePanel extends StatelessWidget {
  const _CandidatePanel({required this.entry, required this.onConfirm, required this.onDismiss});
  final _CipherEntry entry;
  final void Function(String) onConfirm;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Text(entry.symbol, style: GoogleFonts.caveat(fontSize: 32, color: AppColors.accentGold)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Select the meaning:', style: GoogleFonts.sora(fontSize: 13, color: AppColors.textPrimary)),
                Text(entry.context, style: GoogleFonts.sora(fontSize: 11, color: AppColors.textMuted)),
              ]),
            ),
            GestureDetector(onTap: onDismiss, child: const Icon(Icons.close, color: AppColors.textMuted, size: 20)),
          ]),
          const SizedBox(height: 12),
          Expanded(
            child: Row(
              children: entry.candidates.map((c) => Expanded(
                child: GestureDetector(
                  onTap: () => onConfirm(c),
                  child: Container(
                    margin: const EdgeInsets.only(right: 6),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: AppColors.bgElevated,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Center(
                      child: Text(c, style: GoogleFonts.sora(
                        fontSize: 10, color: AppColors.textPrimary, fontWeight: FontWeight.w500,
                      ), textAlign: TextAlign.center),
                    ),
                  ),
                ),
              )).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
