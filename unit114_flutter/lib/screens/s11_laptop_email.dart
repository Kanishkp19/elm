import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/puzzles/puzzle_spec.dart';
import '../core/state/game_controller.dart';
import '../core/story_engine/story_node.dart';
import '../theme/app_colors.dart';
import '../widgets/puzzle_widget.dart';

// ── Laptop Email Client ────────────────────────────────────────────────────────
// Inbox = unlocked `email` nodes. Node content is the body; a presentation map
// supplies mail chrome (from/subject/attachment) the story schema doesn't carry.
// Opening an email marks its node viewed (autosave + any board pin).
class LaptopEmailScreen extends ConsumerStatefulWidget {
  const LaptopEmailScreen({super.key});
  @override
  ConsumerState<LaptopEmailScreen> createState() => _LaptopEmailScreenState();
}

/// Mail chrome per node_id (subject/sender/attachment) — the story JSON keys
/// on node_id + content only, so display metadata lives here (like s06).
const _mailMeta = <String, ({String from, String fromName, String subject, String? attachment})>{
  'ch2_email_records': (
    from: 'records@millhaven-county.gov',
    fromName: 'County Records Dept.',
    subject: 'Re: Records Request — Marsh, D. (1999-2003)',
    attachment: 'billing_summary_1999-2003.pdf',
  ),
  'ch2_email_source_r': (
    from: 'r.source@encrypted.net',
    fromName: 'R.',
    subject: 'Do not call this number again',
    attachment: null,
  ),
  'ch2_puzzle_redaction': (
    from: 'records@millhaven-county.gov',
    fromName: 'County Records Dept.',
    subject: 'Redacted billing codes — match against legend',
    attachment: 'billing_summary_redacted.pdf',
  ),
};

class _LaptopEmailScreenState extends ConsumerState<LaptopEmailScreen> {
  _Email? _selectedEmail;
  _Attachment? _openAttachment;

  List<_Email> _emailsFrom(List<StoryNode> nodes, Set<String> viewed) => [
        for (final n in nodes)
          if (_mailMeta[n.nodeId] case final m?)
            _Email(
              id: n.nodeId,
              from: m.from,
              fromName: m.fromName,
              subject: m.subject,
              preview: (n.content ?? '').length > 80
                  ? '${n.content!.substring(0, 80)}…'
                  : (n.content ?? ''),
              time: '',
              body: n.content ?? '',
              attachments: [
                if (m.attachment != null)
                  _Attachment(
                    name: m.attachment!,
                    isPuzzle: n.type == NodeType.puzzle,
                    type: 'PDF',
                  ),
              ],
              isRead: viewed.contains(n.nodeId),
              locked: false,
            ),
      ];

  void _select(_Email e) {
    ref.read(gameControllerProvider.notifier).viewNode(e.id);
    setState(() => _selectedEmail = e);
  }

