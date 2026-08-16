import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';

// ── Settings ───────────────────────────────────────────────────────────────────
// Slide-up sheet from Main Menu or accessible mid-game from Device Hub.
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/state/game_controller.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});
  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  // TODO(backend): load from persistent preferences
  double _textSize = 1.0; // Multiplier: 0.8 – 1.4
  double _musicVolume = 0.6;
  double _sfxVolume = 0.8;
  bool _showHints = true;
  bool _vibration = true;
  bool _notificationSound = true;
  bool _showEraseConfirm = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgSecondary,
      body: Stack(
        children: [
          Column(
            children: [
              // ── Header ─────────────────────────────────────────────────
              Container(
                padding: const EdgeInsets.fromLTRB(20, 56, 20, 16),
                decoration: BoxDecoration(
                  color: AppColors.bgSecondary,
                  border: Border(bottom: BorderSide(color: AppColors.border)),
                ),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.of(context).pop(),
                      child: Container(
                        width: 36, height: 36,
                        decoration: BoxDecoration(
                          color: AppColors.bgCard,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: const Icon(Icons.close, color: AppColors.textSecondary, size: 18),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('Settings', style: GoogleFonts.sora(
                        fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.textPrimary,
                      )),
                      Text('Unit 114 — v1.0.0', style: GoogleFonts.sora(
                        fontSize: 12, color: AppColors.textMuted,
                      )),
                    ]),
                  ],
                ),
              ),

              // ── Settings list ─────────────────────────────────────────
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    // ── ACCESSIBILITY ─────────────────────────────────
                    _SectionHeader(label: 'ACCESSIBILITY'),
                    const SizedBox(height: 8),

                    _SettingsCard(children: [
                      _SliderRow(
                        label: 'Text Size',
                        icon: Icons.text_fields,
                        value: _textSize,
                        min: 0.8, max: 1.4,
                        displayValue: _textSizeLabel(_textSize),
                        onChanged: (v) => setState(() => _textSize = v),
                      ),
                      const _Divider(),
                      _ToggleRow(
                        label: 'Hints Visible',
                        sublabel: 'Show hint affordance on puzzle screens',
                        icon: Icons.lightbulb_outline,
                        value: _showHints,
                        onChanged: (v) => setState(() => _showHints = v),
                      ),
                      const _Divider(),
                      _ToggleRow(
                        label: 'Haptic Feedback',
                        sublabel: 'Vibration on interactions',
                        icon: Icons.vibration,
                        value: _vibration,
                        onChanged: (v) => setState(() => _vibration = v),
                      ),
                    ]).animate(delay: 50.ms).fadeIn(duration: 300.ms).slideY(begin: 0.05),

                    const SizedBox(height: 20),

                    // ── AUDIO ─────────────────────────────────────────
                    _SectionHeader(label: 'AUDIO'),
                    const SizedBox(height: 8),

                    _SettingsCard(children: [
                      _SliderRow(
                        label: 'Music / Ambient',
                        icon: Icons.music_note,
                        value: _musicVolume,
                        min: 0, max: 1,
                        displayValue: '${(_musicVolume * 100).toInt()}%',
                        onChanged: (v) => setState(() => _musicVolume = v),
                      ),
                      const _Divider(),
                      _SliderRow(
                        label: 'Sound Effects',
                        icon: Icons.volume_up,
                        value: _sfxVolume,
                        min: 0, max: 1,
                        displayValue: '${(_sfxVolume * 100).toInt()}%',
                        onChanged: (v) => setState(() => _sfxVolume = v),
                      ),
                      const _Divider(),
                      _ToggleRow(
                        label: 'Notification Sound',
                        sublabel: 'Alert when new messages arrive',
                        icon: Icons.notifications_outlined,
                        value: _notificationSound,
                        onChanged: (v) => setState(() => _notificationSound = v),
                      ),
                    ]).animate(delay: 100.ms).fadeIn(duration: 300.ms).slideY(begin: 0.05),

                    const SizedBox(height: 20),

                    // ── GAME MANAGEMENT ───────────────────────────────
                    _SectionHeader(label: 'GAME MANAGEMENT'),
                    const SizedBox(height: 8),

                    _SettingsCard(children: [
                      _ActionRow(
                        label: 'Chapter Select',
                        sublabel: 'Replay any unlocked chapter',
                        icon: Icons.menu_book,
                        onTap: () {
                          // TODO(backend): open chapter select screen
                        },
                      ),
                    ]).animate(delay: 150.ms).fadeIn(duration: 300.ms).slideY(begin: 0.05),

                    const SizedBox(height: 8),

                    _SettingsCard(children: [
                      _ActionRow(
                        label: 'Erase Save Data',
                        sublabel: 'Delete all progress and start over',
                        icon: Icons.delete_forever_outlined,
                        color: AppColors.accentRed,
                        onTap: () => setState(() => _showEraseConfirm = true),
                      ),
                    ]).animate(delay: 175.ms).fadeIn(duration: 300.ms).slideY(begin: 0.05),

                    const SizedBox(height: 32),

                    // Legal / credits
                    Center(
                      child: Column(children: [
                        Text('Unit 114 — © 2025', style: GoogleFonts.sora(
                          fontSize: 11, color: AppColors.textMuted,
                        )),
                        const SizedBox(height: 4),
                        Text('Five devices. One case.', style: GoogleFonts.sora(
                          fontSize: 11, color: AppColors.textMuted, fontStyle: FontStyle.italic,
                        )),
                      ]),
                    ).animate(delay: 200.ms).fadeIn(duration: 300.ms),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ],
          ),

          // ── Erase confirm ─────────────────────────────────────────────
          if (_showEraseConfirm)
            _EraseConfirmOverlay(
              onCancel: () => setState(() => _showEraseConfirm = false),
              onConfirm: () async {
                await ref.read(gameControllerProvider.notifier).newGame();
                setState(() => _showEraseConfirm = false);
                if (mounted) context.go('/');
              },
            ),
        ],
      ),
    );
  }

  String _textSizeLabel(double v) {
    if (v <= 0.85) return 'Small';
    if (v <= 0.95) return 'Medium-Small';
    if (v <= 1.05) return 'Default';
    if (v <= 1.15) return 'Medium-Large';
    if (v <= 1.25) return 'Large';
    return 'Largest';
  }
}

