import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
import '../widgets/shared_widgets.dart';

// ── Notebook Page Viewer ───────────────────────────────────────────────────────
// Warm paper pages with handwritten shorthand. Swipe to turn pages.
// Pre-decode: raw shorthand illegible. Post-decode: resolved text visible.
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/state/game_controller.dart';

class NotebookViewerScreen extends ConsumerStatefulWidget {
  const NotebookViewerScreen({super.key});
  @override
  ConsumerState<NotebookViewerScreen> createState() => _NotebookViewerScreenState();
}

class _NotebookViewerScreenState extends ConsumerState<NotebookViewerScreen>
    with SingleTickerProviderStateMixin {
  int _pageIndex = 0;
  bool _showDecodeOverlay = false;

  static const _pages = [
    _NotebookPage(
      number: 1,
      preDecodeLines: [
        '∆ RH — ⊕ diner 4× /',
        'ε timeline → Nov 14 ???',
        '∞ county records ⊗ DOB mismatch',
        '★ G.family — ◈ 1999',
        '✦ canal → σ Low Row illness',
        '⊞ T.R. sign-off — (see: ε doc 4)',
        '// who was at the canal that night?',
      ],
      decodedLines: [
        'Ray Holt — at diner 4 nights / watching',
        'Check timeline → Nov 14 (when was this?)',
        'County records — DOB mismatch CONFIRMED',
        'Grant family — connected to 1999 incident',
        'Canal → source of Low Row illness cluster',
        'T. Reid signed off — (see document 4)',
        '// who was at the canal that night?',
      ],
      title: 'Initial notes — Unit 114',
    ),
    _NotebookPage(
      number: 2,
      preDecodeLines: [
        'RH = ∞ DM ?',
        'ε face → ◈ diner photo',
        '∆ age: ~41 / DM born 1983',
        '⊗ records: no "Ray Holt" born Millhaven',
        'σ intake form — handwriting ⊕ match?',
        '// HE NEVER LEFT',
      ],
      decodedLines: [
        'Ray Holt = possibly Danny Marsh?',
        'Check face → compare diner photo',
        'Age: ~41 / Danny Marsh born 1983 — MATCHES',
        'Records: no "Ray Holt" born in Millhaven county',
        'Intake form — handwriting match needed?',
        '// HE NEVER LEFT',
      ],
      title: 'Page 2 — Identity question',
    ),
    _NotebookPage(
      number: 3,
      preDecodeLines: [
        '∞ E.Grant — mayor / 1999: age 19',
        'σ present at canal ◈ that night',
        '★ father: Charles Grant — mill owner',
        'ε dump: after-hours / witnesses ⊗',
        '◈ cover-up duration: 20yr+',
        '⊞ who helped DM disappear?',
        '∆ family friend — not named',
      ],
      decodedLines: [
        'Ellen Grant — mayor / was 19 in 1999',
        'Was present at canal that night',
        'Father: Charles Grant — mill owner, now dead',
        'Dump: after-hours operation / witnesses silenced',
        'Cover-up duration: 20+ years, ongoing',
        'Who helped Danny disappear?',
        'A family friend — identity unknown',
      ],
      title: 'Page 3 — The Grant family',
    ),
    _NotebookPage(
      number: 4,
      preDecodeLines: [
        '// WHERE IS SHE',
        '∆ safe if → ε quiet',
        'σ mill storage bldg — rear entrance',
        '⊗ DO NOT text this number again',
        '∞ someone will find these notes',
        '★ finish what I started',
      ],
      decodedLines: [
        '// WHERE IS SHE — (this page written later?)',
        'Safe only if → investigation stays quiet',
        'Mill storage building — rear entrance',
        'DO NOT text this number again',
        'Someone WILL find these notes',
        'Finish what I started — Jess',
      ],
      title: 'Page 4 — Final entries',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final pageNum = _pageIndex + 1;
    final isDecoded = ref.watch(hasFlagProvider('decoded_page$pageNum')) ||
        ref.watch(hasFlagProvider('decoded_notebook_complete'));

    return Scaffold(
      backgroundColor: AppColors.paperWarm,
      body: Column(
        children: [
          // Top nav
          _NotebookTopBar(
            pageIndex: _pageIndex,
            pageCount: _pages.length,
            isDecoded: isDecoded,
            onBack: () => context.pop(),
            onDecode: isDecoded ? null : () => context.push('/notebook/decode'),
          ),

          // Page viewer
          Expanded(
            child: _PageView(
              page: _pages[_pageIndex],
              isDecoded: isDecoded,
              onSwipeLeft: _pageIndex < _pages.length - 1
                  ? () => setState(() => _pageIndex++)
                  : null,
              onSwipeRight: _pageIndex > 0
                  ? () => setState(() => _pageIndex--)
                  : null,
            ),
          ),

          // Page indicator
          _PageIndicator(current: _pageIndex, total: _pages.length),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _NotebookPage {
  const _NotebookPage({
    required this.number, required this.preDecodeLines,
    required this.decodedLines, required this.title,
  });
  final int number;
  final List<String> preDecodeLines;
  final List<String> decodedLines;
  final String title;
}

// ── Top navigation bar ─────────────────────────────────────────────────────────
class _NotebookTopBar extends StatelessWidget {
  const _NotebookTopBar({
    required this.pageIndex, required this.pageCount, required this.isDecoded,
    required this.onBack, required this.onDecode,
  });
  final int pageIndex, pageCount;
  final bool isDecoded;
  final VoidCallback onBack;
  final VoidCallback? onDecode;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 52, 16, 12),
      color: AppColors.paperWarm,
      child: Row(children: [
        GestureDetector(
          onTap: onBack,
          child: const Icon(Icons.arrow_back, color: AppColors.inkColor, size: 22),
        ),
        const SizedBox(width: 12),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('NOTEBOOK', style: GoogleFonts.sora(
            fontSize: 10, color: AppColors.inkColor.withOpacity(0.5), letterSpacing: 2,
          )),
          Text('Jess Cole — personal', style: GoogleFonts.caveat(
            fontSize: 16, color: AppColors.inkColor,
          )),
        ]),
        const Spacer(),
        if (!isDecoded && onDecode != null)
          GestureDetector(
            onTap: onDecode,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                color: AppColors.accentGold.withOpacity(0.12),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.accentGold.withOpacity(0.4)),
              ),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                const Icon(Icons.auto_fix_high, color: AppColors.accentGold, size: 14),
                const SizedBox(width: 5),
                Text('Decode', style: GoogleFonts.sora(
                  fontSize: 12, color: AppColors.accentGold, fontWeight: FontWeight.w600,
                )),
              ]),
            ),
          )
        else if (isDecoded)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.accentGreen.withOpacity(0.12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              const Icon(Icons.check_circle_outline, color: AppColors.accentGreen, size: 14),
              const SizedBox(width: 4),
              Text('Decoded', style: GoogleFonts.sora(fontSize: 12, color: AppColors.accentGreen)),
            ]),
          ),
      ]),
    );
  }
}