  @override
  Widget build(BuildContext context) {
    final nodes = ref.watch(unlockedNodesProvider(device: 'laptop', app: 'email'));
    final gameState = ref.watch(gameControllerProvider).value;
    final _emails = _emailsFrom(nodes, gameState?.viewedNodeIds ?? const {});
    if (_openAttachment != null) {
      return _DocumentViewer(
        attachment: _openAttachment!,
        onClose: () => setState(() => _openAttachment = null),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFF1A1A28),
      body: Stack(
        children: [
          Column(
            children: [
              // Laptop window chrome
              _WindowBar(title: 'Mail — Jess Cole'),

              Expanded(
                child: _selectedEmail != null
                    ? _ReadingView(
                        email: _selectedEmail!,
                        onBack: () => setState(() => _selectedEmail = null),
                        onOpenAttachment: (a) => setState(() => _openAttachment = a),
                      )
                    : _InboxView(
                        emails: _emails,
                        onSelect: _select,
                      ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Attachment {
  const _Attachment({required this.name, required this.isPuzzle, required this.type});
  final String name, type;
  final bool isPuzzle;
}

class _Email {
  const _Email({
    required this.id, required this.from, required this.fromName, required this.subject,
    required this.preview, required this.time, required this.body, required this.attachments,
    required this.isRead, required this.locked,
  });
  final String id, from, fromName, subject, preview, time, body;
  final List<_Attachment> attachments;
  final bool isRead, locked;
}

// ── Window chrome bar ─────────────────────────────────────────────────────────
class _WindowBar extends StatelessWidget {
  const _WindowBar({required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      color: const Color(0xFF262636),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(children: [
        // Traffic lights
        _TrafficDot(color: const Color(0xFFFF5F56)),
        const SizedBox(width: 6),
        _TrafficDot(color: const Color(0xFFFFBD2E)),
        const SizedBox(width: 6),
        _TrafficDot(color: const Color(0xFF27C93F)),
        const SizedBox(width: 16),
        Expanded(
          child: Center(
            child: Text(title, style: GoogleFonts.sora(
              fontSize: 13, color: Colors.white.withOpacity(0.7), fontWeight: FontWeight.w500,
            )),
          ),
        ),
        GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: const Icon(Icons.close, color: AppColors.textMuted, size: 16),
        ),
      ]),
    );
  }
}

class _TrafficDot extends StatelessWidget {
  const _TrafficDot({required this.color});
  final Color color;
  @override
  Widget build(BuildContext context) => Container(
    width: 12, height: 12,
    decoration: BoxDecoration(shape: BoxShape.circle, color: color),
  );
}

// ── Inbox view ────────────────────────────────────────────────────────────────
class _InboxView extends StatelessWidget {
  const _InboxView({required this.emails, required this.onSelect});
  final List<_Email> emails;
  final void Function(_Email) onSelect;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Toolbar
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          color: const Color(0xFF1E1E2E),
          child: Row(children: [
            const Icon(Icons.inbox, color: AppColors.accentBlue, size: 18),
            const SizedBox(width: 8),
            Text('Inbox', style: GoogleFonts.sora(
              fontSize: 15, fontWeight: FontWeight.w700, color: Colors.white,
            )),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.phoneRed, borderRadius: BorderRadius.circular(10),
              ),
              child: Text('2', style: GoogleFonts.sora(fontSize: 11, color: Colors.white, fontWeight: FontWeight.w700)),
            ),
            const Spacer(),
            const Icon(Icons.search, color: AppColors.textMuted, size: 20),
          ]),
        ),

        Expanded(
          child: ListView.separated(
            itemCount: emails.length,
            separatorBuilder: (_, __) => Divider(
              color: Colors.white.withOpacity(0.04), height: 1, indent: 60,
            ),
            itemBuilder: (ctx, i) => _EmailRow(
              email: emails[i],
              onTap: emails[i].locked ? null : () => onSelect(emails[i]),
            ).animate(delay: Duration(milliseconds: i * 40)).fadeIn(duration: 250.ms),
          ),
        ),
      ],
    );
  }
}

class _EmailRow extends StatelessWidget {
  const _EmailRow({required this.email, required this.onTap});
  final _Email email;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        color: email.isRead ? Colors.transparent : AppColors.accentBlue.withOpacity(0.04),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Unread dot
          Container(
            width: 8, height: 8,
            margin: const EdgeInsets.only(top: 5, right: 10),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: email.locked
                  ? Colors.transparent
                  : email.isRead ? Colors.transparent : AppColors.accentBlue,
            ),
          ),
          // Avatar
          Container(
            width: 36, height: 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: email.locked ? AppColors.bgCard : _avatarColor(email.id),
            ),
            child: email.locked
                ? const Center(child: Icon(Icons.lock, color: AppColors.textMuted, size: 16))
                : Center(
                    child: Text(email.fromName[0], style: const TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w700, color: Colors.white,
                    )),
                  ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Expanded(
                  child: Text(
                    email.fromName,
                    style: GoogleFonts.sora(
                      fontSize: 13, fontWeight: email.isRead ? FontWeight.w400 : FontWeight.w700,
                      color: email.locked ? Colors.white.withOpacity(0.25) : Colors.white,
                    ),
                  ),
                ),
                Text(email.time, style: GoogleFonts.sora(
                  fontSize: 11, color: Colors.white.withOpacity(0.3),
                )),
              ]),
              const SizedBox(height: 2),
              Text(
                email.locked ? 'Requires further investigation' : email.subject,
                style: GoogleFonts.sora(
                  fontSize: 12, fontWeight: FontWeight.w500,
                  color: email.locked ? Colors.white.withOpacity(0.2) : Colors.white.withOpacity(0.7),
                ),
                maxLines: 1, overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Text(
                email.locked ? '' : email.preview,
                style: GoogleFonts.sora(fontSize: 12, color: Colors.white.withOpacity(0.35)),
                maxLines: 1, overflow: TextOverflow.ellipsis,
              ),
            ]),
          ),
        ]),
      ),
    );
  }

  Color _avatarColor(String id) {
    const c = {'e1': Color(0xFF5856D6), 'e2': Color(0xFFE03E3E), 'e3': Color(0xFF34C759), 'e4': Color(0xFFFF9500)};
    return c[id] ?? AppColors.accentBlue;
  }
}

