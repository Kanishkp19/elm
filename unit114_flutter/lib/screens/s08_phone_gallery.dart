import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/state/game_controller.dart';
import '../theme/app_colors.dart';
import '../widgets/shared_widgets.dart';

// ── Phone Gallery ─────────────────────────────────────────────────────────────
// Thumbnail grid. Photos are the unlocked `gallery` nodes; opening one marks it
// viewed (firing any pin_to_board effect — e.g. the tote photo → passcode clue).
class PhoneGalleryScreen extends ConsumerStatefulWidget {
  const PhoneGalleryScreen({super.key});
  @override
  ConsumerState<PhoneGalleryScreen> createState() => _PhoneGalleryScreenState();
}

class _PhoneGalleryScreenState extends ConsumerState<PhoneGalleryScreen> {
  _Photo? _selectedPhoto;

  void _open(_Photo p) {
    ref.read(gameControllerProvider.notifier).viewNode(p.id);
    setState(() => _selectedPhoto = p);
  }

  @override
  Widget build(BuildContext context) {
    final nodes = ref.watch(unlockedNodesProvider(device: 'phone', app: 'gallery'));
    // Single "Evidence" group for the slice; the story JSON carries no date
    // grouping, so we don't invent one. // ponytail: one group until JSON has dates
    final _photos = [
      _PhotoGroup(
        date: 'Evidence',
        photos: [
          for (final n in nodes)
            _Photo(
              id: n.nodeId,
              label: n.content ?? 'Photo',
              meta: _PhotoMeta(
                date: '', location: '',
                caption: n.onViewEffects.pinToBoard?.label,
              ),
              locked: false,
              isEvidenceKey: n.onViewEffects.pinToBoard != null,
            ),
        ],
      ),
    ];
    if (_selectedPhoto != null) {
      return _PhotoViewer(
        photo: _selectedPhoto!,
        onClose: () => setState(() => _selectedPhoto = null),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.phoneBg,
      body: Column(
        children: [
          const FakeStatusBar(),
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 4, 16, 8),
            child: Row(children: [
              CupertinoBackButton(onTap: () => Navigator.of(context).pop()),
              const Spacer(),
              Text('Library', style: GoogleFonts.sora(
                fontSize: 17, fontWeight: FontWeight.w600, color: Colors.white,
              )),
              const Spacer(),
              const Icon(Icons.more_horiz, color: AppColors.phoneAccent, size: 24),
              const SizedBox(width: 16),
            ]),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: _photos.length,
              itemBuilder: (ctx, gi) {
                final group = _photos[gi];
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                      child: Text(group.date, style: GoogleFonts.sora(
                        fontSize: 17, fontWeight: FontWeight.w700,
                        color: Colors.white,
                      )),
                    ),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: const EdgeInsets.symmetric(horizontal: 2),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        mainAxisSpacing: 2,
                        crossAxisSpacing: 2,
                      ),
                      itemCount: group.photos.length,
                      itemBuilder: (ctx2, pi) => _ThumbnailCell(
                        photo: group.photos[pi],
                        onTap: group.photos[pi].locked ? null : () => _open(group.photos[pi]),
                      ).animate(delay: Duration(milliseconds: pi * 40)).fadeIn(duration: 250.ms),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _PhotoGroup {
  const _PhotoGroup({required this.date, required this.photos});
  final String date;
  final List<_Photo> photos;
}

class _Photo {
  const _Photo({required this.id, required this.label, required this.meta, required this.locked, required this.isEvidenceKey});
  final String id, label;
  final _PhotoMeta? meta;
  final bool locked, isEvidenceKey;
}

class _PhotoMeta {
  const _PhotoMeta({required this.date, required this.location, required this.caption});
  final String date, location;
  final String? caption;
}

class _ThumbnailCell extends StatelessWidget {
  const _ThumbnailCell({required this.photo, required this.onTap});
  final _Photo photo;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: AppColors.bgCard,
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Photo placeholder
            if (photo.locked)
              Container(
                color: AppColors.bgSurface,
                child: Center(
                  child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                    const Icon(Icons.lock, color: AppColors.textMuted, size: 20),
                    const SizedBox(height: 4),
                    // Blurred silhouette suggestion
                    Container(
                      width: 40, height: 30,
                      decoration: BoxDecoration(
                        color: AppColors.textMuted.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ]),
                ),
              )
            else
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      const Color(0xFF1A1A2A),
                      const Color(0xFF0D0D18),
                    ],
                  ),
                ),
                child: Center(
                  child: Icon(Icons.image_outlined,
                      color: Colors.white.withOpacity(0.12), size: 28),
                ),
              ),

