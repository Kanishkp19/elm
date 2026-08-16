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

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/',           builder: (_, __) => const MainMenuScreen()),
    GoRoute(path: '/cutscene',   builder: (_, __) => const OpeningCutsceneScreen()),
    GoRoute(path: '/hub',        builder: (_, __) => const DeviceHubScreen()),
    GoRoute(path: '/phone/lock', builder: (_, __) => const PhoneLockScreen()),
    GoRoute(path: '/phone/home', builder: (_, __) => const PhoneHomeScreen()),
    GoRoute(path: '/phone/messages', builder: (_, __) => const PhoneMessagesListScreen()),
    GoRoute(
      path: '/phone/messages/:threadId',
      builder: (_, state) => PhoneMessagesThreadScreen(
        threadId: state.pathParameters['threadId'] ?? 'unknown',
      ),
    ),
    GoRoute(path: '/phone/gallery',   builder: (_, __) => const PhoneGalleryScreen()),
    GoRoute(path: '/phone/voicememo', builder: (_, __) => const PhoneVoiceMemoScreen()),
    GoRoute(path: '/laptop/desktop',  builder: (_, __) => const LaptopDesktopScreen()),
    GoRoute(path: '/laptop/email',    builder: (_, __) => const LaptopEmailScreen()),
    GoRoute(path: '/laptop/browser',  builder: (_, __) => const LaptopBrowserScreen()),
    GoRoute(path: '/laptop/video',    builder: (_, __) => const LaptopVideoEditorScreen()),
    GoRoute(path: '/watch/gps',       builder: (_, __) => const SmartwatchGpsScreen()),
    GoRoute(path: '/watch/bio',       builder: (_, __) => const SmartwatchBiometricScreen()),
    GoRoute(path: '/dashcam',         builder: (_, __) => const DashcamPlayerScreen()),
    GoRoute(path: '/notebook',        builder: (_, __) => const NotebookViewerScreen()),
    GoRoute(path: '/notebook/decode', builder: (_, __) => const NotebookDecodeScreen()),
    GoRoute(path: '/board',           builder: (_, __) => const EvidenceBoardScreen()),
    GoRoute(
      path: '/dialogue',
      builder: (_, __) => const DialogueChoiceScreen(),
    ),
    GoRoute(
      path: '/dialogue/:nodeId',
      builder: (_, state) => DialogueChoiceScreen(
        dialogueNodeId: state.pathParameters['nodeId'] ?? 'ch4_ray_confrontation',
      ),
    ),
    GoRoute(path: '/notifications',   builder: (_, __) => const NotificationDemoScreen()),
    GoRoute(
      path: '/chapter',
      builder: (_, __) => const ChapterTransitionScreen(),
    ),
    GoRoute(
      path: '/chapter/:number',
      builder: (_, state) {
        final num = int.tryParse(state.pathParameters['number'] ?? '1') ?? 1;
        return ChapterTransitionScreen(chapterNumber: num);
      },
    ),
    GoRoute(path: '/endgame/curate',  builder: (_, __) => const EndgameCurationScreen()),
    GoRoute(
      path: '/endgame/epilogue',
      builder: (_, __) => const EndingEpilogueScreen(),
    ),
    GoRoute(
      path: '/endgame/epilogue/:ending',
      builder: (_, state) => EndingEpilogueScreen(
        ending: state.pathParameters['ending'] ?? 'a',
      ),
    ),
    GoRoute(path: '/settings',        builder: (_, __) => const SettingsScreen()),
  ],
);
