import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
import '../widgets/shared_widgets.dart';

// ── Laptop Browser Sim ────────────────────────────────────────────────────────
// History list of Jess's searches → static "page" views per entry.
class LaptopBrowserScreen extends StatefulWidget {
  const LaptopBrowserScreen({super.key});
  @override
  State<LaptopBrowserScreen> createState() => _LaptopBrowserScreenState();
}

class _LaptopBrowserScreenState extends State<LaptopBrowserScreen> {
  _HistoryEntry? _activeEntry;

  static const _history = [
    _HistoryEntry(
      id: 'h1',
      query: 'canal runoff illness millhaven low row',
      pageTitle: 'Search: canal runoff illness millhaven — Results',
      date: 'Sep 17',
      type: 'search',
      locked: false,
      content: [
        _PageItem(headline: 'Millhaven Register: Illness Cluster on Low Row — Residents Speak Out (2022)', body: 'Residents of Low Row have reported an unusual concentration of respiratory illness...'),
        _PageItem(headline: 'County Health Dept: No Evidence of Environmental Cause (2022)', body: 'Officials said water testing showed levels within acceptable ranges...'),
        _PageItem(headline: 'Grant Paper Mill — Wikipedia', body: 'The Grant Paper Mill (est. 1907) operated in Millhaven until partial closure in 1995...'),
      ],
      evidencePhrases: ['canal runoff', 'Low Row'],
    ),
    _HistoryEntry(
      id: 'h2',
      query: 'paper mill drum disposal 1990s regulations',
      pageTitle: 'EPA Archive: Drum Disposal Compliance 1985–2000',
      date: 'Sep 15',
      type: 'article',
      locked: false,
      content: [
        _PageItem(headline: 'EPA Circular 8R-1995: Hazardous Drum Disposal Requirements', body: 'Mills operating chemical treatment processes were required to file annual disposal audits with county...'),
        _PageItem(headline: 'Millhaven County Audit Filing — Grant Paper Mill (1996) — FILED LATE', body: 'Remediation report signed off on 14 March 1996. Countersigned: T. Reid — Maintenance Lead.'),
      ],
      evidencePhrases: ['T. Reid — Maintenance Lead'],
    ),
    _HistoryEntry(
      id: 'h3',
      query: 'danny marsh millhaven drowning 1999',
      pageTitle: 'Search: danny marsh millhaven — Results',
      date: 'Sep 10',
      type: 'search',
      locked: false,
      content: [
        _PageItem(headline: 'Millhaven Register Archive: Local Teen Drowns in Canal (Sep 4, 1999)', body: '"Daniel Marsh, 16, was reported missing Saturday evening. His body was recovered Sunday..."'),
        _PageItem(headline: 'Millhaven Fire Dept Memorial — Danny Marsh', body: 'A bench was dedicated in 2001 at the canal park in memory of Daniel Marsh...'),
      ],
      evidencePhrases: ['Daniel Marsh, 16, was reported missing'],
    ),
    _HistoryEntry(
      id: 'h4',
      query: 'millhaven county birth records 1982 1983',
      pageTitle: 'County Records Portal — Search',
      date: 'Sep 9',
      type: 'search',
      locked: false,
      content: [
        _PageItem(headline: 'Search Results: Raymond Holt — No Birth Record Found', body: 'No record matching "Raymond Holt" born 1982–1983 in Millhaven County. Suggest broadening search...'),
      ],
      evidencePhrases: ['No record matching "Raymond Holt"'],
    ),
    _HistoryEntry(
      id: 'h5', query: '—', pageTitle: 'Locked — requires investigation',
      date: '--', type: 'search', locked: true, content: [], evidencePhrases: [],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A28),
      body: Column(
        children: [
          // Window chrome
          _BrowserWindowBar(title: _activeEntry?.pageTitle ?? 'Safari — History', onBack: _activeEntry != null ? () => setState(() => _activeEntry = null) : null),

          // URL bar
          _UrlBar(url: _activeEntry?.query ?? 'History'),

          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: _activeEntry != null
                  ? _PageView(entry: _activeEntry!)
                  : _HistoryView(history: _history, onSelect: (e) => setState(() => _activeEntry = e)),
            ),
          ),
        ],
      ),
    );
  }
}

class _HistoryEntry {
  const _HistoryEntry({
    required this.id, required this.query, required this.pageTitle, required this.date,
    required this.type, required this.locked, required this.content, required this.evidencePhrases,
  });
  final String id, query, pageTitle, date, type;
  final bool locked;
  final List<_PageItem> content;
  final List<String> evidencePhrases;
}

class _PageItem {
  const _PageItem({required this.headline, required this.body});
  final String headline, body;
}

class _BrowserWindowBar extends StatelessWidget {
  const _BrowserWindowBar({required this.title, required this.onBack});
  final String title;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      color: const Color(0xFF262636),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(children: [
        Container(width: 12, height: 12, decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFFFF5F56))),
        const SizedBox(width: 6),
        Container(width: 12, height: 12, decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFFFFBD2E))),
        const SizedBox(width: 6),
        Container(width: 12, height: 12, decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFF27C93F))),
        const SizedBox(width: 12),
        if (onBack != null)
          GestureDetector(onTap: onBack, child: const Icon(Icons.arrow_back_ios, color: AppColors.textSecondary, size: 14)),
        const SizedBox(width: 6),
        Expanded(child: Center(child: Text(title, style: GoogleFonts.sora(
          fontSize: 12, color: Colors.white.withOpacity(0.6),
        ), maxLines: 1, overflow: TextOverflow.ellipsis))),
        GestureDetector(onTap: () => Navigator.of(context).pop(),
            child: const Icon(Icons.close, color: AppColors.textMuted, size: 16)),
      ]),
    );
  }
}