            // Evidence key indicator
            if (photo.isEvidenceKey)
              Positioned(
                bottom: 6, right: 6,
                child: Container(
                  padding: const EdgeInsets.all(3),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle, color: AppColors.accentGold,
                  ),
                  child: const Icon(Icons.key, color: Colors.black, size: 12),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ── Full-screen photo viewer ───────────────────────────────────────────────────
class _PhotoViewer extends StatefulWidget {
  const _PhotoViewer({required this.photo, required this.onClose});
  final _Photo photo;
  final VoidCallback onClose;

  @override
  State<_PhotoViewer> createState() => _PhotoViewerState();
}

class _PhotoViewerState extends State<_PhotoViewer> {
  bool _showMeta = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Full-bleed photo area (placeholder — real photos from assets)
          GestureDetector(
            onTap: () => setState(() => _showMeta = !_showMeta),
            child: InteractiveViewer(
              child: Container(
                color: AppColors.bgSurface,
                child: Center(
                  child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Icon(Icons.photo, color: Colors.white.withOpacity(0.1), size: 80),
                    const SizedBox(height: 12),
                    Text(
                      widget.photo.label,
                      style: GoogleFonts.sora(color: Colors.white.withOpacity(0.2), fontSize: 14),
                    ),
                    // TODO: load actual image asset here
                  ]),
                ),
              ),
            ),
          ),

          // Top chrome (close + share)
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(children: [
                GestureDetector(
                  onTap: widget.onClose,
                  child: Container(
                    width: 36, height: 36,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black.withOpacity(0.5),
                    ),
                    child: const Icon(Icons.close, color: Colors.white, size: 20),
                  ),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () => setState(() => _showMeta = !_showMeta),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(children: [
                      Icon(Icons.info_outline, color: Colors.white, size: 16),
                      const SizedBox(width: 5),
                      Text('Info', style: GoogleFonts.sora(color: Colors.white, fontSize: 13)),
                    ]),
                  ),
                ),
              ]),
            ),
          ),

          // Metadata overlay (hidden by default — reveal is part of puzzle)
          if (_showMeta && widget.photo.meta != null)
            Positioned(
              bottom: 0, left: 0, right: 0,
              child: Container(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [Colors.black.withOpacity(0.9), Colors.transparent],
                  ),
                ),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Photo Info', style: GoogleFonts.sora(
                    fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white,
                  )),
                  const SizedBox(height: 12),
                  _MetaRow(icon: Icons.calendar_today, label: widget.photo.meta!.date),
                  const SizedBox(height: 8),
                  _MetaRow(icon: Icons.location_on, label: widget.photo.meta!.location),
                  if (widget.photo.meta!.caption != null) ...[
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.accentGold.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: AppColors.accentGold.withOpacity(0.4)),
                      ),
                      child: Row(children: [
                        const Icon(Icons.key, color: AppColors.accentGold, size: 16),
                        const SizedBox(width: 8),
                        Text(widget.photo.meta!.caption!, style: GoogleFonts.sora(
                          fontSize: 14, color: AppColors.accentGold, fontWeight: FontWeight.w600,
                        )),
                      ]),
                    ),
                  ],
                ]),
              ),
            ).animate().slideY(begin: 0.2, duration: 250.ms).fadeIn(duration: 250.ms),
        ],
      ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  const _MetaRow({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Icon(icon, color: Colors.white.withOpacity(0.5), size: 14),
      const SizedBox(width: 8),
      Text(label, style: GoogleFonts.sora(fontSize: 13, color: Colors.white.withOpacity(0.7))),
    ]);
  }
}