// ── Section header ────────────────────────────────────────────────────────────
class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Container(width: 3, height: 12, decoration: BoxDecoration(
        color: AppColors.accentBlue, borderRadius: BorderRadius.circular(2),
      )),
      const SizedBox(width: 8),
      Text(label, style: GoogleFonts.sora(
        fontSize: 10, color: AppColors.textMuted, letterSpacing: 2, fontWeight: FontWeight.w600,
      )),
    ]);
  }
}

// ── Settings card container ───────────────────────────────────────────────────
class _SettingsCard extends StatelessWidget {
  const _SettingsCard({required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(children: children),
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();
  @override
  Widget build(BuildContext context) => Divider(
    color: AppColors.border, height: 1, indent: 48, endIndent: 0,
  );
}

// ── Row types ─────────────────────────────────────────────────────────────────
class _SliderRow extends StatelessWidget {
  const _SliderRow({
    required this.label, required this.icon, required this.value,
    required this.min, required this.max, required this.displayValue, required this.onChanged,
  });
  final String label, displayValue;
  final IconData icon;
  final double value, min, max;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Column(
        children: [
          Row(children: [
            Icon(icon, color: AppColors.textSecondary, size: 18),
            const SizedBox(width: 10),
            Expanded(child: Text(label, style: GoogleFonts.sora(
              fontSize: 14, color: AppColors.textPrimary, fontWeight: FontWeight.w500,
            ))),
            Text(displayValue, style: GoogleFonts.sora(
              fontSize: 12, color: AppColors.accentBlue, fontWeight: FontWeight.w600,
            )),
          ]),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: AppColors.accentBlue,
              inactiveTrackColor: AppColors.bgElevated,
              thumbColor: AppColors.accentBlue,
              overlayColor: AppColors.accentBlue.withOpacity(0.15),
              trackHeight: 3,
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
            ),
            child: Slider(
              value: value, min: min, max: max,
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }
}

class _ToggleRow extends StatelessWidget {
  const _ToggleRow({
    required this.label, required this.sublabel, required this.icon,
    required this.value, required this.onChanged,
  });
  final String label, sublabel;
  final IconData icon;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(children: [
        Icon(icon, color: AppColors.textSecondary, size: 18),
        const SizedBox(width: 10),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label, style: GoogleFonts.sora(
              fontSize: 14, color: AppColors.textPrimary, fontWeight: FontWeight.w500,
            )),
            Text(sublabel, style: GoogleFonts.sora(
              fontSize: 11, color: AppColors.textMuted,
            )),
          ]),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeColor: AppColors.accentBlue,
          activeTrackColor: AppColors.accentBlue.withOpacity(0.3),
          inactiveTrackColor: AppColors.bgElevated,
          inactiveThumbColor: AppColors.textMuted,
        ),
      ]),
    );
  }
}

class _ActionRow extends StatelessWidget {
  const _ActionRow({
    required this.label, required this.sublabel, required this.icon, required this.onTap, this.color,
  });
  final String label, sublabel;
  final IconData icon;
  final VoidCallback onTap;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final c = color ?? AppColors.textPrimary;
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        child: Row(children: [
          Icon(icon, color: c, size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(label, style: GoogleFonts.sora(
                fontSize: 14, color: c, fontWeight: FontWeight.w500,
              )),
              Text(sublabel, style: GoogleFonts.sora(
                fontSize: 11, color: AppColors.textMuted,
              )),
            ]),
          ),
          Icon(Icons.chevron_right, color: AppColors.textMuted, size: 18),
        ]),
      ),
    );
  }
}

// ── Erase confirm ─────────────────────────────────────────────────────────────
class _EraseConfirmOverlay extends StatelessWidget {
  const _EraseConfirmOverlay({required this.onCancel, required this.onConfirm});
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
            border: Border.all(color: AppColors.accentRed.withOpacity(0.5)),
          ),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(
              width: 52, height: 52,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.accentRed.withOpacity(0.12),
              ),
              child: const Icon(Icons.delete_forever, color: AppColors.accentRed, size: 28),
            ),
            const SizedBox(height: 16),
            Text('Erase All Data?', style: GoogleFonts.sora(
              fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textPrimary,
            )),
            const SizedBox(height: 8),
            Text(
              'This will permanently delete your save file including all unlocked devices, solved puzzles, and evidence board layout.',
              textAlign: TextAlign.center,
              style: GoogleFonts.sora(fontSize: 13, color: AppColors.textSecondary, height: 1.5),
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
                    child: Text('Cancel', textAlign: TextAlign.center,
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
                    ),
                    child: Text('Erase', textAlign: TextAlign.center,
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