// ── Reading view ──────────────────────────────────────────────────────────────
class _ReadingView extends StatelessWidget {
  const _ReadingView({required this.email, required this.onBack, required this.onOpenAttachment});
  final _Email email;
  final VoidCallback onBack;
  final void Function(_Attachment) onOpenAttachment;

  /// Emails whose node is a registered puzzle render the shared PuzzleWidget
  /// inline below the body (TRD §5).
  bool get _hasPuzzle => puzzleSpecs.containsKey(email.id);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          color: const Color(0xFF1E1E2E),
          child: Row(children: [
            GestureDetector(
              onTap: onBack,
              child: const Icon(Icons.arrow_back, color: AppColors.accentBlue, size: 20),
            ),
            const SizedBox(width: 8),
            Text('Inbox', style: GoogleFonts.sora(fontSize: 15, color: AppColors.accentBlue)),
          ]),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              // Subject
              Text(email.subject, style: GoogleFonts.sora(
                fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white, height: 1.3,
              )),
              const SizedBox(height: 12),
              // From
              Row(children: [
                Text('From:', style: GoogleFonts.sora(fontSize: 12, color: Colors.white.withOpacity(0.4))),
                const SizedBox(width: 6),
                Text(email.fromName, style: GoogleFonts.sora(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.white.withOpacity(0.8))),
                const SizedBox(width: 4),
                Text('<${email.from}>', style: GoogleFonts.sora(fontSize: 12, color: Colors.white.withOpacity(0.3))),
              ]),
              const SizedBox(height: 4),
              Text(email.time, style: GoogleFonts.sora(fontSize: 12, color: Colors.white.withOpacity(0.3))),
              const SizedBox(height: 16),
              Divider(color: Colors.white.withOpacity(0.06)),
              const SizedBox(height: 16),
              // Body
              Text(email.body, style: GoogleFonts.sora(
                fontSize: 14, color: Colors.white.withOpacity(0.8), height: 1.7,
              )),

              // Inline puzzle (redaction match, signature comparison)
              if (_hasPuzzle) ...[
                const SizedBox(height: 20),
                PuzzleWidget(puzzleNodeId: email.id),
              ],

