import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/state/game_controller.dart';
import '../core/story_engine/story_node.dart';
import '../theme/app_colors.dart';

// ── Laptop Browser Sim ────────────────────────────────────────────────────────
// History = unlocked `browser` nodes (Ch4 searches + Ch5 birth-index search).
// Node content renders as the result page; opening marks viewed (autosave +
// any board pin, e.g. the no-birth-record pin).
class LaptopBrowserScreen extends ConsumerStatefulWidget {
  const LaptopBrowserScreen({super.key});
  @override
  ConsumerState<LaptopBrowserScreen> createState() => _LaptopBrowserScreenState();
}

/// Search-bar presentation per node (query line + page title); body text comes
/// from the node itself.
const _browserMeta = <String, ({String query, String title})>{
  'ch4_browser_intro': (query: 'History', title: 'Safari — History'),
  'ch4_search_runoff': (
    query: 'paper mill runoff contamination symptoms',
    title: 'Public health forum — 3 posts',
  ),
  'ch4_search_mill_closure': (
    query: 'Millhaven Grant family mill closure 1998',
    title: 'Millhaven Register (scan) — Mill Closure',
  ),
  'ch4_search_drowning': (
    query: 'Danny Marsh canal drowning 2006',
    title: 'ARCHIVE: Search called off after nine days',
  ),
  'ch4_search_cancer_cluster': (
    query: 'low row cancer cluster',
    title: 'Search: low row cancer cluster — 0 results',
  ),
  'ch5_search_birth_records': (
    query: 'Holt Millhaven county birth records',
    title: 'County Records Portal — Search',
  ),
};

class _LaptopBrowserScreenState extends ConsumerState<LaptopBrowserScreen> {
  _HistoryEntry? _activeEntry;

  void _select(_HistoryEntry e) {
    ref.read(gameControllerProvider.notifier).viewNode(e.id);
    setState(() => _activeEntry = e);
  }

  List<_HistoryEntry> _historyFrom(List<StoryNode> nodes) => [
        for (final n in nodes)
          if (n.nodeId != 'ch4_browser_intro') // intro is ambience, not a row
            _HistoryEntry(
              id: n.nodeId,
              query: _browserMeta[n.nodeId]?.query ?? n.nodeId,
              pageTitle: _browserMeta[n.nodeId]?.title ?? 'Result',
              date: '',
              type: 'search',
              locked: false,
              content: [
                _PageItem(
                  headline: _browserMeta[n.nodeId]?.title ?? 'Result',
                  body: n.content ?? '',
                ),
              ],
              evidencePhrases: const [],
            ),
      ];

  @override
  Widget build(BuildContext context) {
    // Entering the browser views the Ch4 intro node, which unlocks the
    // four authored searches on first visit.
    final nodes =
        ref.watch(unlockedNodesProvider(device: 'laptop', app: 'browser'));
    if (nodes.any((n) => n.nodeId == 'ch4_browser_intro') &&
        !ref.watch(nodeViewedProvider('ch4_browser_intro'))) {
      WidgetsBinding.instance.addPostFrameCallback((_) =>
          ref.read(gameControllerProvider.notifier).viewNode('ch4_browser_intro'));
    }
    final _history = _historyFrom(nodes);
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
                  : _HistoryView(history: _history, onSelect: _select),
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
