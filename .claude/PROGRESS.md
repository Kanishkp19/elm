# Progress — Unit 114

## Status: End-to-End Implemented & Tested (52/52 Green)

### Completed Milestones
- **Toolchain**: Dart 3.10.3-compatible codegen stack resolved & verified.
- **Group 1 — Story Engine**: `lib/core/story_engine/`, node graph + evaluator + loader (`story_loader.dart`), condition evaluator with requirements and effects. (11 tests)
- **Group 2 — Persistence**: Isar `GameSave` + `SaveRepository` + mapper, instant autosave on state mutation. (6 tests)
- **Group 3 — Riverpod State Layer**: `lib/core/state/`: `app_providers.dart`, `GameController` (`viewNode`, `recordScreen`, `setHintTier`, `chooseDialogue`, `newGame`, `movePin`, `applyBoardReorg`), scoped selectors. (7 tests)
- **Story Content (Chapters 1–10)**: All 10 chapters authored in `assets/story_data/chapter_01.json` through `chapter_10.json`. Validation suite green across all chapters.
- **Group 4 — Evidence Board**: `s19_evidence_board.dart` renders pins/strings from `GameSave`; drag-and-drop persists coordinates (`movePin`); story reorgs animated over 1.5s via `applyBoardReorg`. (4 tests)
- **Group 5 — Puzzle System**: `lib/core/puzzles/`: `PuzzleSpec` sealed registry (7 puzzle types across Ch1–Ch9) keyed by `node_id`; `PuzzleController` with 3-tier hints and solve->viewNode effects; shared `PuzzleWidget` in `s04` lock screen, `s11` email, `s13` video editor, `s18` cipher decode. (6 tests)
- **Group 6 — Live Notifications**: `lib/core/notifications/`: `NotificationController` FIFO queue, randomized 2–6s delay, deep-link routing via device/app/thread. In-app banner overlay in `MaterialAPp.builder`. (7 tests)
- **Group 7 — Endgame & Ending Resolver**: `lib/core/state/ending_resolver.dart` + `s24_endgame_curation.dart` + `s25_ending_epilogue.dart`. Resolves Ending A (Justice / Reid Exposed), Ending B (Fenn Pact / Sealed), Ending C (Ambiguous / Withheld) based on accumulated flags. (5 tests)
- **UI Screen State Wiring (26 Screens)**:
  - `s01_main_menu.dart`: Connected to `GameController` (Continue / New Game / Settings).
  - `s02_opening_cutscene.dart`: Integrated with Chapter Flow and auto-advancement.
  - `s03_device_hub.dart`: Dynamic unlock badges, notification indicators, chapter progress.
  - `s04_phone_lock_screen.dart`: Wired to `ch1_phone_locked` passcode puzzle.
  - `s05`–`s09`: Phone apps reading unlocked nodes (messages, photos, voice memos).
  - `s10`–`s13`: Laptop desktop, email (`ch2_email_redacted`), browser, video editor (`ch6_dashcam_time`).
  - `s14`–`s16`: Smartwatch GPS, biometrics, dashcam player.
  - `s17`–`s18`: Notebook viewer, notebook cipher decode (`ch7_notebook_cipher`).
  - `s19`: Evidence board with drag/drop and reorg.
  - `s20`: Dialogue choice screen recording branching flags.
  - `s24`: Evidence curation with tag selection and validation.
  - `s25`: Ending epilogue displaying resolved ending narrative.
  - `s26`: Settings provider wiring (sound, speed, haptics, theme).
- **Navigation & Router**: `app_router.dart` configuring routes for all 26 screens with parameter passing.

## Test Status
- **52/52 passing (100%)** across 9 test suites:
  1. `test/story_engine_test.dart` (11 tests)
  2. `test/persistence_test.dart` (6 tests)
  3. `test/game_controller_test.dart` (7 tests)
  4. `test/story_data_validation_test.dart` (1 test — validates all 10 chapters)
  5. `test/evidence_board_test.dart` (4 tests)
  6. `test/puzzle_test.dart` (6 tests)
  7. `test/notification_test.dart` (7 tests)
  8. `test/ending_resolver_test.dart` (5 tests)
  9. `test/widget_test.dart` (5 tests)

## Key Architecture & Design Decisions
- **Decoupled Story Data**: All 10 chapters authored as JSON node graphs; puzzle specs and UI layout are code-driven, keeping narrative authored independently.
- **In-App Notifications**: Custom banner overlay with FIFO queue and realistic delay rather than OS-level notifications for standalone offline play.
- **Persistence**: Reactive Isar autosave mapping `GameState` Sets to `GameSave` Lists.
- **Branching Endings**: Pure functional `EndingResolver` evaluating player narrative flags with deterministic priority and tie-breaking.