              // Attachments
              if (email.attachments.isNotEmpty) ...[
                const SizedBox(height: 24),
                Divider(color: Colors.white.withOpacity(0.06)),
                const SizedBox(height: 12),
                Text('ATTACHMENTS', style: GoogleFonts.sora(
                  fontSize: 10, color: Colors.white.withOpacity(0.4), letterSpacing: 2,
                )),
                const SizedBox(height: 10),
                ...email.attachments.map((a) => GestureDetector(
                  onTap: () => onOpenAttachment(a),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    decoration: BoxDecoration(
                      color: a.isPuzzle
                          ? AppColors.accentGold.withOpacity(0.08)
                          : AppColors.bgCard,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: a.isPuzzle
                            ? AppColors.accentGold.withOpacity(0.4) : AppColors.border,
                      ),
                    ),
                    child: Row(children: [
                      Icon(
                        Icons.description_outlined,
                        color: a.isPuzzle ? AppColors.accentGold : AppColors.textSecondary,
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(a.name, style: GoogleFonts.sora(
                          fontSize: 13, color: Colors.white.withOpacity(0.8),
                        )),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: AppColors.bgElevated, borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(a.type, style: GoogleFonts.sora(
                          fontSize: 10, color: Colors.white.withOpacity(0.4), letterSpacing: 1,
                        )),
                      ),
                    ]),
                  ),
                )),
              ],
            ]),
          ),
        ),
      ],
    );
  }
}

// ── Document viewer ────────────────────────────────────────────────────────────
class _DocumentViewer extends StatefulWidget {
  const _DocumentViewer({required this.attachment, required this.onClose});
  final _Attachment attachment;
  final VoidCallback onClose;

  @override
  State<_DocumentViewer> createState() => _DocumentViewerState();
}

class _DocumentViewerState extends State<_DocumentViewer> {
  final Map<String, String> _solvedFields = {};
  final Map<String, TextEditingController> _controllers = {};

