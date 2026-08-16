import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';

// ── Endgame Evidence Curation ──────────────────────────────────────────────────
// Player selects evidence to include in final case file.
// Grouped by implicated party. Running "case strength" indicator.
// Submit is irreversible.
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/state/ending_resolver.dart';
import '../core/state/game_controller.dart';

class EndgameCurationScreen extends ConsumerStatefulWidget {
  const EndgameCurationScreen({super.key});
  @override
  ConsumerState<EndgameCurationScreen> createState() => _EndgameCurationScreenState();
}

class _EndgameCurationScreenState extends ConsumerState<EndgameCurationScreen> {
  final Set<String> _included = {};
  bool _submitted = false;
  bool _showSubmitConfirm = false;

  // TODO(backend): load evidence items from save state (viewedNodeIds → evidenceItems)
  static const _groups = [
    _EvidenceGroup(
      label: 'Re: Ray Holt / Danny Marsh',
      color: AppColors.accentRed,
      icon: Icons.person,
      items: [
        _EvidenceItem(id: 'ray_dob', label: 'DOB Mismatch — Intake Form', source: 'Laptop → Email → Attachment', weight: 'Strong'),
        _EvidenceItem(id: 'ray_gps', label: 'Jess watched diner — 4 nights', source: 'Smartwatch GPS', weight: 'Strong'),
        _EvidenceItem(id: 'ray_texts', label: 'Texts sent from Jess\'s number = Danny', source: 'Phone Messages', weight: 'Confirmed'),
        _EvidenceItem(id: 'ray_dashcam', label: 'Dashcam — confrontation Sep 18', source: 'Dashcam SD Card', weight: 'Visual'),
      ],
    ),
    _EvidenceGroup(
      label: 'Re: Ellen Grant',
      color: AppColors.accentGold,
      icon: Icons.account_balance,
      items: [
        _EvidenceItem(id: 'ellen_canal', label: 'Ellen present at canal — 1999', source: 'Notebook → decoded', weight: 'Strong'),
        _EvidenceItem(id: 'ellen_final_clip', label: 'Dashcam — Ellen at canal (final clip)', source: 'Dashcam SD Card', weight: 'Visual'),
        _EvidenceItem(id: 'ellen_illness', label: 'Low Row illness — linked to Grant Mill', source: 'Browser History + Hospital Records', weight: 'Circumstantial'),
        _EvidenceItem(id: 'ellen_coverup', label: '20yr cover-up — Grant signatures on report', source: 'Laptop → Email', weight: 'Documentary'),
      ],
    ),
    _EvidenceGroup(
      label: 'Re: Sam\'s Own Family',
      color: AppColors.accentPurple,
      icon: Icons.family_restroom,
      items: [
        _EvidenceItem(id: 'sam_father', label: "T. Reid signed remediation report", source: 'Browser History', weight: 'Documentary'),
        _EvidenceItem(id: 'sam_complicit', label: 'Reid signature co-signs cover-up', source: 'Notebook + Email cross-ref', weight: 'Implicating'),
      ],
    ),
  ];

  String _getStrength(String groupId) {
    final groupItems = _groups.firstWhere((g) => g.items.any((i) => i.id == groupId)).items;
    final included = groupItems.where((i) => _included.contains(i.id)).length;
    if (included == 0) return 'thin';
    if (included >= groupItems.length) return 'strong';
    return 'partial';
  }

  Color _strengthColor(String strength) {
    switch (strength) {
      case 'strong': return AppColors.accentGreen;
      case 'partial': return AppColors.accentGold;
      default: return AppColors.accentRed;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgPrimary,
      body: Stack(
        children: [
          Column(
            children: [
              // ── Header ────────────────────────────────────────────────
              _CurationHeader(),

              // ── Evidence list ─────────────────────────────────────────
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
                  children: [
                    const SizedBox(height: 16),
                    Text(
                      'SELECT EVIDENCE FOR YOUR CASE FILE',
                      style: GoogleFonts.sora(fontSize: 10, color: AppColors.textMuted, letterSpacing: 2),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Your choices determine what you can prove — and what you cannot.',
                      style: GoogleFonts.sora(fontSize: 13, color: AppColors.textSecondary, height: 1.4),
                    ),
                    const SizedBox(height: 20),

                    ..._groups.asMap().entries.map((entry) => _EvidenceGroupWidget(
                      group: entry.value,
                      included: _included,
                      onToggle: (id) => setState(() {
                        if (_included.contains(id)) _included.remove(id);
                        else _included.add(id);
                      }),
                    ).animate(delay: Duration(milliseconds: entry.key * 100))
                        .fadeIn(duration: 300.ms).slideY(begin: 0.05)),
                  ],
                ),
              ),
            ],
          ),

          // ── Running summary ────────────────────────────────────────────
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: _SubmitBar(
              groups: _groups,
              included: _included,
              onSubmit: () => setState(() => _showSubmitConfirm = true),
            ),
          ),

          // ── Submit confirm ─────────────────────────────────────────────
          if (_showSubmitConfirm)
            _SubmitConfirmOverlay(
              onCancel: () => setState(() => _showSubmitConfirm = false),
              onConfirm: () {
                final ending = EndingResolver.resolve(_included);
                ref.read(gameControllerProvider.notifier).viewNode('ch10_curation');
                context.go('/endgame/epilogue/$ending');
              },
            ),
        ],
      ),
    );
  }
}