class _UrlBar extends StatelessWidget {
  const _UrlBar({required this.url});
  final String url;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      color: const Color(0xFF1E1E2E),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.06),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(children: [
          const Icon(Icons.lock_outline, color: AppColors.accentGreen, size: 13),
          const SizedBox(width: 6),
          Expanded(child: Text(url, style: GoogleFonts.sora(
            fontSize: 12, color: Colors.white.withOpacity(0.5),
          ), maxLines: 1, overflow: TextOverflow.ellipsis)),
        ]),
      ),
    );
  }
}

class _HistoryView extends StatelessWidget {
  const _HistoryView({required this.history, required this.onSelect});
  final List<_HistoryEntry> history;
  final void Function(_HistoryEntry) onSelect;

  @override
  Widget build(BuildContext context) {
    // Group by date
    final Map<String, List<_HistoryEntry>> grouped = {};
    for (final e in history) {
      (grouped[e.date] ??= []).add(e);
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('BROWSING HISTORY', style: GoogleFonts.sora(
          fontSize: 10, color: AppColors.textMuted, letterSpacing: 2,
        )),
        const SizedBox(height: 12),
        ...grouped.entries.map((entry) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(entry.key, style: GoogleFonts.sora(
                fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white.withOpacity(0.4),
              )),
            ),
            ...entry.value.map((h) => _HistoryRow(entry: h, onTap: h.locked ? null : () => onSelect(h))
                .animate().fadeIn(duration: 200.ms)),
          ],
        )),
      ],
    );
  }
}

class _HistoryRow extends StatelessWidget {
  const _HistoryRow({required this.entry, required this.onTap});
  final _HistoryEntry entry;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(children: [
          Icon(
            entry.locked ? Icons.lock : entry.type == 'search' ? Icons.search : Icons.article_outlined,
            color: entry.locked ? AppColors.textMuted : AppColors.accentBlue,
            size: 16,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(
                entry.locked ? 'Locked — requires investigation' : entry.pageTitle,
                style: GoogleFonts.sora(
                  fontSize: 13,
                  color: entry.locked ? Colors.white.withOpacity(0.2) : AppColors.accentBlue,
                ),
                maxLines: 1, overflow: TextOverflow.ellipsis,
              ),
              Text(
                entry.locked ? '' : '"${entry.query}"',
                style: GoogleFonts.sora(fontSize: 11, color: Colors.white.withOpacity(0.3)),
                maxLines: 1, overflow: TextOverflow.ellipsis,
              ),
            ]),
          ),
        ]),
      ),
    );
  }
}

class _PageView extends StatelessWidget {
  const _PageView({required this.entry});
  final _HistoryEntry entry;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(entry.pageTitle, style: GoogleFonts.sora(
          fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white,
        )),
        const SizedBox(height: 6),
        Text('Search: "${entry.query}"', style: GoogleFonts.sora(
          fontSize: 12, color: Colors.white.withOpacity(0.4),
        )),
        const SizedBox(height: 16),
        Divider(color: Colors.white.withOpacity(0.08)),
        const SizedBox(height: 8),
        ...entry.content.map((item) => Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.bgCard,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _buildHighlightedText(item.headline, entry.evidencePhrases, true),
            const SizedBox(height: 6),
            _buildHighlightedText(item.body, entry.evidencePhrases, false),
          ]),
        )),
      ],
    );
  }

  Widget _buildHighlightedText(String text, List<String> phrases, bool isHeadline) {
    // Simple highlight of evidence phrases
    Widget result = Text(text, style: GoogleFonts.sora(
      fontSize: isHeadline ? 14 : 13,
      fontWeight: isHeadline ? FontWeight.w600 : FontWeight.w400,
      color: isHeadline ? Colors.white : Colors.white.withOpacity(0.65),
      height: 1.5,
    ));

    for (final phrase in phrases) {
      if (text.contains(phrase)) {
        return RichText(
          text: TextSpan(
            style: GoogleFonts.sora(
              fontSize: isHeadline ? 14 : 13,
              fontWeight: isHeadline ? FontWeight.w600 : FontWeight.w400,
              color: isHeadline ? Colors.white : Colors.white.withOpacity(0.65),
              height: 1.5,
            ),
            children: _buildSpans(text, phrase),
          ),
        );
      }
    }
    return result;
  }

  List<TextSpan> _buildSpans(String text, String phrase) {
    final parts = text.split(phrase);
    final spans = <TextSpan>[];
    for (int i = 0; i < parts.length; i++) {
      spans.add(TextSpan(text: parts[i]));
      if (i < parts.length - 1) {
        spans.add(TextSpan(
          text: phrase,
          style: const TextStyle(
            color: AppColors.accentGold,
            fontWeight: FontWeight.w600,
            decoration: TextDecoration.underline,
            decorationColor: AppColors.accentGold,
          ),
        ));
      }
    }
    return spans;
  }
}