  // TODO(backend): load puzzle state + check solution
  static const _redactedFields = [
    _RedactedField(id: 'dob', label: 'DATE OF BIRTH', x: 0.18, y: 0.38),
    _RedactedField(id: 'birthCounty', label: 'COUNTY OF BIRTH', x: 0.6, y: 0.38),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          // Header bar
          Container(
            padding: const EdgeInsets.fromLTRB(12, 44, 12, 12),
            color: const Color(0xFF1A1A28),
            child: Row(children: [
              GestureDetector(
                onTap: widget.onClose,
                child: const Icon(Icons.arrow_back, color: AppColors.accentBlue, size: 22),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(widget.attachment.name, style: GoogleFonts.sora(
                  fontSize: 14, color: Colors.white.withOpacity(0.8),
                )),
              ),
            ]),
          ),

          Expanded(
            child: InteractiveViewer(
              child: Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F0E8), // paper color
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [const BoxShadow(color: Colors.black54, blurRadius: 20)],
                ),
                child: _DocumentContent(
                  attachment: widget.attachment,
                  solvedFields: _solvedFields,
                  redactedFields: _redactedFields,
                  onSolveField: (id, value) => setState(() => _solvedFields[id] = value),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RedactedField {
  const _RedactedField({required this.id, required this.label, required this.x, required this.y});
  final String id, label;
  final double x, y;
}

class _DocumentContent extends StatelessWidget {
  const _DocumentContent({
    required this.attachment, required this.solvedFields,
    required this.redactedFields, required this.onSolveField,
  });
  final _Attachment attachment;
  final Map<String, String> solvedFields;
  final List<_RedactedField> redactedFields;
  final void Function(String, String) onSolveField;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Center(
        child: Text('MILLHAVEN COUNTY MEDICAL SERVICES', style: GoogleFonts.sora(
          fontSize: 12, fontWeight: FontWeight.w700, color: Colors.black,
          letterSpacing: 1,
        )),
      ),
      const SizedBox(height: 4),
      Center(
        child: Text('PATIENT INTAKE FORM — CONFIDENTIAL', style: GoogleFonts.sora(
          fontSize: 10, color: Colors.black54, letterSpacing: 0.5,
        )),
      ),
      const SizedBox(height: 12),
      const Divider(color: Colors.black26),
      const SizedBox(height: 12),

      // Form fields
      _DocField(label: 'PATIENT NAME:', value: 'Raymond HOLT'),
      const SizedBox(height: 10),
      Row(children: [
        Expanded(
          child: _RedactedOrSolved(
            fieldId: 'dob',
            label: 'DATE OF BIRTH:',
            solved: solvedFields['dob'],
            onTap: () => _showInputDialog(context, 'dob', 'Enter date of birth (DD/MM/YYYY)'),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _RedactedOrSolved(
            fieldId: 'birthCounty',
            label: 'COUNTY OF BIRTH:',
            solved: solvedFields['birthCounty'],
            onTap: () => _showInputDialog(context, 'birthCounty', 'Enter county of birth'),
          ),
        ),
      ]),
      const SizedBox(height: 10),
      _DocField(label: 'ADDRESS:', value: '14 Mill Lane, Millhaven'),
      const SizedBox(height: 16),
      const Divider(color: Colors.black26),
      const SizedBox(height: 10),
      Text(
        'MEDICAL HISTORY SUMMARY',
        style: GoogleFonts.sora(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.black),
      ),
      const SizedBox(height: 8),
      Container(
        height: 80,
        color: Colors.black.withOpacity(0.08),
        child: const Center(child: Text('[REDACTED UNDER §14(c)]', style: TextStyle(fontSize: 11, color: Colors.black38))),
      ),
    ]);
  }

  void _showInputDialog(BuildContext context, String fieldId, String hint) {
    final ctrl = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.bgCard,
        title: Text(hint, style: GoogleFonts.sora(fontSize: 14, color: Colors.white)),
        content: TextField(
          controller: ctrl,
          style: GoogleFonts.sora(color: Colors.white),
          decoration: InputDecoration(
            hintText: 'Enter value...',
            hintStyle: GoogleFonts.sora(color: AppColors.textMuted),
            enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: AppColors.border)),
            focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: AppColors.accentBlue)),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(), child: Text('Cancel', style: GoogleFonts.sora(color: AppColors.textMuted))),
          TextButton(
            onPressed: () {
              final spec = puzzleSpecs['ch2_puzzle_redaction'] as CipherDecodeSpec?;
              if (spec != null && spec.matches(ctrl.text)) {
                onSolveField(fieldId, ctrl.text);
              } else {
                onSolveField(fieldId, ctrl.text); // update field display
              }
              Navigator.of(context).pop();
            },
            child: Text('Confirm', style: GoogleFonts.sora(color: AppColors.accentBlue)),
          ),
        ],
      ),
    );
  }
}

class _DocField extends StatelessWidget {
  const _DocField({required this.label, required this.value});
  final String label, value;

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Text(label, style: GoogleFonts.sora(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.black54)),
      const SizedBox(width: 6),
      Text(value, style: GoogleFonts.sora(fontSize: 12, color: Colors.black87)),
    ]);
  }
}

class _RedactedOrSolved extends StatelessWidget {
  const _RedactedOrSolved({required this.fieldId, required this.label, required this.solved, required this.onTap});
  final String fieldId, label;
  final String? solved;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: GoogleFonts.sora(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.black54)),
      const SizedBox(height: 4),
      GestureDetector(
        onTap: solved == null ? onTap : null,
        child: Container(
          height: 28,
          padding: const EdgeInsets.symmetric(horizontal: 6),
          decoration: BoxDecoration(
            color: solved != null ? AppColors.accentGreen.withOpacity(0.15) : Colors.black.withOpacity(0.2),
            borderRadius: BorderRadius.circular(3),
            border: solved != null ? Border.all(color: AppColors.accentGreen.withOpacity(0.5)) : null,
          ),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              solved ?? '[REDACTED — tap to enter]',
              style: GoogleFonts.sora(
                fontSize: 11,
                color: solved != null ? AppColors.accentGreen : Colors.black38,
                fontWeight: solved != null ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ),
        ),
      ),
    ]);
  }
}