// ── Page view ──────────────────────────────────────────────────────────────────
class _PageView extends StatelessWidget {
  const _PageView({
    required this.page, required this.isDecoded,
    required this.onSwipeLeft, required this.onSwipeRight,
  });
  final _NotebookPage page;
  final bool isDecoded;
  final VoidCallback? onSwipeLeft;
  final VoidCallback? onSwipeRight;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onHorizontalDragEnd: (d) {
        if (d.primaryVelocity! < -200) onSwipeLeft?.call();
        if (d.primaryVelocity! > 200) onSwipeRight?.call();
      },
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFF1E180A),
            borderRadius: BorderRadius.circular(4),
            boxShadow: [
              const BoxShadow(color: Color(0x55000000), blurRadius: 20, offset: Offset(0, 6)),
              BoxShadow(color: const Color(0xFFD4C8A8).withOpacity(0.03), blurRadius: 0, spreadRadius: 0),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: Stack(
              children: [
                // Ruled lines
                CustomPaint(size: Size.infinite, painter: _RuledLinePainter()),

                // Red margin line
                Positioned(
                  left: 52, top: 0, bottom: 0,
                  child: Container(width: 1, color: const Color(0x33E03E3E)),
                ),

                // Content
                Padding(
                  padding: const EdgeInsets.fromLTRB(64, 24, 20, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Page title / header
                      Text(page.title, style: GoogleFonts.caveat(
                        fontSize: 14, color: AppColors.inkColor.withOpacity(0.5),
                        fontStyle: FontStyle.italic,
                      )),
                      const SizedBox(height: 4),
                      Container(height: 1, color: AppColors.inkColor.withOpacity(0.15)),
                      const SizedBox(height: 12),

                      // Lines
                      ...List.generate(
                        isDecoded ? page.decodedLines.length : page.preDecodeLines.length,
                        (i) => Padding(
                          padding: const EdgeInsets.only(bottom: 14),
                          child: _NotebookLine(
                            text: isDecoded ? page.decodedLines[i] : page.preDecodeLines[i],
                            isDecoded: isDecoded,
                            lineIndex: i,
                          ).animate(delay: Duration(milliseconds: i * 30)).fadeIn(duration: 200.ms),
                        ),
                      ),

                      if (!isDecoded) ...[
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: AppColors.accentGold.withOpacity(0.06),
                            border: Border.all(color: AppColors.accentGold.withOpacity(0.2)),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            'Shorthand — decode key required to read these notes',
                            style: GoogleFonts.sora(fontSize: 10, color: AppColors.accentGold.withOpacity(0.6)),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),

                // Page curl corner
                Positioned(
                  bottom: 0, right: 0,
                  child: CustomPaint(
                    size: const Size(32, 32),
                    painter: _PageCurlPainter(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RuledLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0x12D4C8A8)..strokeWidth = 1;
    const spacing = 28.0;
    for (double y = 52; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }
  @override
  bool shouldRepaint(_) => false;
}

class _PageCurlPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(size.width, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path, Paint()..color = const Color(0xFF120E06));
    canvas.drawLine(
      Offset(0, size.height),
      Offset(size.width, 0),
      Paint()..color = const Color(0xFF2A2010)..strokeWidth = 1,
    );
  }
  @override
  bool shouldRepaint(_) => false;
}

class _NotebookLine extends StatelessWidget {
  const _NotebookLine({required this.text, required this.isDecoded, required this.lineIndex});
  final String text;
  final bool isDecoded;
  final int lineIndex;

  @override
  Widget build(BuildContext context) {
    final isComment = text.startsWith('//');
    return Text(
      text,
      style: GoogleFonts.caveat(
        fontSize: isComment ? 15 : 17,
        color: isDecoded
            ? (isComment ? AppColors.inkDecoded.withOpacity(0.7) : AppColors.inkDecoded)
            : (isComment ? AppColors.inkColor.withOpacity(0.6) : AppColors.inkColor),
        fontStyle: isComment ? FontStyle.italic : FontStyle.normal,
        fontWeight: isComment ? FontWeight.w400 : FontWeight.w600,
        height: 1.2,
      ),
    );
  }
}

class _PageIndicator extends StatelessWidget {
  const _PageIndicator({required this.current, required this.total});
  final int current, total;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ...List.generate(total, (i) => Container(
          width: i == current ? 20 : 8,
          height: 6,
          margin: const EdgeInsets.symmetric(horizontal: 3),
          decoration: BoxDecoration(
            color: i == current
                ? AppColors.accentGold
                : AppColors.inkColor.withOpacity(0.2),
            borderRadius: BorderRadius.circular(3),
          ),
        )),
        const SizedBox(width: 12),
        Text('${current + 1} / $total', style: GoogleFonts.sora(
          fontSize: 11, color: AppColors.inkColor.withOpacity(0.4),
        )),
      ],
    );
  }
}
