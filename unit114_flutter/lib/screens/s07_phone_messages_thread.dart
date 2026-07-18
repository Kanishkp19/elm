import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/state/game_controller.dart';
import '../theme/app_colors.dart';
import '../widgets/shared_widgets.dart';

// ── Phone Messages Thread View ────────────────────────────────────────────────
// Chat bubbles come from unlocked message nodes for this thread_id. Opening
// the thread marks nodes viewed (autosave + on-view effects fire, which may
// unlock follow-up messages that then animate in via the typing indicator).
class PhoneMessagesThreadScreen extends ConsumerStatefulWidget {
  const PhoneMessagesThreadScreen({super.key, required this.threadId});
  final String threadId;

  @override
  ConsumerState<PhoneMessagesThreadScreen> createState() =>
      _PhoneMessagesThreadScreenState();
}

class _PhoneMessagesThreadScreenState
    extends ConsumerState<PhoneMessagesThreadScreen> {
  bool _showTyping = false;
  final _scrollCtrl = ScrollController();
  // Nodes whose view effects we've already fired this visit (avoid re-firing
  // on every rebuild while the provider updates underneath us).
  final Set<String> _viewedThisVisit = {};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _markVisibleViewed());
  }

  /// Views every unlocked-but-unviewed node in this thread. Any node whose
  /// effects unlock a follow-up message triggers the typing indicator first,
  /// so new content "arrives" instead of popping in.
  Future<void> _markVisibleViewed() async {
    final ctrl = ref.read(gameControllerProvider.notifier);
    final nodes = ref.read(unlockedNodesProvider(
        device: 'phone', app: 'messages', threadId: widget.threadId));
    var unlockedFollowUp = false;
    for (final n in nodes) {
      if (_viewedThisVisit.add(n.nodeId)) {
        final newly = await ctrl.viewNode(n.nodeId);
        unlockedFollowUp |= newly.isNotEmpty;
      }
    }
    if (unlockedFollowUp && mounted) {
      setState(() => _showTyping = true);
      await Future.delayed(const Duration(seconds: 2));
      if (mounted) {
        setState(() => _showTyping = false);
        _scrollToBottom();
        await _markVisibleViewed(); // view the newly-arrived nodes too
      }
    }
  }

  @override
  void dispose() { _scrollCtrl.dispose(); super.dispose(); }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollCtrl.hasClients) {
        _scrollCtrl.animateTo(
          _scrollCtrl.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  /// Manual pinning re-views the node (idempotent) — its pin_to_board effect
  /// is what actually lands on the board, persisted by GameController.
  void _pinPhrase(String nodeId) {
    HapticFeedback.lightImpact();
    ref.read(gameControllerProvider.notifier).viewNode(nodeId);
  }

  /// Node ids already pinned to the evidence board (persisted).
  Set<String> _pinnedNodeIds() {
    if (ref.watch(gameControllerProvider).value == null) return const {};
    return ref
        .read(gameControllerProvider.notifier)
        .saveRow
        .boardPins
        .map((p) => p.nodeId)
        .toSet();
  }

  @override
  Widget build(BuildContext context) {
    final threadName = _threadDisplayName(widget.threadId);
    final nodes = ref.watch(unlockedNodesProvider(
        device: 'phone', app: 'messages', threadId: widget.threadId));
    final pinned = _pinnedNodeIds();
    final _messages = [
      for (final n in nodes)
        _Message(
          text: n.content ?? '',
          isMe: n.sender == 'me',
          time: '',
          evidencePhrase: n.onViewEffects.pinToBoard?.label,
          nodeId: n.nodeId,
        ),
    ];
    final _pinnedPhrases = {
      for (final m in _messages)
        if (m.evidencePhrase != null && pinned.contains(m.nodeId))
          m.evidencePhrase!,
    };

    return Scaffold(
      backgroundColor: AppColors.phoneBg,
      body: Column(
        children: [
          const FakeStatusBar(),

          // ── Thread header ────────────────────────────────────────────────
          Container(
            padding: const EdgeInsets.fromLTRB(8, 4, 16, 8),
            child: Row(children: [
              CupertinoBackButton(onTap: () => Navigator.of(context).pop()),
              const SizedBox(width: 4),
              CircleAvatar(
                radius: 18,
                backgroundColor: _avatarColor(widget.threadId),
                child: Text(threadName[0], style: const TextStyle(
                  fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white,
                )),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(threadName, style: GoogleFonts.sora(
                    fontSize: 15, fontWeight: FontWeight.w600, color: Colors.white,
                  )),
                  Text('Case contact', style: GoogleFonts.sora(
                    fontSize: 11, color: Colors.white.withOpacity(0.4),
                  )),
                ]),
              ),
              const Icon(Icons.call_outlined, color: AppColors.phoneAccent, size: 22),
              const SizedBox(width: 16),
              const Icon(Icons.videocam_outlined, color: AppColors.phoneAccent, size: 22),
            ]),
          ),

          Divider(color: Colors.white.withOpacity(0.06), height: 1),

          // ── Evidence board hint ──────────────────────────────────────────
          if (_pinnedPhrases.isNotEmpty)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              color: AppColors.accentGold.withOpacity(0.08),
              child: Row(children: [
                const Icon(Icons.push_pin, color: AppColors.accentGold, size: 14),
                const SizedBox(width: 6),
                Text(
                  '${_pinnedPhrases.length} phrase${_pinnedPhrases.length > 1 ? 's' : ''} pinned to Evidence Board',
                  style: GoogleFonts.sora(fontSize: 12, color: AppColors.accentGold),
                ),
              ]),
            ),

          // ── Message list ─────────────────────────────────────────────────
          Expanded(
            child: ListView.builder(
              controller: _scrollCtrl,
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
              itemCount: _messages.length + (_showTyping ? 1 : 0),
              itemBuilder: (ctx, i) {
                if (i == _messages.length) {
                  return const TypingIndicator().animate().fadeIn(duration: 300.ms).slideY(begin: 0.3);
                }
                final msg = _messages[i];
                return _ChatBubble(
                  message: msg,
                  isPinned: msg.evidencePhrase != null && _pinnedPhrases.contains(msg.evidencePhrase),
                  onPinPhrase: msg.evidencePhrase != null ? () => _pinPhrase(msg.nodeId) : null,
                ).animate(delay: Duration(milliseconds: i * 30)).fadeIn(duration: 200.ms);
              },
            ),
          ),

          // ── Input bar (non-functional in this thread, read-only) ─────────
          _MessageInputBar(),
        ],
      ),
    );
  }

  String _threadDisplayName(String id) {
    const names = {
      'unknown_jess': 'Unknown Number',
      'mystery': 'Unknown Number',
      'ray_holt': 'Ray Holt',
      'deputy': 'Cole M.',
      'editor': 'P. Winters',
    };
    return names[id] ?? 'Unknown';
  }

  Color _avatarColor(String id) {
    const colors = {
      'unknown_jess': Color(0xFF5856D6),
      'mystery': Color(0xFF5856D6),
      'ray_holt': Color(0xFF34C759),
      'deputy': Color(0xFF007AFF),
      'editor': Color(0xFFFF9500),
    };
    return colors[id] ?? AppColors.accentBlue;
  }

}