class _CurationHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 56, 16, 16),
      decoration: BoxDecoration(
        color: AppColors.bgSecondary,
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('FINAL CASE FILE', style: GoogleFonts.sora(
          fontSize: 10, color: AppColors.accentGold.withOpacity(0.7), letterSpacing: 3,
        )),
        const SizedBox(height: 6),
        Text('Millhaven — Unit 114', style: GoogleFonts.crimsonText(
          fontSize: 26, fontWeight: FontWeight.w700, color: AppColors.textPrimary,
        )),
        const SizedBox(height: 4),
        Text(
          'What you submit cannot be changed. Choose carefully.',
          style: GoogleFonts.sora(fontSize: 13, color: AppColors.textSecondary),
        ),
      ]),
    );
  }
}

class _EvidenceGroup {
  const _EvidenceGroup({required this.label, required this.color, required this.icon, required this.items});
  final String label;
  final Color color;
  final IconData icon;
  final List<_EvidenceItem> items;
}

class _EvidenceItem {
  const _EvidenceItem({required this.id, required this.label, required this.source, required this.weight});
  final String id, label, source, weight;
}

class _EvidenceGroupWidget extends StatelessWidget {
  const _EvidenceGroupWidget({required this.group, required this.included, required this.onToggle});
  final _EvidenceGroup group;
  final Set<String> included;
  final void Function(String) onToggle;

  @override
  Widget build(BuildContext context) {
    final includedCount = group.items.where((i) => included.contains(i.id)).length;
    final strength = includedCount == 0 ? 'thin' : includedCount >= group.items.length ? 'strong' : 'partial';

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: group.color.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          // Group header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: group.color.withOpacity(0.06),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
              border: Border(bottom: BorderSide(color: group.color.withOpacity(0.15))),
            ),
            child: Row(children: [
              Icon(group.icon, color: group.color, size: 18),
              const SizedBox(width: 8),
              Expanded(
                child: Text(group.label, style: GoogleFonts.sora(
                  fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white,
                )),
              ),
              // Strength indicator
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: _strengthColor(strength).withOpacity(0.12),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: _strengthColor(strength).withOpacity(0.4)),
                ),
                child: Text(
                  'case: $strength',
                  style: GoogleFonts.sora(
                    fontSize: 11, color: _strengthColor(strength), fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ]),
          ),

          // Items
          ...group.items.map((item) => _EvidenceToggleRow(
            item: item,
            isIncluded: included.contains(item.id),
            groupColor: group.color,
            onToggle: () => onToggle(item.id),
          )),
        ],
      ),
    );
  }

  Color _strengthColor(String s) {
    switch (s) {
      case 'strong': return AppColors.accentGreen;
      case 'partial': return AppColors.accentGold;
      default: return AppColors.textMuted;
    }
  }
}

