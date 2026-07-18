import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/state/game_controller.dart';
import '../theme/app_colors.dart';
import '../widgets/shared_widgets.dart';

// ── Phone Messages Thread List ────────────────────────────────────────────────
// Threads are derived from unlocked message nodes grouped by thread_id.
// Threads with no unlocked nodes yet render as locked teaser rows.
class PhoneMessagesListScreen extends ConsumerWidget {
  const PhoneMessagesListScreen({super.key});

  /// Display metadata per thread_id (presentation-only; the story JSON keys
  /// messages by thread_id and sender, not display names).
  static const _threadMeta = <String, ({String name, String? resolvedName})>{
    'unknown_jess': (name: 'Unknown Number', resolvedName: null),
    'ray_holt': (name: 'Unknown', resolvedName: 'Ray Holt'),
    'deputy': (name: 'Cole M.', resolvedName: null),
    'editor': (name: 'P. Winters (Editor)', resolvedName: null),
  };

  List<_Thread> _buildThreads(WidgetRef ref) {
    final nodes = ref.watch(unlockedNodesProvider(device: 'phone', app: 'messages'));
    final byThread = <String, List<dynamic>>{};
    for (final n in nodes) {
      byThread.putIfAbsent(n.threadId ?? 'unknown', () => []).add(n);
    }
    final threads = <_Thread>[];
    for (final id in _threadMeta.keys) {
      final meta = _threadMeta[id]!;
      final msgs = byThread[id];
      if (msgs == null) {
        threads.add(_Thread(
          id: id, name: '??', resolvedName: null,
          preview: 'Requires further investigation',
          time: '', unread: 0, locked: true,
        ));
        continue;
      }
      final unread = msgs
          .where((n) => !ref.watch(nodeViewedProvider(n.nodeId as String)))
          .length;
      threads.add(_Thread(
        id: id,
        name: meta.name,
        resolvedName: meta.resolvedName,
        preview: (msgs.last.content as String?) ?? '',
        time: '3d ago',
        unread: unread,
        locked: false,
      ));
    }
    // Unlocked rows first, keeping authored order within each group.
    threads.sort((a, b) => (a.locked ? 1 : 0) - (b.locked ? 1 : 0));
    return threads;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final _threads = _buildThreads(ref);
    return Scaffold(
      backgroundColor: AppColors.phoneBg,
      body: Column(
        children: [
          const FakeStatusBar(),

          // Nav bar
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
            child: Row(
              children: [
                CupertinoBackButton(onTap: () => context.pop()),
                const Spacer(),
                Text('Messages', style: GoogleFonts.sora(
                  fontSize: 17, fontWeight: FontWeight.w600, color: Colors.white,
                )),
                const Spacer(),
                const Icon(Icons.edit_outlined, color: AppColors.phoneAccent, size: 22),
                const SizedBox(width: 16),
              ],
            ),
          ),

          // Search bar
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.07),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(children: [
                Icon(Icons.search, color: Colors.white.withOpacity(0.35), size: 18),
                const SizedBox(width: 8),
                Text('Search', style: GoogleFonts.sora(
                  fontSize: 15, color: Colors.white.withOpacity(0.35),
                )),
              ]),
            ),
          ),

          // Thread list
          Expanded(
            child: ListView.separated(
              itemCount: _threads.length,
              separatorBuilder: (_, __) => Divider(
                color: Colors.white.withOpacity(0.06),
                indent: 76,
                height: 1,
              ),
              itemBuilder: (ctx, i) => _ThreadRow(
                thread: _threads[i],
                onTap: _threads[i].locked ? null : () => ctx.push('/phone/messages/${_threads[i].id}'),
              ).animate(delay: Duration(milliseconds: i * 50))
                  .fadeIn(duration: 300.ms),
            ),
          ),
        ],
      ),
    );
  }
}

class _Thread {
  const _Thread({
    required this.id,
    required this.name,
    required this.resolvedName,
    required this.preview,
    required this.time,
    required this.unread,
    required this.locked,
  });
  final String id, name, preview, time;
  final String? resolvedName;
  final int unread;
  final bool locked;
}

class _ThreadRow extends StatelessWidget {
  const _ThreadRow({required this.thread, required this.onTap});
  final _Thread thread;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final displayName = thread.resolvedName ?? thread.name;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: Colors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            // Avatar
            Container(
              width: 50, height: 50,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: thread.locked
                    ? AppColors.bgCard
                    : _avatarColor(thread.id),
              ),
              child: thread.locked
                  ? const Icon(Icons.lock, color: AppColors.textMuted, size: 20)
                  : Center(
                      child: Text(
                        displayName[0].toUpperCase(),
                        style: GoogleFonts.sora(
                          fontSize: 20, fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    // Resolved name indicator
                    if (thread.resolvedName != null) ...[
                      Container(
                        width: 6, height: 6,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle, color: AppColors.accentGold,
                        ),
                      ),
                      const SizedBox(width: 5),
                    ],
                    Expanded(
                      child: Text(
                        thread.locked ? '??' : displayName,
                        style: GoogleFonts.sora(
                          fontSize: 15,
                          fontWeight: thread.unread > 0 ? FontWeight.w700 : FontWeight.w500,
                          color: thread.locked
                              ? Colors.white.withOpacity(0.25)
                              : Colors.white,
                        ),
                      ),
                    ),
                    Text(thread.time, style: GoogleFonts.sora(
                      fontSize: 12,
                      color: thread.unread > 0 ? AppColors.phoneAccent : Colors.white.withOpacity(0.3),
                    )),
                  ]),
                  const SizedBox(height: 2),
                  Row(children: [
                    Expanded(
                      child: Text(
                        thread.locked ? 'Requires further investigation' : thread.preview,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.sora(
                          fontSize: 13,
                          color: thread.locked
                              ? Colors.white.withOpacity(0.2)
                              : thread.unread > 0
                                  ? Colors.white.withOpacity(0.75)
                                  : Colors.white.withOpacity(0.4),
                        ),
                      ),
                    ),
                    if (thread.unread > 0) ...[
                      const SizedBox(width: 8),
                      Container(
                        width: 20, height: 20,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.phoneAccent,
                        ),
                        child: Center(
                          child: Text('${thread.unread}', style: const TextStyle(
                            fontSize: 11, fontWeight: FontWeight.w700, color: Colors.white,
                          )),
                        ),
                      ),
                    ],
                  ]),
                ],
              ),
            ),

            const SizedBox(width: 8),
            Icon(Icons.chevron_right,
                color: Colors.white.withOpacity(thread.locked ? 0.1 : 0.25), size: 18),
          ],
        ),
      ),
    );
  }

  Color _avatarColor(String id) {
    const colors = {
      'mystery': Color(0xFF5856D6),
      'ray_holt': Color(0xFF34C759),
      'deputy': Color(0xFF007AFF),
      'editor': Color(0xFFFF9500),
    };
    return colors[id] ?? AppColors.accentBlue;
  }
}