class _Message {
  const _Message({
    required this.text,
    required this.isMe,
    required this.time,
    required this.evidencePhrase,
    required this.nodeId,
  });
  final String text, time, nodeId;
  final bool isMe;
  final String? evidencePhrase;
}

class _ChatBubble extends StatelessWidget {
  const _ChatBubble({
    required this.message,
    required this.isPinned,
    required this.onPinPhrase,
  });
  final _Message message;
  final bool isPinned;
  final VoidCallback? onPinPhrase;

  @override
  Widget build(BuildContext context) {
    final hasEvidence = message.evidencePhrase != null;

    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Align(
        alignment: message.isMe ? Alignment.centerRight : Alignment.centerLeft,
        child: Column(
          crossAxisAlignment: message.isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            ConstrainedBox(
              constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.72),
              child: GestureDetector(
                onLongPress: hasEvidence && !isPinned ? onPinPhrase : null,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: message.isMe ? AppColors.phoneBubbleMe : AppColors.phoneBubbleThem,
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(18),
                      topRight: const Radius.circular(18),
                      bottomLeft: Radius.circular(message.isMe ? 18 : 4),
                      bottomRight: Radius.circular(message.isMe ? 4 : 18),
                    ),
                    border: isPinned ? Border.all(color: AppColors.accentGold, width: 1.5) : null,
                    boxShadow: [
                      BoxShadow(
                        color: message.isMe
                            ? AppColors.phoneBubbleMe.withOpacity(0.25)
                            : Colors.black.withOpacity(0.2),
                        blurRadius: 8, offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: _buildText(context),
                ),
              ),
            ),

            const SizedBox(height: 2),

            // Timestamp + pin indicator
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (isPinned) ...[
                    const Icon(Icons.push_pin, size: 11, color: AppColors.accentGold),
                    const SizedBox(width: 3),
                  ],
                  Text(message.time, style: GoogleFonts.sora(
                    fontSize: 11, color: Colors.white.withOpacity(0.3),
                  )),
                  if (!isPinned && hasEvidence) ...[
                    const SizedBox(width: 6),
                    Text('Hold to pin', style: GoogleFonts.sora(
                      fontSize: 10, color: AppColors.accentGold.withOpacity(0.5),
                    )),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 6),
          ],
        ),
      ),
    );
  }

  Widget _buildText(BuildContext context) {
    // The pin label is board copy, not always a literal substring of the
    // message — only do inline highlighting when it actually appears.
    if (message.evidencePhrase == null ||
        !message.text.contains(message.evidencePhrase!)) {
      return Text(message.text, style: GoogleFonts.sora(
        fontSize: 15, color: Colors.white, height: 1.4,
      ));
    }

    // Highlight the evidence phrase with underline treatment
    final parts = message.text.split(message.evidencePhrase!);
    return RichText(
      text: TextSpan(
        style: GoogleFonts.sora(fontSize: 15, color: Colors.white, height: 1.4),
        children: [
          if (parts.isNotEmpty) TextSpan(text: parts[0]),
          WidgetSpan(
            child: Container(
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(
                  color: AppColors.accentGold.withOpacity(0.7), width: 1.5,
                )),
              ),
              child: Text(
                message.evidencePhrase!,
                style: GoogleFonts.sora(
                  fontSize: 15, color: AppColors.accentGold, height: 1.4,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          if (parts.length > 1) TextSpan(text: parts[1]),
        ],
      ),
    );
  }
}

class _MessageInputBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 20),
      decoration: BoxDecoration(
        color: AppColors.phoneBg,
        border: Border(top: BorderSide(color: Colors.white.withOpacity(0.06))),
      ),
      child: Row(children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.07),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white.withOpacity(0.08)),
            ),
            child: Text(
              'iMessage',
              style: GoogleFonts.sora(fontSize: 15, color: Colors.white.withOpacity(0.25)),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Container(
          width: 32, height: 32,
          decoration: const BoxDecoration(
            shape: BoxShape.circle, color: AppColors.phoneAccent,
          ),
          child: const Icon(Icons.arrow_upward, color: Colors.white, size: 18),
        ),
      ]),
    );
  }
}