class _EvidenceToggleRow extends StatelessWidget {
  const _EvidenceToggleRow({required this.item, required this.isIncluded, required this.groupColor, required this.onToggle});
  final _EvidenceItem item;
  final bool isIncluded;
  final Color groupColor;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onToggle,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: isIncluded ? groupColor.withOpacity(0.06) : Colors.transparent,
          border: Border(bottom: BorderSide(color: AppColors.border, width: 0.5)),
        ),
        child: Row(children: [
          // Toggle
          AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            width: 22, height: 22,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isIncluded ? groupColor : Colors.transparent,
              border: Border.all(
                color: isIncluded ? groupColor : AppColors.textMuted,
                width: 1.5,
              ),
            ),
            child: isIncluded
                ? const Center(child: Icon(Icons.check, color: Colors.white, size: 13))
                : null,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(item.label, style: GoogleFonts.sora(
                fontSize: 13,
                fontWeight: isIncluded ? FontWeight.w600 : FontWeight.w400,
                color: isIncluded ? Colors.white : AppColors.textSecondary,
              )),
              const SizedBox(height: 2),
              Row(children: [
                Text(item.source, style: GoogleFonts.sora(fontSize: 11, color: AppColors.textMuted)),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                  decoration: BoxDecoration(
                    color: AppColors.bgElevated, borderRadius: BorderRadius.circular(3),
                  ),
                  child: Text(item.weight, style: GoogleFonts.sora(
                    fontSize: 9, color: AppColors.textMuted, letterSpacing: 0.5,
                  )),
                ),
              ]),
            ]),
          ),
        ]),
      ),
    );
  }
}

class _SubmitBar extends StatelessWidget {
  const _SubmitBar({required this.groups, required this.included, required this.onSubmit});
  final List<_EvidenceGroup> groups;
  final Set<String> included;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final total = groups.fold<int>(0, (sum, g) => sum + g.items.length);
    final count = included.length;

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
      decoration: BoxDecoration(
        color: AppColors.bgSecondary,
        border: Border(top: BorderSide(color: AppColors.border)),
        boxShadow: [const BoxShadow(color: Color(0x44000000), blurRadius: 20, offset: Offset(0, -8))],
      ),
      child: Row(children: [
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('$count of $total pieces included', style: GoogleFonts.sora(
              fontSize: 13, color: AppColors.textSecondary,
            )),
            Text('Select key evidence for each party', style: GoogleFonts.sora(
              fontSize: 11, color: AppColors.textMuted,
            )),
          ]),
        ),
        const SizedBox(width: 12),
        GestureDetector(
          onTap: onSubmit,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
            decoration: BoxDecoration(
              color: count > 0 ? AppColors.accentRed : AppColors.bgElevated,
              borderRadius: BorderRadius.circular(12),
              boxShadow: count > 0
                  ? [BoxShadow(color: AppColors.accentRed.withOpacity(0.3), blurRadius: 16)]
                  : null,
            ),
            child: Text('Submit Case File', style: GoogleFonts.sora(
              fontSize: 14, fontWeight: FontWeight.w700,
              color: count > 0 ? Colors.white : AppColors.textMuted,
            )),
          ),
        ),
      ]),
    );
  }
}

class _SubmitConfirmOverlay extends StatelessWidget {
  const _SubmitConfirmOverlay({required this.onCancel, required this.onConfirm});
  final VoidCallback onCancel, onConfirm;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.overlayDark,
      child: Center(
        child: Container(
          margin: const EdgeInsets.all(32),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.bgCard,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.accentRed.withOpacity(0.4)),
          ),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            const Icon(Icons.gavel, color: AppColors.accentRed, size: 36),
            const SizedBox(height: 16),
            Text('Submit Case File?', style: GoogleFonts.sora(
              fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white,
            )),
            const SizedBox(height: 8),
            Text(
              'This cannot be undone. Your evidence selection will determine the confrontation and its outcome.',
              textAlign: TextAlign.center,
              style: GoogleFonts.sora(fontSize: 14, color: AppColors.textSecondary, height: 1.5),
            ),
            const SizedBox(height: 24),
            Row(children: [
              Expanded(
                child: GestureDetector(
                  onTap: onCancel,
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    decoration: BoxDecoration(
                      color: AppColors.bgElevated, borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text('Review', textAlign: TextAlign.center,
                        style: GoogleFonts.sora(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.textSecondary)),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: GestureDetector(
                  onTap: onConfirm,
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    decoration: BoxDecoration(
                      color: AppColors.accentRed, borderRadius: BorderRadius.circular(10),
                      boxShadow: [BoxShadow(color: AppColors.accentRed.withOpacity(0.4), blurRadius: 16)],
                    ),
                    child: Text('Submit', textAlign: TextAlign.center,
                        style: GoogleFonts.sora(fontSize: 15, fontWeight: FontWeight.w700, color: Colors.white)),
                  ),
                ),
              ),
            ]),
          ]),
        ),
      ),
    ).animate().fadeIn(duration: 200.ms);
  }
}
