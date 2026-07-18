This file is a merged representation of a subset of the codebase, containing files not matching ignore patterns, combined into a single document by Repomix.
The content has been processed where content has been compressed (code blocks are separated by ⋮---- delimiter).

# File Summary

## Purpose
This file contains a packed representation of a subset of the repository's contents that is considered the most important context.
It is designed to be easily consumable by AI systems for analysis, code review,
or other automated processes.

## File Format
The content is organized as follows:
1. This summary section
2. Repository information
3. Directory structure
4. Repository files (if enabled)
5. Multiple file entries, each consisting of:
  a. A header with the file path (## File: path/to/file)
  b. The full contents of the file in a code block

## Usage Guidelines
- This file should be treated as read-only. Any changes should be made to the
  original repository files, not this packed version.
- When processing this file, use the file path to distinguish
  between different files in the repository.
- Be aware that this file may contain sensitive information. Handle it with
  the same level of security as you would the original repository.

## Notes
- Some files may have been excluded based on .gitignore rules and Repomix's configuration
- Binary files are not included in this packed representation. Please refer to the Repository Structure section for a complete list of file paths, including binary files
- Files matching these patterns are excluded: build/**, .dart_tool/**, **/*.g.dart, **/*.freezed.dart, ios/**, android/**, macos/**, linux/**, windows/**, web/**
- Files matching patterns in .gitignore are excluded
- Files matching default ignore patterns are excluded
- Content has been compressed - code blocks are separated by ⋮---- delimiter
- Files are sorted by Git change count (files with more changes are at the bottom)

# Directory Structure
```
core/
  app_router.dart
screens/
  s01_main_menu.dart
  s02_opening_cutscene.dart
  s03_device_hub.dart
  s04_phone_lock_screen.dart
  s05_phone_home_screen.dart
  s06_phone_messages_list.dart
  s07_phone_messages_thread.dart
  s08_phone_gallery.dart
  s09_phone_voice_memo.dart
  s10_laptop_desktop.dart
  s11_laptop_email.dart
  s12_laptop_browser.dart
  s13_laptop_video_editor.dart
  s14_smartwatch_gps.dart
  s15_smartwatch_biometric.dart
  s16_dashcam_player.dart
  s17_notebook_viewer.dart
  s18_notebook_decode.dart
  s19_evidence_board.dart
  s20_dialogue_choice.dart
  s21_notification_demo.dart
  s22_chapter_transition.dart
  s24_endgame_curation.dart
  s25_ending_epilogue.dart
  s26_settings.dart
theme/
  app_colors.dart
  app_theme.dart
widgets/
  cinematic.dart
  shared_widgets.dart
main.dart
```

# Files

## File: core/app_router.dart
```dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../screens/s01_main_menu.dart';
import '../screens/s02_opening_cutscene.dart';
import '../screens/s03_device_hub.dart';
import '../screens/s04_phone_lock_screen.dart';
import '../screens/s05_phone_home_screen.dart';
import '../screens/s06_phone_messages_list.dart';
import '../screens/s07_phone_messages_thread.dart';
import '../screens/s08_phone_gallery.dart';
import '../screens/s09_phone_voice_memo.dart';
import '../screens/s10_laptop_desktop.dart';
import '../screens/s11_laptop_email.dart';
import '../screens/s12_laptop_browser.dart';
import '../screens/s13_laptop_video_editor.dart';
import '../screens/s14_smartwatch_gps.dart';
import '../screens/s15_smartwatch_biometric.dart';
import '../screens/s16_dashcam_player.dart';
import '../screens/s17_notebook_viewer.dart';
import '../screens/s18_notebook_decode.dart';
import '../screens/s19_evidence_board.dart';
import '../screens/s20_dialogue_choice.dart';
import '../screens/s21_notification_demo.dart';
import '../screens/s22_chapter_transition.dart';
import '../screens/s24_endgame_curation.dart';
import '../screens/s25_ending_epilogue.dart';
import '../screens/s26_settings.dart';
```

## File: screens/s01_main_menu.dart
```dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/cinematic.dart';
import '../widgets/shared_widgets.dart';
⋮----
class MainMenuScreen extends StatefulWidget {
const MainMenuScreen({super.key});
⋮----
State<MainMenuScreen> createState() => _MainMenuScreenState();
⋮----
class _MainMenuScreenState extends State<MainMenuScreen>
⋮----
// TODO(backend): check save state to determine hasSave
⋮----
Widget build(BuildContext context) {
⋮----
// Cinematic atmosphere — tungsten key light, grain, vignette.
⋮----
// Corrugated storage-door texture over the mood layer.
⋮----
// Main content
⋮----
// ── Title area ──────────────────────────────────────────────
⋮----
// ── Action list ─────────────────────────────────────────────
⋮----
// Version / credits
⋮----
// Delete confirm dialog
⋮----
// TODO(backend): clear save data
⋮----
void _showConfirmNewGame(BuildContext context) {
⋮----
// ── Corrugated storage-door texture ────────────────────────────────────────────
class _DoorTexture extends StatelessWidget {
const _DoorTexture();
⋮----
class _VerticalLinesPainter extends CustomPainter {
const _VerticalLinesPainter();
⋮----
void paint(Canvas canvas, Size size) {
⋮----
// Each ridge: a bright edge and a shadow edge → embossed corrugation.
⋮----
bool shouldRepaint(_) => false;
⋮----
// ── Title section ─────────────────────────────────────────────────────────────
class _TitleSection extends StatelessWidget {
const _TitleSection({required this.hasSave, required this.saveProgress});
⋮----
// Unit number — the storage unit label
⋮----
// Main title — stencilled unit number glowing under the lamp.
⋮----
// Warm halo bleeding off the numerals.
⋮----
// Subtitle
⋮----
// Decorative divider
⋮----
// ── Menu action row ───────────────────────────────────────────────────────────
class _MenuAction extends StatefulWidget {
const _MenuAction({
    required this.label,
    required this.onTap,
    this.sublabel,
    required this.icon,
    required this.color,
    this.primary = false,
    this.onLongPress,
  });
⋮----
State<_MenuAction> createState() => _MenuActionState();
⋮----
class _MenuActionState extends State<_MenuAction>
⋮----
void initState() {
⋮----
void dispose() { _ctrl.dispose(); super.dispose(); }
⋮----
// ── Delete confirm overlay ────────────────────────────────────────────────────
class _DeleteConfirmOverlay extends StatelessWidget {
const _DeleteConfirmOverlay({required this.onCancel, required this.onConfirm});
```

## File: screens/s02_opening_cutscene.dart
```dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
⋮----
// ── Opening Cutscene Player ───────────────────────────────────────────────────
// Wordless establishing sequence: auction → unit → tote → phone lighting up.
// Full-bleed illustrated frames, auto-advancing, skip appears after 3s.
class OpeningCutsceneScreen extends StatefulWidget {
const OpeningCutsceneScreen({super.key});
⋮----
State<OpeningCutsceneScreen> createState() => _OpeningCutsceneScreenState();
⋮----
class _OpeningCutsceneScreenState extends State<OpeningCutsceneScreen>
⋮----
// TODO(backend): replace with actual illustrated frame assets
⋮----
void initState() {
⋮----
// Show skip button after 3 seconds
⋮----
// Auto-advance frames
⋮----
void _scheduleNext() {
⋮----
void _advance() {
⋮----
void _finish() {
// TODO(backend): hard cut into Phone Lock Screen
// Last frame matches first frame of lock screen (phone lighting up)
⋮----
void dispose() {
⋮----
Widget build(BuildContext context) {
⋮----
// ── Full-bleed frame ────────────────────────────────────────────
⋮----
// ── Frame progress dots ─────────────────────────────────────────
⋮----
// ── Skip button (appears after 3s) ──────────────────────────────
⋮----
class _CutsceneFrame {
const _CutsceneFrame({
    required this.label,
    required this.caption,
    required this.icon,
    required this.accent,
    required this.bg,
  });
⋮----
class _FrameContent extends StatelessWidget {
const _FrameContent({required this.frame, required this.index});
⋮----
// Atmospheric radial glow
⋮----
// Grain texture overlay (simulated)
⋮----
// Main frame illustration placeholder
⋮----
// Icon stands in for illustrated frame asset
⋮----
// Bottom caption area
⋮----
// Scene label
⋮----
// Caption text
⋮----
// Vignette overlay
⋮----
class _GrainPainter extends CustomPainter {
_GrainPainter({required this.seed});
⋮----
void paint(Canvas canvas, Size size) {
// Subtle grain — just a faint noise layer
⋮----
bool shouldRepaint(_GrainPainter o) => o.seed != seed;
```

## File: screens/s03_device_hub.dart
```dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/cinematic.dart';
import '../widgets/shared_widgets.dart';
⋮----
// ── Device Hub ────────────────────────────────────────────────────────────────
// The "table" — five physical devices arranged on a surface, non-grid layout.
// Evidence board as a corkboard leaning to the side.
class DeviceHubScreen extends StatefulWidget {
const DeviceHubScreen({super.key});
⋮----
State<DeviceHubScreen> createState() => _DeviceHubScreenState();
⋮----
class _DeviceHubScreenState extends State<DeviceHubScreen>
⋮----
// TODO(backend): load device unlock states from save data
⋮----
void initState() {
⋮----
void dispose() {
⋮----
void _onDeviceTap(_DeviceConfig device) {
⋮----
// Non-modal "not yet" response — brief shake is handled by device widget
⋮----
Widget build(BuildContext context) {
⋮----
// ── Table surface background ────────────────────────────────────
⋮----
// ── Top bar ─────────────────────────────────────────────────
⋮----
// ── Device objects ─────────────────────────────────
⋮----
// ── Evidence board (corkboard, right side) ─────────
⋮----
// ── Table background ──────────────────────────────────────────────────────────
class _TableBackground extends StatelessWidget {
⋮----
// Lamp sits upper-left over the desk; devices below catch its edge.
⋮----
class _TableGrainPainter extends CustomPainter {
const _TableGrainPainter();
⋮----
void paint(Canvas canvas, Size size) {
// Faint horizontal wood-grain streaks on the desk surface.
⋮----
bool shouldRepaint(_) => false;
⋮----
// ── Top bar ───────────────────────────────────────────────────────────────────
class _HubTopBar extends StatelessWidget {
⋮----
// Chapter indicator
⋮----
// ── Device object ─────────────────────────────────────────────────────────────
class _DeviceConfig {
const _DeviceConfig({
    required this.id,
    required this.label,
    required this.sublabel,
    required this.icon,
    required this.route,
    required this.unlocked,
    required this.hasUnread,
    required this.unreadCount,
    required this.rotation,
    required this.offset,
  });
⋮----
class _DeviceObject extends StatefulWidget {
const _DeviceObject({
    required this.device,
    required this.pulseCtrl,
    required this.onTap,
    required this.animDelay,
  });
⋮----
State<_DeviceObject> createState() => _DeviceObjectState();
⋮----
class _DeviceObjectState extends State<_DeviceObject>
⋮----
void dispose() { _shakeCtrl.dispose(); super.dispose(); }
⋮----
void _handleTap() {
⋮----
// Locked overlay
⋮----
// Icon sits on a recessed lens/screen circle.
⋮----
// Unread badge
⋮----
// ── Evidence board access point ───────────────────────────────────────────────
class _EvidenceBoardAccess extends StatelessWidget {
const _EvidenceBoardAccess({required this.onTap});
⋮----
// Cork texture lines
⋮----
// Push-pin at top
⋮----
// Board label
⋮----
class _CorkPainter extends CustomPainter {
```

## File: screens/s04_phone_lock_screen.dart
```dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
import '../widgets/shared_widgets.dart';
⋮----
// ── Phone Lock Screen ─────────────────────────────────────────────────────────
// Passcode gate. Shows notifications. First entry requires puzzle solve.
// Subsequent entries from hub skip straight to home screen.
class PhoneLockScreen extends StatefulWidget {
const PhoneLockScreen({super.key});
⋮----
State<PhoneLockScreen> createState() => _PhoneLockScreenState();
⋮----
class _PhoneLockScreenState extends State<PhoneLockScreen>
⋮----
// TODO(backend): check if already unlocked — if so, route straight to home
final String _correctCode = '0923'; // TODO(backend): load from story engine
⋮----
// Mock notifications
⋮----
void initState() {
⋮----
void dispose() { _shakeCtrl.dispose(); _unlockCtrl.dispose(); super.dispose(); }
⋮----
void _onDigit(String digit) {
⋮----
void _onDelete() {
⋮----
void _checkCode() async {
⋮----
// Unlock animation
⋮----
// Wrong — shake feedback
⋮----
Widget build(BuildContext context) {
⋮----
// Blurred background gradient (wallpaper simulation)
⋮----
// Subtle background illustration (storage unit door bars)
⋮----
// ── Date / Time ────────────────────────────────────────────
⋮----
// ── Notification previews ──────────────────────────────────
⋮----
// ── Passcode dots ─────────────────────────────────────────
⋮----
// ── Keypad ────────────────────────────────────────────────
⋮----
// Face ID / biometric label
⋮----
// Unlock flash overlay
⋮----
class _WallpaperPainter extends CustomPainter {
⋮----
void paint(Canvas canvas, Size size) {
⋮----
bool shouldRepaint(_) => false;
⋮----
class _DateTimeDisplay extends StatelessWidget {
⋮----
class _LockNotif {
const _LockNotif({required this.sender, required this.preview, required this.time});
⋮----
class _NotificationPreview extends StatelessWidget {
const _NotificationPreview({required this.notif});
⋮----
class _PasscodeDots extends StatelessWidget {
const _PasscodeDots({required this.length});
⋮----
class _Keypad extends StatelessWidget {
const _Keypad({required this.onDigit, required this.onDelete});
⋮----
class _KeyButton extends StatefulWidget {
const _KeyButton({required this.label, required this.onTap});
⋮----
State<_KeyButton> createState() => _KeyButtonState();
⋮----
class _KeyButtonState extends State<_KeyButton>
⋮----
void dispose() { _ctrl.dispose(); super.dispose(); }
⋮----
// Subtle letter labels (like iOS keypad)
```

## File: screens/s05_phone_home_screen.dart
```dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
import '../widgets/shared_widgets.dart';
⋮----
// ── Phone Home Screen ─────────────────────────────────────────────────────────
// App launcher grid. Real phone home-screen conventions, dark mode iOS style.
class PhoneHomeScreen extends StatelessWidget {
const PhoneHomeScreen({super.key});
⋮----
// TODO(backend): load app states + badge counts from save data
⋮----
Widget build(BuildContext context) {
⋮----
// Phone wallpaper gradient
⋮----
// Date widget
⋮----
// App grid
⋮----
// Dock
⋮----
// Back to hub nav bar at very top
⋮----
class _AppIcon {
const _AppIcon({
    required this.label,
    required this.icon,
    required this.color,
    required this.route,
    required this.badge,
    this.locked = false,
  });
⋮----
class _AppIconWidget extends StatefulWidget {
const _AppIconWidget({required this.app, required this.onTap});
⋮----
State<_AppIconWidget> createState() => _AppIconWidgetState();
⋮----
class _AppIconWidgetState extends State<_AppIconWidget>
⋮----
void initState() {
⋮----
void dispose() { _ctrl.dispose(); super.dispose(); }
⋮----
// App icon
⋮----
// Badge
⋮----
class _DateWidget extends StatelessWidget {
⋮----
class _Dock extends StatelessWidget {
const _Dock({required this.context});
⋮----
class _DockApp extends StatelessWidget {
const _DockApp({required this.icon, required this.color, required this.onTap});
```

## File: screens/s06_phone_messages_list.dart
```dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
import '../widgets/shared_widgets.dart';
⋮----
// ── Phone Messages Thread List ────────────────────────────────────────────────
class PhoneMessagesListScreen extends StatelessWidget {
const PhoneMessagesListScreen({super.key});
⋮----
// TODO(backend): load thread list with unlock state from story engine
⋮----
Widget build(BuildContext context) {
⋮----
// Nav bar
⋮----
// Search bar
⋮----
// Thread list
⋮----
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
⋮----
class _ThreadRow extends StatelessWidget {
const _ThreadRow({required this.thread, required this.onTap});
⋮----
// Avatar
⋮----
// Resolved name indicator
⋮----
Color _avatarColor(String id) {
```

## File: screens/s07_phone_messages_thread.dart
```dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
import '../widgets/shared_widgets.dart';
⋮----
// ── Phone Messages Thread View ────────────────────────────────────────────────
// Chat bubbles, tappable evidence phrases (pins to board), typing indicator.
class PhoneMessagesThreadScreen extends StatefulWidget {
const PhoneMessagesThreadScreen({super.key, required this.threadId});
⋮----
State<PhoneMessagesThreadScreen> createState() => _PhoneMessagesThreadScreenState();
⋮----
class _PhoneMessagesThreadScreenState extends State<PhoneMessagesThreadScreen> {
// TODO(backend): load thread messages from story engine by threadId
⋮----
// Evidence pins collected this session
⋮----
void initState() {
⋮----
// Simulate a new message arriving after 4 seconds (mystery thread only)
⋮----
void dispose() { _scrollCtrl.dispose(); super.dispose(); }
⋮----
void _scrollToBottom() {
⋮----
void _pinPhrase(String phrase) {
⋮----
// TODO(backend): call story engine to pin phrase to evidence board
// Show pin animation overlay
⋮----
Widget build(BuildContext context) {
⋮----
// ── Thread header ────────────────────────────────────────────────
⋮----
// ── Evidence board hint ──────────────────────────────────────────
⋮----
// ── Message list ─────────────────────────────────────────────────
⋮----
// ── Input bar (non-functional in this thread, read-only) ─────────
⋮----
String _threadDisplayName(String id) {
⋮----
Color _avatarColor(String id) {
⋮----
List<_Message> _getMockMessages(String threadId) {
⋮----
class _Message {
const _Message({
    required this.text,
    required this.isMe,
    required this.time,
    required this.evidencePhrase,
  });
⋮----
class _ChatBubble extends StatelessWidget {
const _ChatBubble({
    required this.message,
    required this.isPinned,
    required this.onPinPhrase,
  });
⋮----
// Timestamp + pin indicator
⋮----
Widget _buildText(BuildContext context) {
⋮----
// Highlight the evidence phrase with underline treatment
⋮----
class _MessageInputBar extends StatelessWidget {
```

## File: screens/s08_phone_gallery.dart
```dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
import '../widgets/shared_widgets.dart';
⋮----
// ── Phone Gallery ─────────────────────────────────────────────────────────────
// Thumbnail grid grouped by date. Full-screen viewer with metadata overlay.
class PhoneGalleryScreen extends StatefulWidget {
const PhoneGalleryScreen({super.key});
⋮----
State<PhoneGalleryScreen> createState() => _PhoneGalleryScreenState();
⋮----
class _PhoneGalleryScreenState extends State<PhoneGalleryScreen> {
⋮----
// TODO(backend): load unlocked photos from story engine
⋮----
Widget build(BuildContext context) {
⋮----
class _PhotoGroup {
const _PhotoGroup({required this.date, required this.photos});
⋮----
class _Photo {
const _Photo({required this.id, required this.label, required this.meta, required this.locked, required this.isEvidenceKey});
⋮----
class _PhotoMeta {
const _PhotoMeta({required this.date, required this.location, required this.caption});
⋮----
class _ThumbnailCell extends StatelessWidget {
const _ThumbnailCell({required this.photo, required this.onTap});
⋮----
// Photo placeholder
⋮----
// Blurred silhouette suggestion
⋮----
// Evidence key indicator
⋮----
// ── Full-screen photo viewer ───────────────────────────────────────────────────
class _PhotoViewer extends StatefulWidget {
const _PhotoViewer({required this.photo, required this.onClose});
⋮----
State<_PhotoViewer> createState() => _PhotoViewerState();
⋮----
class _PhotoViewerState extends State<_PhotoViewer> {
⋮----
// Full-bleed photo area (placeholder — real photos from assets)
⋮----
// TODO: load actual image asset here
⋮----
// Top chrome (close + share)
⋮----
// Metadata overlay (hidden by default — reveal is part of puzzle)
⋮----
class _MetaRow extends StatelessWidget {
const _MetaRow({required this.icon, required this.label});
```

## File: screens/s09_phone_voice_memo.dart
```dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
import '../widgets/shared_widgets.dart';
import 'dart:math' as math;
⋮----
// ── Phone Voice Memo App ──────────────────────────────────────────────────────
// List of recordings + player with waveform visualization.
// Audio-reconstruction puzzle: waveform becomes draggable segments.
class PhoneVoiceMemoScreen extends StatefulWidget {
const PhoneVoiceMemoScreen({super.key});
⋮----
State<PhoneVoiceMemoScreen> createState() => _PhoneVoiceMemoScreenState();
⋮----
class _PhoneVoiceMemoScreenState extends State<PhoneVoiceMemoScreen> {
⋮----
Widget build(BuildContext context) {
⋮----
class _Memo {
const _Memo({
    required this.id, required this.label, required this.duration,
    required this.date, required this.isPuzzle, required this.isLocked,
    required this.transcript,
  });
⋮----
// ── List view ─────────────────────────────────────────────────────────────────
class _ListView extends StatelessWidget {
const _ListView({required this.memos, required this.onSelect});
⋮----
// ── Player view ───────────────────────────────────────────────────────────────
class _PlayerView extends StatefulWidget {
const _PlayerView({required this.memo, required this.onBack});
⋮----
State<_PlayerView> createState() => _PlayerViewState();
⋮----
class _PlayerViewState extends State<_PlayerView>
⋮----
double _position = 0.0; // 0–1
⋮----
// For puzzle mode: draggable fragment order
⋮----
void initState() {
⋮----
void dispose() { _waveCtrl.dispose(); super.dispose(); }
⋮----
// Recording info
⋮----
// Title
⋮----
// Waveform
⋮----
// Progress
⋮----
// Transport controls
⋮----
// Transcript (if available)
⋮----
String _formatTime(double seconds) {
⋮----
class _Waveform extends StatelessWidget {
const _Waveform({required this.position, required this.waveCtrl, required this.isPlaying});
⋮----
class _WaveformPainter extends CustomPainter {
_WaveformPainter({required this.position, required this.animValue, required this.isPlaying});
⋮----
void paint(Canvas canvas, Size size) {
⋮----
// Playhead
⋮----
bool shouldRepaint(_WaveformPainter o) =>
⋮----
// ── Puzzle waveform (draggable fragments) ────────────────────────────────────
class _PuzzleWaveform extends StatelessWidget {
const _PuzzleWaveform({required this.fragmentOrder, required this.fragmentCount, required this.onReorder});
⋮----
class _WaveFragment extends StatelessWidget {
const _WaveFragment({super.key, required this.index, required this.fragmentCount});
⋮----
class _FragmentPainter extends CustomPainter {
_FragmentPainter({required this.seed, required this.rand});
⋮----
bool shouldRepaint(_) => false;
⋮----
class _TransportBtn extends StatelessWidget {
const _TransportBtn({required this.icon, required this.size, required this.onTap});
```

## File: screens/s10_laptop_desktop.dart
```dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
⋮----
// ── Laptop Desktop ─────────────────────────────────────────────────────────────
// macOS-style dark desktop. Icons along left edge. Double-tap to open.
class LaptopDesktopScreen extends StatefulWidget {
const LaptopDesktopScreen({super.key});
⋮----
State<LaptopDesktopScreen> createState() => _LaptopDesktopScreenState();
⋮----
class _LaptopDesktopScreenState extends State<LaptopDesktopScreen> {
⋮----
String? _pendingOpen; // Icon being double-tapped
⋮----
Widget build(BuildContext context) {
⋮----
// Desktop wallpaper
⋮----
// Menu bar
⋮----
// Icons (left edge column, like macOS)
⋮----
// Dock (bottom)
⋮----
// Back to hub
⋮----
class _DesktopWallpaper extends StatelessWidget {
⋮----
class _WallpaperPainter extends CustomPainter {
⋮----
void paint(Canvas canvas, Size size) {
// Abstract dark brushwork
⋮----
bool shouldRepaint(_) => false;
⋮----
// ── macOS Menu bar ─────────────────────────────────────────────────────────────
class _MacMenuBar extends StatelessWidget {
⋮----
// Apple logo placeholder
⋮----
// Right menu items
⋮----
// ── Desktop icon ──────────────────────────────────────────────────────────────
class _DesktopIcon {
const _DesktopIcon({
    required this.label, required this.icon, required this.color,
    required this.route, required this.locked, required this.hasNew,
  });
⋮----
class _DesktopIconWidget extends StatelessWidget {
const _DesktopIconWidget({required this.icon, required this.isPending, required this.onDoubleTap});
⋮----
// ── macOS Dock ────────────────────────────────────────────────────────────────
class _MacDock extends StatelessWidget {
const _MacDock({required this.context});
⋮----
class _DockItem extends StatelessWidget {
const _DockItem({required this.icon, required this.color, required this.label, required this.onTap});
```

## File: screens/s11_laptop_email.dart
```dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
import '../widgets/shared_widgets.dart';
⋮----
// ── Laptop Email Client ────────────────────────────────────────────────────────
// Inbox list → reading view → document viewer (overlay).
class LaptopEmailScreen extends StatefulWidget {
const LaptopEmailScreen({super.key});
⋮----
State<LaptopEmailScreen> createState() => _LaptopEmailScreenState();
⋮----
class _LaptopEmailScreenState extends State<LaptopEmailScreen> {
⋮----
// TODO(backend): load emails from story engine
⋮----
Widget build(BuildContext context) {
⋮----
// Laptop window chrome
⋮----
class _Attachment {
const _Attachment({required this.name, required this.isPuzzle, required this.type});
⋮----
class _Email {
const _Email({
    required this.id, required this.from, required this.fromName, required this.subject,
    required this.preview, required this.time, required this.body, required this.attachments,
    required this.isRead, required this.locked,
  });
⋮----
// ── Window chrome bar ─────────────────────────────────────────────────────────
class _WindowBar extends StatelessWidget {
const _WindowBar({required this.title});
⋮----
// Traffic lights
⋮----
class _TrafficDot extends StatelessWidget {
const _TrafficDot({required this.color});
⋮----
Widget build(BuildContext context) => Container(
⋮----
// ── Inbox view ────────────────────────────────────────────────────────────────
class _InboxView extends StatelessWidget {
const _InboxView({required this.emails, required this.onSelect});
⋮----
// Toolbar
⋮----
class _EmailRow extends StatelessWidget {
const _EmailRow({required this.email, required this.onTap});
⋮----
// Unread dot
⋮----
// Avatar
⋮----
Color _avatarColor(String id) {
⋮----
// ── Reading view ──────────────────────────────────────────────────────────────
class _ReadingView extends StatelessWidget {
const _ReadingView({required this.email, required this.onBack, required this.onOpenAttachment});
⋮----
// Subject
⋮----
// From
⋮----
// Body
⋮----
// Attachments
⋮----
// ── Document viewer ────────────────────────────────────────────────────────────
class _DocumentViewer extends StatefulWidget {
const _DocumentViewer({required this.attachment, required this.onClose});
⋮----
State<_DocumentViewer> createState() => _DocumentViewerState();
⋮----
class _DocumentViewerState extends State<_DocumentViewer> {
⋮----
// TODO(backend): load puzzle state + check solution
⋮----
// Header bar
⋮----
color: const Color(0xFFF5F0E8), // paper color
⋮----
class _RedactedField {
const _RedactedField({required this.id, required this.label, required this.x, required this.y});
⋮----
class _DocumentContent extends StatelessWidget {
const _DocumentContent({
    required this.attachment, required this.solvedFields,
    required this.redactedFields, required this.onSolveField,
  });
⋮----
// Form fields
⋮----
void _showInputDialog(BuildContext context, String fieldId, String hint) {
⋮----
// TODO(backend): validate against correct answer from story engine
⋮----
class _DocField extends StatelessWidget {
const _DocField({required this.label, required this.value});
⋮----
class _RedactedOrSolved extends StatelessWidget {
const _RedactedOrSolved({required this.fieldId, required this.label, required this.solved, required this.onTap});
```

## File: screens/s12_laptop_browser.dart
```dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
import '../widgets/shared_widgets.dart';
⋮----
// ── Laptop Browser Sim ────────────────────────────────────────────────────────
// History list of Jess's searches → static "page" views per entry.
class LaptopBrowserScreen extends StatefulWidget {
const LaptopBrowserScreen({super.key});
⋮----
State<LaptopBrowserScreen> createState() => _LaptopBrowserScreenState();
⋮----
class _LaptopBrowserScreenState extends State<LaptopBrowserScreen> {
⋮----
Widget build(BuildContext context) {
⋮----
// Window chrome
⋮----
// URL bar
⋮----
class _HistoryEntry {
const _HistoryEntry({
    required this.id, required this.query, required this.pageTitle, required this.date,
    required this.type, required this.locked, required this.content, required this.evidencePhrases,
  });
⋮----
class _PageItem {
const _PageItem({required this.headline, required this.body});
⋮----
class _BrowserWindowBar extends StatelessWidget {
const _BrowserWindowBar({required this.title, required this.onBack});
⋮----
class _UrlBar extends StatelessWidget {
const _UrlBar({required this.url});
⋮----
class _HistoryView extends StatelessWidget {
const _HistoryView({required this.history, required this.onSelect});
⋮----
// Group by date
⋮----
class _HistoryRow extends StatelessWidget {
const _HistoryRow({required this.entry, required this.onTap});
⋮----
class _PageView extends StatelessWidget {
const _PageView({required this.entry});
⋮----
Widget _buildHighlightedText(String text, List<String> phrases, bool isHeadline) {
// Simple highlight of evidence phrases
⋮----
List<TextSpan> _buildSpans(String text, String phrase) {
```

## File: screens/s13_laptop_video_editor.dart
```dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
import 'dart:math' as math;
⋮----
// ── Laptop Video Editor Sim ────────────────────────────────────────────────────
// Clip bin / timeline + preview player. Corrupted clip has glitch treatment.
class LaptopVideoEditorScreen extends StatefulWidget {
const LaptopVideoEditorScreen({super.key});
⋮----
State<LaptopVideoEditorScreen> createState() => _LaptopVideoEditorScreenState();
⋮----
class _LaptopVideoEditorScreenState extends State<LaptopVideoEditorScreen>
⋮----
// TODO(backend): load repair state from story engine
⋮----
void initState() {
⋮----
void dispose() { _glitchCtrl.dispose(); _playCtrl.dispose(); super.dispose(); }
⋮----
void _selectClip(int i) {
⋮----
void _togglePlay() {
⋮----
// Glitch effect
⋮----
void _triggerGlitch() async {
⋮----
Widget build(BuildContext context) {
⋮----
// Window chrome
⋮----
// ── Preview player ─────────────────────────────────────────
⋮----
// ── Clip bin / timeline ────────────────────────────────────
⋮----
class _VideoClip {
const _VideoClip({required this.id, required this.label, required this.duration, required this.corrupted});
⋮----
class _VideoWindowBar extends StatelessWidget {
⋮----
// ── Preview player ─────────────────────────────────────────────────────────────
class _PreviewPlayer extends StatelessWidget {
const _PreviewPlayer({
    required this.clip, required this.isPlaying, required this.position,
    required this.glitching, required this.repaired,
    required this.onTogglePlay, required this.onScrub,
  });
⋮----
// Video placeholder / glitch display
⋮----
// Controls overlay (bottom)
⋮----
// Clip label
⋮----
// Scrub bar
⋮----
// Transport row
⋮----
// Duration
⋮----
class _VideoPlaceholder extends StatelessWidget {
const _VideoPlaceholder({required this.clip, required this.isPlaying, required this.position});
⋮----
// TODO: load actual video here
⋮----
class _GlitchDisplay extends StatefulWidget {
const _GlitchDisplay({required this.glitching});
⋮----
State<_GlitchDisplay> createState() => _GlitchDisplayState();
⋮----
class _GlitchDisplayState extends State<_GlitchDisplay>
⋮----
void dispose() { _ctrl.dispose(); super.dispose(); }
⋮----
class _GlitchPainter extends CustomPainter {
_GlitchPainter({required this.t, required this.active});
⋮----
void paint(Canvas canvas, Size size) {
// Background
⋮----
// Static corruption lines
⋮----
// Active glitch
⋮----
// Scanlines
⋮----
bool shouldRepaint(_GlitchPainter o) => o.t != t || o.active != active;
⋮----
class _ClipThumbnail extends StatelessWidget {
const _ClipThumbnail({required this.clip, required this.isSelected, required this.repaired, required this.onTap});
⋮----
// Thumbnail area
⋮----
// Label
⋮----
class _TransBtn extends StatelessWidget {
const _TransBtn({required this.icon, required this.onTap});
⋮----
Widget build(BuildContext context) => GestureDetector(
```

## File: screens/s14_smartwatch_gps.dart
```dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
import 'dart:math' as math;
⋮----
// ── Smartwatch GPS Map ─────────────────────────────────────────────────────────
// Stylized map of Millhaven with route trail and location pins.
// Day-range selector to filter displayed routes.
class SmartwatchGpsScreen extends StatefulWidget {
const SmartwatchGpsScreen({super.key});
⋮----
State<SmartwatchGpsScreen> createState() => _SmartwatchGpsScreenState();
⋮----
class _SmartwatchGpsScreenState extends State<SmartwatchGpsScreen> {
int _selectedDay = 3; // Index into _days
⋮----
// TODO(backend): load GPS data from story engine
⋮----
// This pin deliberately withheld until Ch.10 — appears as surprise reveal
⋮----
List<_GpsPin> get _visiblePins =>
⋮----
Widget build(BuildContext context) {
⋮----
// ── Device top bar ─────────────────────────────────────────────
⋮----
// ── Map ────────────────────────────────────────────────────────
⋮----
// Map surface
⋮----
// Pin detail card
⋮----
// ── Day selector ───────────────────────────────────────────────
⋮----
// ── Watch top bar with device switcher ────────────────────────────────────────
class _WatchTopBar extends StatelessWidget {
const _WatchTopBar({required this.context});
⋮----
Widget build(BuildContext ctx) {
⋮----
// Tab switcher
⋮----
// ── Map canvas ────────────────────────────────────────────────────────────────
class _MapCanvas extends StatelessWidget {
const _MapCanvas({required this.pins, required this.selectedPin, required this.selectedDay, required this.onPinTap});
⋮----
onTap: () {}, // Clear selection on map tap
⋮----
// Map background
⋮----
// Route trail
⋮----
// Location pins
⋮----
class _MillhavenMapPainter extends CustomPainter {
_MillhavenMapPainter({required this.selectedDay});
⋮----
void paint(Canvas canvas, Size size) {
// Dark map background
⋮----
// Main street grid
_drawRoad(canvas, size, 0.1, 0.1, 0.9, 0.1, roadPaint); // Top
_drawRoad(canvas, size, 0.3, 0.0, 0.3, 1.0, roadPaint); // Vertical 1
_drawRoad(canvas, size, 0.6, 0.0, 0.6, 1.0, roadPaint); // Vertical 2
_drawRoad(canvas, size, 0.0, 0.4, 1.0, 0.4, roadPaint); // Horizontal mid
_drawRoad(canvas, size, 0.0, 0.7, 1.0, 0.7, roadPaint); // Horizontal low
_drawRoad(canvas, size, 0.1, 0.1, 0.1, 0.9, roadPaint); // Left edge
_drawRoad(canvas, size, 0.85, 0.2, 0.85, 0.9, roadPaintLight); // Right road
⋮----
// Canal (wavy line)
⋮----
// Mill building
⋮----
// Labels
⋮----
void _drawRoad(Canvas canvas, Size size, double x1, double y1, double x2, double y2, Paint paint) {
⋮----
void _drawLabel(Canvas canvas, String text, double x, double y, Size size) {
⋮----
bool shouldRepaint(_MillhavenMapPainter o) => o.selectedDay != selectedDay;
⋮----
class _RoutePainter extends CustomPainter {
_RoutePainter({required this.pins, required this.selectedDay});
⋮----
bool shouldRepaint(_RoutePainter o) => o.pins != pins;
⋮----
enum _PinType { normal, flagged, finale }
⋮----
class _GpsPin {
const _GpsPin({
    required this.id, required this.label, required this.sublabel,
    required this.time, required this.duration,
    required this.x, required this.y,
    required this.type, required this.dayIndices,
  });
⋮----
class _PinMarker extends StatelessWidget {
const _PinMarker({required this.pin, required this.isSelected, required this.onTap});
⋮----
class _PinDetailCard extends StatelessWidget {
const _PinDetailCard({required this.pin, required this.onClose, required this.onCrossRef});
⋮----
class _MetaPill extends StatelessWidget {
const _MetaPill({required this.icon, required this.label, required this.color});
⋮----
class _DaySelector extends StatelessWidget {
const _DaySelector({required this.days, required this.selected, required this.onSelect});
```

## File: screens/s15_smartwatch_biometric.dart
```dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
import 'dart:math' as math;
⋮----
// ── Smartwatch Biometric Graph ─────────────────────────────────────────────────
// Heart rate over two weeks. Tappable spikes cross-reference GPS map.
class SmartwatchBiometricScreen extends StatefulWidget {
const SmartwatchBiometricScreen({super.key});
⋮----
State<SmartwatchBiometricScreen> createState() => _SmartwatchBiometricScreenState();
⋮----
class _SmartwatchBiometricScreenState extends State<SmartwatchBiometricScreen> {
⋮----
double _scrubPosition = 0.65; // 0–1
⋮----
// TODO(backend): load real biometric data from story engine
⋮----
Widget build(BuildContext context) {
⋮----
// ── Top bar ───────────────────────────────────────────────────
⋮----
// ── Summary stats ────────────────────────────────────────────
⋮----
// ── Heart rate graph ──────────────────────────────────────────
⋮----
// Graph
⋮----
// Spike tap targets
⋮----
// Scrub line
⋮----
// ── Date range label ──────────────────────────────────────────
⋮----
// ── Spike detail ──────────────────────────────────────────────
⋮----
class _HrSpike {
const _HrSpike({required this.id, required this.label, required this.value, required this.note, required this.flagged, required this.x});
⋮----
final double x; // 0–1 horizontal position
⋮----
class _StatCard extends StatelessWidget {
const _StatCard({required this.label, required this.value, required this.unit, required this.color});
⋮----
class _HrGraphPainter extends CustomPainter {
_HrGraphPainter({required this.spikes, required this.scrubPosition, required this.selectedSpike});
⋮----
void paint(Canvas canvas, Size size) {
// Grid
⋮----
// HR line path
⋮----
const baseline = 0.72; // resting at ~72% from top
⋮----
// Base resting HR with noise
⋮----
// Add spike shapes
⋮----
// Fill gradient
⋮----
bool shouldRepaint(_HrGraphPainter o) =>
⋮----
class _SpikeDetail extends StatelessWidget {
const _SpikeDetail({required this.spike, required this.onGps});
```

## File: screens/s16_dashcam_player.dart
```dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
import '../widgets/shared_widgets.dart';
⋮----
// ── Dashcam Video Player ───────────────────────────────────────────────────────
// Session list → full-screen player with fast-skim + frame nudge scrubber.
class DashcamPlayerScreen extends StatefulWidget {
const DashcamPlayerScreen({super.key});
⋮----
State<DashcamPlayerScreen> createState() => _DashcamPlayerScreenState();
⋮----
class _DashcamPlayerScreenState extends State<DashcamPlayerScreen> {
⋮----
// TODO(backend): load session list + flag states from story engine
⋮----
// This is the pivotal session — flagged once player has context
⋮----
Widget build(BuildContext context) {
⋮----
class _DashcamSession {
const _DashcamSession({
    required this.id, required this.date, required this.duration,
    required this.location, required this.locked, required this.flagged,
  });
⋮----
// ── Session list ──────────────────────────────────────────────────────────────
class _SessionListView extends StatelessWidget {
const _SessionListView({required this.sessions, required this.onSelect});
⋮----
// Header
⋮----
// List
⋮----
class _SessionRow extends StatelessWidget {
const _SessionRow({required this.session, required this.onTap});
⋮----
// Session icon / thumbnail
⋮----
// ── Player view ────────────────────────────────────────────────────────────────
class _PlayerView extends StatelessWidget {
const _PlayerView({
    required this.session, required this.isPlaying, required this.position,
    required this.showHud, required this.onBack, required this.onTogglePlay,
    required this.onScrub, required this.onToggleHud,
  });
⋮----
// Video feed placeholder (full bleed)
⋮----
// TODO: render actual video asset
⋮----
// Dashcam HUD overlay
⋮----
// Top HUD bar
⋮----
// Timestamp
⋮----
// Bottom controls
⋮----
// Main scrub bar
⋮----
// Transport row
⋮----
// Rewind fast
⋮----
// Frame back
⋮----
// Play/pause
⋮----
// Frame forward
⋮----
// Fast forward
⋮----
// Duration
⋮----
String _formatTimestamp(double pos) {
// Convert 0–1 position to HH:MM:SS
final totalSeconds = (pos * 15720).toInt(); // 4h 22m in seconds
⋮----
class _HudBtn extends StatelessWidget {
const _HudBtn({required this.icon, required this.onTap, this.small = false});
⋮----
Widget build(BuildContext context) => GestureDetector(
⋮----
// Import missing AppTheme
class AppTheme {
static TextStyle get monoSmall => const TextStyle(
```

## File: screens/s17_notebook_viewer.dart
```dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
import '../widgets/shared_widgets.dart';
⋮----
// ── Notebook Page Viewer ───────────────────────────────────────────────────────
// Warm paper pages with handwritten shorthand. Swipe to turn pages.
// Pre-decode: raw shorthand illegible. Post-decode: resolved text visible.
class NotebookViewerScreen extends StatefulWidget {
const NotebookViewerScreen({super.key});
⋮----
State<NotebookViewerScreen> createState() => _NotebookViewerScreenState();
⋮----
class _NotebookViewerScreenState extends State<NotebookViewerScreen>
⋮----
// TODO(backend): load decode state from story engine
⋮----
Widget build(BuildContext context) {
⋮----
// Top nav
⋮----
// Page viewer
⋮----
// Page indicator
⋮----
class _NotebookPage {
const _NotebookPage({
    required this.number, required this.preDecodeLines,
    required this.decodedLines, required this.title,
  });
⋮----
// ── Top navigation bar ─────────────────────────────────────────────────────────
class _NotebookTopBar extends StatelessWidget {
const _NotebookTopBar({
    required this.pageIndex, required this.pageCount, required this.isDecoded,
    required this.onBack, required this.onDecode,
  });
⋮----
// ── Page view ──────────────────────────────────────────────────────────────────
class _PageView extends StatelessWidget {
const _PageView({
    required this.page, required this.isDecoded,
    required this.onSwipeLeft, required this.onSwipeRight,
  });
⋮----
// Ruled lines
⋮----
// Red margin line
⋮----
// Content
⋮----
// Page title / header
⋮----
// Lines
⋮----
// Page curl corner
⋮----
class _RuledLinePainter extends CustomPainter {
⋮----
void paint(Canvas canvas, Size size) {
⋮----
bool shouldRepaint(_) => false;
⋮----
class _PageCurlPainter extends CustomPainter {
⋮----
class _NotebookLine extends StatelessWidget {
const _NotebookLine({required this.text, required this.isDecoded, required this.lineIndex});
⋮----
class _PageIndicator extends StatelessWidget {
const _PageIndicator({required this.current, required this.total});
```

## File: screens/s18_notebook_decode.dart
```dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
import '../widgets/shared_widgets.dart';
⋮----
// ── Notebook Decode Overlay ────────────────────────────────────────────────────
// Cipher puzzle. Player builds substitution key by matching decoded fragments.
// Remaining marks auto-resolve as key fills in.
class NotebookDecodeScreen extends StatefulWidget {
const NotebookDecodeScreen({super.key});
⋮----
State<NotebookDecodeScreen> createState() => _NotebookDecodeScreenState();
⋮----
class _NotebookDecodeScreenState extends State<NotebookDecodeScreen> {
final Map<String, String> _confirmedMappings = {}; // symbol → meaning
⋮----
// TODO(backend): load cipher state + correct mappings from story engine
⋮----
int get _confirmedCount => _confirmedMappings.length;
int get _totalCount => _entries.length;
bool get _isComplete => _confirmedCount >= _totalCount;
⋮----
void _confirmMapping(String symbol, String meaning) {
⋮----
Widget build(BuildContext context) {
⋮----
// ── Header ─────────────────────────────────────────────────────
⋮----
// ── Progress bar ───────────────────────────────────────────────
⋮----
// ── Current page context ───────────────────────────────────────
⋮----
// ── Cipher key grid ────────────────────────────────────────────
⋮----
// ── Selection panel (when a symbol is selected) ───────────────
⋮----
// ── Bottom controls ────────────────────────────────────────────
⋮----
class _CipherEntry {
const _CipherEntry({required this.symbol, required this.meaning, required this.context, required this.candidates});
⋮----
class _DecodeHeader extends StatelessWidget {
const _DecodeHeader({required this.confirmed, required this.total, required this.isComplete, required this.onClose});
⋮----
class _CipherCell extends StatelessWidget {
const _CipherCell({required this.entry, required this.confirmedMeaning, required this.isSelected, required this.onTap});
⋮----
// Symbol
⋮----
class _CandidatePanel extends StatelessWidget {
const _CandidatePanel({required this.entry, required this.onConfirm, required this.onDismiss});
```

## File: screens/s19_evidence_board.dart
```dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
⋮----
// ── Evidence Board ─────────────────────────────────────────────────────────────
// Pan/zoomable cork-board. Draggable pins. Red string connections.
// Auto-organizes on story beats. CustomPainter for connections.
class EvidenceBoardScreen extends StatefulWidget {
const EvidenceBoardScreen({super.key});
⋮----
State<EvidenceBoardScreen> createState() => _EvidenceBoardScreenState();
⋮----
class _EvidenceBoardScreenState extends State<EvidenceBoardScreen>
⋮----
// TODO(backend): load pins + connections from save state (Isar)
⋮----
void initState() {
⋮----
void dispose() { _transformCtrl.dispose(); super.dispose(); }
⋮----
void _onPinTap(_EvidencePin pin) {
⋮----
void _onPinDragEnd(_EvidencePin pin, Offset newPosition) {
// TODO(backend): save new pin position to Isar
⋮----
Widget build(BuildContext context) {
⋮----
// ── Cork board ─────────────────────────────────────────────────
⋮----
// Cork background
⋮----
// ── String connections ──────────────────────────────────
⋮----
// ── Draggable pins ──────────────────────────────────────
⋮----
// ── Top nav bar ─────────────────────────────────────────────────
⋮----
// ── Pin detail card ─────────────────────────────────────────────
⋮----
class _EvidencePin {
_EvidencePin({
    required this.id, required this.label, required this.sublabel,
    required this.color, required this.x, required this.y, required this.type,
  });
⋮----
enum _PinType { person, event, document, clue }
⋮----
class _Connection {
const _Connection({required this.fromId, required this.toId, required this.label});
⋮----
// ── Cork painter ──────────────────────────────────────────────────────────────
class _CorkBoardPainter extends CustomPainter {
⋮----
void paint(Canvas canvas, Size size) {
⋮----
// Cork grain
⋮----
// Border
⋮----
bool shouldRepaint(_) => false;
⋮----
// ── Connection painter ────────────────────────────────────────────────────────
class _ConnectionPainter extends CustomPainter {
_ConnectionPainter({required this.pins, required this.connections, required this.selectedPinId});
⋮----
// Slightly curved string (uses a quadratic bezier with subtle droop)
⋮----
final midY = (start.dy + end.dy) / 2 + 20; // sag
⋮----
bool shouldRepaint(_ConnectionPainter o) => o.selectedPinId != selectedPinId;
⋮----
// ── Draggable pin ─────────────────────────────────────────────────────────────
class _DraggablePin extends StatefulWidget {
const _DraggablePin({
    required this.pin, required this.isSelected,
    required this.onTap, required this.onDragEnd,
  });
⋮----
State<_DraggablePin> createState() => _DraggablePinState();
⋮----
class _DraggablePinState extends State<_DraggablePin> {
⋮----
void didUpdateWidget(covariant _DraggablePin old) {
⋮----
IconData _iconFor(_PinType type) {
⋮----
// Push pin
⋮----
// Icon
⋮----
// Label
⋮----
// Sublabel
⋮----
// ── Board top bar ─────────────────────────────────────────────────────────────
class _BoardTopBar extends StatelessWidget {
const _BoardTopBar({required this.context});
⋮----
Widget build(BuildContext ctx) {
⋮----
// ── Pin detail card ────────────────────────────────────────────────────────────
class _PinDetailCard extends StatelessWidget {
const _PinDetailCard({required this.pin, required this.connections, required this.pins, required this.onClose});
```

## File: screens/s20_dialogue_choice.dart
```dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
⋮----
// ── Dialogue / Choice Screen ───────────────────────────────────────────────────
// In-person/voice conversation scene. Progressive dialogue + choice options.
// No device chrome. Distinct from chat-bubble Messages style.
class DialogueChoiceScreen extends StatefulWidget {
const DialogueChoiceScreen({super.key});
⋮----
State<DialogueChoiceScreen> createState() => _DialogueChoiceScreenState();
⋮----
class _DialogueChoiceScreenState extends State<DialogueChoiceScreen>
⋮----
// TODO(backend): load dialogue tree from story engine JSON
⋮----
void initState() {
⋮----
void _advanceLine() {
⋮----
void _tapAdvance() {
⋮----
void _makeChoice(_DialogueChoice choice) {
⋮----
// TODO(backend): record choice flag in story engine
⋮----
// Continue dialogue after choice
⋮----
Widget build(BuildContext context) {
⋮----
// ── Scene atmosphere ────────────────────────────────────────
⋮----
// ── Character header ────────────────────────────────────────
⋮----
// ── Character portrait area ─────────────────────────────────
⋮----
// ── Dialogue text area ──────────────────────────────────────
⋮----
class _DialogueScene {
const _DialogueScene({
    required this.character, required this.characterRole, required this.setting,
    required this.lines, required this.choices,
  });
⋮----
class _DialogueLine {
const _DialogueLine({required this.speaker, required this.text, this.isChoice = false, this.isEllipsis = false});
⋮----
class _DialogueChoice {
const _DialogueChoice({required this.id, required this.label, required this.consequence});
⋮----
class _SceneBackground extends StatelessWidget {
const _SceneBackground({required this.setting});
⋮----
class _CharacterPortrait extends StatelessWidget {
const _CharacterPortrait({required this.name, required this.role, required this.isCurrentSpeaker});
⋮----
class _DialogueBox extends StatelessWidget {
const _DialogueBox({
    required this.lines, required this.currentIndex, required this.isTyping,
    required this.showChoices, required this.choices, required this.choiceMade,
    required this.selectedChoice, required this.onChoice,
  });
⋮----
// Speaker name
⋮----
// Dialogue text
⋮----
// Choice options
⋮----
class _ChoiceButton extends StatefulWidget {
const _ChoiceButton({required this.choice, required this.isSelected, required this.onTap});
⋮----
State<_ChoiceButton> createState() => _ChoiceButtonState();
⋮----
class _ChoiceButtonState extends State<_ChoiceButton>
⋮----
void dispose() { _ctrl.dispose(); super.dispose(); }
```

## File: screens/s21_notification_demo.dart
```dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
⋮----
// ── Notification Banner (System-Wide Overlay) ──────────────────────────────────
// Appears over any screen. Slide-down + settle. Tap to open, swipe to dismiss.
// This screen demonstrates the notification system and serves as a test view.
⋮----
// The actual widget to overlay on any screen:
class NotificationBannerOverlay extends StatefulWidget {
const NotificationBannerOverlay({
    super.key,
    required this.sender,
    required this.preview,
    required this.onTap,
    required this.onDismiss,
  });
⋮----
State<NotificationBannerOverlay> createState() => _NotificationBannerOverlayState();
⋮----
class _NotificationBannerOverlayState extends State<NotificationBannerOverlay>
⋮----
void initState() {
⋮----
// Auto-dismiss after 4s
⋮----
void dispose() { _ctrl.dispose(); super.dispose(); }
⋮----
void _dismiss() async {
⋮----
Widget build(BuildContext context) {
⋮----
// App icon
⋮----
// ── Demo screen showing notification in action ────────────────────────────────
class NotificationDemoScreen extends StatefulWidget {
const NotificationDemoScreen({super.key});
⋮----
State<NotificationDemoScreen> createState() => _NotificationDemoScreenState();
⋮----
class _NotificationDemoScreenState extends State<NotificationDemoScreen> {
⋮----
// Current notification preview
⋮----
// Trigger button
⋮----
// Banner overlay
⋮----
class _NotifDemo {
const _NotifDemo({required this.sender, required this.preview});
⋮----
class _BehaviorItem extends StatelessWidget {
const _BehaviorItem({required this.icon, required this.text});
```

## File: screens/s22_chapter_transition.dart
```dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
⋮----
// ── Chapter Transition / Title Card ───────────────────────────────────────────
// Marks passage of in-fiction time. Centered text on otherwise empty screen.
// Tap anywhere to continue, or auto-advances.
class ChapterTransitionScreen extends StatefulWidget {
// TODO(backend): receive chapterNumber, timeLabel, chapterTitle as params
const ChapterTransitionScreen({
    super.key,
    this.chapterNumber = 4,
    this.timeLabel = 'Three weeks later.',
    this.chapterTitle = 'What the Water Knows',
    this.nextRoute = '/hub',
  });
⋮----
State<ChapterTransitionScreen> createState() => _ChapterTransitionScreenState();
⋮----
class _ChapterTransitionScreenState extends State<ChapterTransitionScreen> {
⋮----
void initState() {
⋮----
// Auto-advance after 4 seconds
⋮----
void _advance() {
⋮----
Widget build(BuildContext context) {
⋮----
// Time label
⋮----
// Chapter number
⋮----
// Chapter title
⋮----
// Decorative divider
```

## File: screens/s24_endgame_curation.dart
```dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
⋮----
// ── Endgame Evidence Curation ──────────────────────────────────────────────────
// Player selects evidence to include in final case file.
// Grouped by implicated party. Running "case strength" indicator.
// Submit is irreversible.
class EndgameCurationScreen extends StatefulWidget {
const EndgameCurationScreen({super.key});
⋮----
State<EndgameCurationScreen> createState() => _EndgameCurationScreenState();
⋮----
class _EndgameCurationScreenState extends State<EndgameCurationScreen> {
⋮----
// TODO(backend): load evidence items from save state (viewedNodeIds → evidenceItems)
⋮----
String _getStrength(String groupId) {
⋮----
Color _strengthColor(String strength) {
⋮----
Widget build(BuildContext context) {
⋮----
// ── Header ────────────────────────────────────────────────
⋮----
// ── Evidence list ─────────────────────────────────────────
⋮----
// ── Running summary ────────────────────────────────────────────
⋮----
// ── Submit confirm ─────────────────────────────────────────────
⋮----
// TODO(backend): lock selections, proceed to confrontation dialogue
⋮----
class _CurationHeader extends StatelessWidget {
⋮----
class _EvidenceGroup {
const _EvidenceGroup({required this.label, required this.color, required this.icon, required this.items});
⋮----
class _EvidenceItem {
const _EvidenceItem({required this.id, required this.label, required this.source, required this.weight});
⋮----
class _EvidenceGroupWidget extends StatelessWidget {
const _EvidenceGroupWidget({required this.group, required this.included, required this.onToggle});
⋮----
// Group header
⋮----
// Strength indicator
⋮----
// Items
⋮----
Color _strengthColor(String s) {
⋮----
class _EvidenceToggleRow extends StatelessWidget {
const _EvidenceToggleRow({required this.item, required this.isIncluded, required this.groupColor, required this.onToggle});
⋮----
// Toggle
⋮----
class _SubmitBar extends StatelessWidget {
const _SubmitBar({required this.groups, required this.included, required this.onSubmit});
⋮----
class _SubmitConfirmOverlay extends StatelessWidget {
const _SubmitConfirmOverlay({required this.onCancel, required this.onConfirm});
```

## File: screens/s25_ending_epilogue.dart
```dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
⋮----
// ── Ending Epilogue ────────────────────────────────────────────────────────────
// Full-bleed sequential montage. Mirrors Opening Cutscene structure.
// Three endings, each with distinct visual tone and pacing.
class EndingEpilogueScreen extends StatefulWidget {
// TODO(backend): receive which ending (a/b/c) as parameter
const EndingEpilogueScreen({super.key, this.ending = 'a'});
⋮----
State<EndingEpilogueScreen> createState() => _EndingEpilogueScreenState();
⋮----
class _EndingEpilogueScreenState extends State<EndingEpilogueScreen>
⋮----
void initState() {
⋮----
void _scheduleNext() {
⋮----
void _advance() {
⋮----
void _finish() {
⋮----
void dispose() { _fadeCtrl.dispose(); super.dispose(); }
⋮----
Widget build(BuildContext context) {
⋮----
// Frame dots
⋮----
// Skip
⋮----
// Ending label
⋮----
List<_EpilogueFrame> _getFrames(String ending) {
⋮----
default: // Ending A
⋮----
class _EpilogueFrame {
const _EpilogueFrame({required this.title, required this.caption, required this.accent, required this.icon});
⋮----
class _EpilogueFrameWidget extends StatelessWidget {
const _EpilogueFrameWidget({required this.frame, required this.ending});
⋮----
// Ending C has desaturated, cold tone
⋮----
// Atmospheric glow
⋮----
// Icon / illustration placeholder
⋮----
// Bottom text
⋮----
// Vignette
```

## File: screens/s26_settings.dart
```dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
⋮----
// ── Settings ───────────────────────────────────────────────────────────────────
// Slide-up sheet from Main Menu or accessible mid-game from Device Hub.
class SettingsScreen extends StatefulWidget {
const SettingsScreen({super.key});
⋮----
State<SettingsScreen> createState() => _SettingsScreenState();
⋮----
class _SettingsScreenState extends State<SettingsScreen> {
// TODO(backend): load from persistent preferences
double _textSize = 1.0; // Multiplier: 0.8 – 1.4
⋮----
Widget build(BuildContext context) {
⋮----
// ── Header ─────────────────────────────────────────────────
⋮----
// ── Settings list ─────────────────────────────────────────
⋮----
// ── ACCESSIBILITY ─────────────────────────────────
⋮----
// ── AUDIO ─────────────────────────────────────────
⋮----
// ── GAME MANAGEMENT ───────────────────────────────
⋮----
// TODO(backend): open chapter select screen
⋮----
// Legal / credits
⋮----
// ── Erase confirm ─────────────────────────────────────────────
⋮----
// TODO(backend): clear Isar save data
⋮----
String _textSizeLabel(double v) {
⋮----
// ── Section header ────────────────────────────────────────────────────────────
class _SectionHeader extends StatelessWidget {
const _SectionHeader({required this.label});
⋮----
// ── Settings card container ───────────────────────────────────────────────────
class _SettingsCard extends StatelessWidget {
const _SettingsCard({required this.children});
⋮----
class _Divider extends StatelessWidget {
const _Divider();
⋮----
Widget build(BuildContext context) => Divider(
⋮----
// ── Row types ─────────────────────────────────────────────────────────────────
class _SliderRow extends StatelessWidget {
const _SliderRow({
    required this.label, required this.icon, required this.value,
    required this.min, required this.max, required this.displayValue, required this.onChanged,
  });
⋮----
class _ToggleRow extends StatelessWidget {
const _ToggleRow({
    required this.label, required this.sublabel, required this.icon,
    required this.value, required this.onChanged,
  });
⋮----
class _ActionRow extends StatelessWidget {
const _ActionRow({
    required this.label, required this.sublabel, required this.icon, required this.onTap, this.color,
  });
⋮----
// ── Erase confirm ─────────────────────────────────────────────────────────────
class _EraseConfirmOverlay extends StatelessWidget {
const _EraseConfirmOverlay({required this.onCancel, required this.onConfirm});
```

## File: theme/app_colors.dart
```dart
import 'package:flutter/material.dart';
⋮----
class AppColors {
// ── Core backgrounds ────────────────────────────────────────────────────────
// Warm-shifted noir: near-black with a faint brown/olive undertone so the
// tungsten key light reads as "lamp on a wooden desk," not "blue OLED panel."
⋮----
// ── Accent palette ──────────────────────────────────────────────────────────
// Cooler, less saturated investigative blue (evidence tags) + a richer,
// slightly amber gold (the warm secrets / lamp glow). Reads cinematic, not SaaS.
⋮----
// ── Typography ──────────────────────────────────────────────────────────────
⋮----
// ── Borders & dividers ──────────────────────────────────────────────────────
⋮----
// ── Evidence board ──────────────────────────────────────────────────────────
⋮----
// ── Phone OS ────────────────────────────────────────────────────────────────
⋮----
// ── Laptop OS ───────────────────────────────────────────────────────────────
⋮----
// ── Glows & overlays ────────────────────────────────────────────────────────
⋮----
// ── Smartwatch ───────────────────────────────────────────────────────────────
⋮----
// ── Dashcam ──────────────────────────────────────────────────────────────────
⋮----
// ── Notebook ─────────────────────────────────────────────────────────────────
```

## File: theme/app_theme.dart
```dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';
⋮----
class AppTheme {
static ThemeData get dark {
⋮----
// Typography helpers
static TextStyle get heroTitle => GoogleFonts.crimsonText(
⋮----
static TextStyle get chapterTitle => GoogleFonts.crimsonText(
⋮----
static TextStyle get uiLabel => GoogleFonts.sora(
⋮----
static TextStyle get monoSmall => const TextStyle(
⋮----
static TextStyle get handwritten => GoogleFonts.caveat(
⋮----
static TextStyle get handwrittenSmall => GoogleFonts.caveat(
⋮----
// ── Shared decorations ────────────────────────────────────────────────────────
class AppDecorations {
static BoxDecoration get glassCard => BoxDecoration(
⋮----
static BoxDecoration glowBorder(Color color, {double radius = 14}) => BoxDecoration(
⋮----
static BoxDecoration get phoneFrame => BoxDecoration(
⋮----
// Physical object sitting on the desk — top-lit bevel, long soft shadow.
// The single biggest "this is a real thing, not a flat card" cue.
static BoxDecoration deskObject({
⋮----
Color.lerp(surface, Colors.white, 0.06)!, // top-left catches lamp
⋮----
Color.lerp(surface, Colors.black, 0.25)!,  // bottom-right in shadow
⋮----
// Contact shadow — grounds the object on the surface.
⋮----
// Warm rim bounce or cool active glow.
```

## File: widgets/cinematic.dart
```dart
import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
⋮----
// ── Cinematic atmosphere ──────────────────────────────────────────────────────
// One wrapper that gives any screen the Elmwood-Trail "sitting at a desk under a
// single tungsten lamp" feel: warm key light, cold fill, film grain, vignette.
// Wrap a screen body in Cinematic(child: ...) and it inherits the whole mood.
class Cinematic extends StatelessWidget {
const Cinematic({
    super.key,
    required this.child,
    this.warmKey = true,
    this.grain = true,
    this.vignette = true,
    this.keyAlignment = const Alignment(-0.55, -0.85),
  });
⋮----
final bool warmKey;   // tungsten desk-lamp pool, top-left
final bool grain;     // static film grain
final bool vignette;  // darkened corners → focuses the eye
⋮----
Widget build(BuildContext context) {
⋮----
// Base graded wash: cold shadow bottom-right, near-black overall.
⋮----
// Warm tungsten key light — the single practical lamp on the desk.
⋮----
// Cold investigative fill from the opposite corner.
⋮----
// Grain + vignette sit on top of content but ignore pointers.
⋮----
// Deterministic static grain — no per-frame repaint, cheap, reads as film stock.
class _GrainPainter extends CustomPainter {
const _GrainPainter();
⋮----
void paint(Canvas canvas, Size size) {
final rand = math.Random(114); // ponytail: fixed seed = stable grain, no jitter
⋮----
bool shouldRepaint(covariant _GrainPainter oldDelegate) => false;
⋮----
// ── Scan-line overlay (screens that mimic a monitor/HUD) ──────────────────────
class ScanLines extends StatelessWidget {
const ScanLines({super.key, this.opacity = 0.04});
⋮----
Widget build(BuildContext context) => IgnorePointer(
⋮----
class _ScanLinePainter extends CustomPainter {
const _ScanLinePainter(this.opacity);
⋮----
bool shouldRepaint(covariant _ScanLinePainter old) => old.opacity != opacity;
```

## File: widgets/shared_widgets.dart
```dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
⋮----
// ── Fake status bar ───────────────────────────────────────────────────────────
class FakeStatusBar extends StatelessWidget {
const FakeStatusBar({super.key, this.light = true, this.time = '9:41'});
⋮----
Widget build(BuildContext context) {
⋮----
class _BatteryIcon extends StatelessWidget {
const _BatteryIcon({required this.color});
⋮----
// ── Unread badge ──────────────────────────────────────────────────────────────
class UnreadBadge extends StatelessWidget {
const UnreadBadge({super.key, this.count = 0});
⋮----
// ── Glow button ───────────────────────────────────────────────────────────────
class GlowButton extends StatefulWidget {
const GlowButton({
    super.key,
    required this.label,
    required this.onTap,
    this.color = AppColors.accentBlue,
    this.outlined = false,
    this.icon,
    this.small = false,
  });
⋮----
State<GlowButton> createState() => _GlowButtonState();
⋮----
class _GlowButtonState extends State<GlowButton>
⋮----
void initState() {
⋮----
void dispose() { _ctrl.dispose(); super.dispose(); }
⋮----
// ── Section divider ───────────────────────────────────────────────────────────
class SectionLabel extends StatelessWidget {
const SectionLabel(this.text, {super.key});
⋮----
// ── Ambient glow overlay ──────────────────────────────────────────────────────
class AmbientGlow extends StatelessWidget {
const AmbientGlow({super.key, required this.color, this.radius = 300, this.opacity = 0.08});
⋮----
// ── Back nav bar (used in device apps) ───────────────────────────────────────
class DeviceNavBar extends StatelessWidget implements PreferredSizeWidget {
const DeviceNavBar({super.key, required this.title, this.actions, this.onBack});
⋮----
Size get preferredSize => const Size.fromHeight(56);
⋮----
class CupertinoBackButton extends StatelessWidget {
const CupertinoBackButton({super.key, this.onTap});
⋮----
// ── Locked overlay for inert devices ─────────────────────────────────────────
class LockedOverlay extends StatelessWidget {
const LockedOverlay({super.key, this.label = 'Locked'});
⋮----
// ── Hint pill ────────────────────────────────────────────────────────────────
class HintPill extends StatelessWidget {
const HintPill({super.key, required this.onTap, this.tiersUsed = 0});
⋮----
// ── Typing indicator ─────────────────────────────────────────────────────────
class TypingIndicator extends StatefulWidget {
const TypingIndicator({super.key});
⋮----
State<TypingIndicator> createState() => _TypingIndicatorState();
⋮----
class _TypingIndicatorState extends State<TypingIndicator> with TickerProviderStateMixin {
⋮----
void dispose() { for (final c in _ctrls) c.dispose(); super.dispose(); }
```

## File: main.dart
```dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'core/app_router.dart';
import 'theme/app_theme.dart';
⋮----
void main() {
⋮----
class Unit114App extends StatelessWidget {
const Unit114App({super.key});
⋮----
Widget build(BuildContext context) {
```
