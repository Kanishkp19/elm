# Progress — Unit 114 backend

## Done
- Toolchain: Dart 3.10.3-compatible codegen stack resolved & verified
  (see memory `unit114-dep-resolution`).
- **Group 1 — story engine: COMPLETE** (90d98e4). `lib/core/story_engine/`,
  node graph + evaluator + loader, 11 tests.
- **Group 2 — persistence: COMPLETE** (ca5940e). Isar GameSave +
  SaveRepository + mapper, 6 tests.
- **Group 3 — Riverpod state layer: COMPLETE** (e263cde core, 9023f3c phone,
  30086ed laptop, 3380f13 browser/video/watch-GPS/dashcam). `lib/core/state/`:
  isar/saveRepository/storyEngine providers (keepAlive), GameController
  (viewNode/recordScreen/setHintTier/chooseDialogue/newGame/movePin/
  applyBoardReorg), scoped selectors. All screens with authored nodes read
  from unlockedNodes; presentation metadata in per-screen const maps keyed by
  node_id. s15 biometric + s17/s18 notebook were pending Ch7+ content (now
  available — see "Next steps").
- **Story content Ch3-6: COMPLETE** (6f0b77c/08a0c80/a6e171f/44136a3).
  chapter_03..06.json; validation suite green. Loader ships Ch1-6.
- **Group 4 — evidence board: COMPLETE** (35e8724). s19 renders pins/strings
  from GameSave; drag persists exact positions (movePin); story reorgs
  one-shot via appliedBoardReorgs + applyBoardReorg, AnimatedPositioned 1.5s
  (TRD §7). 4 tests.
- **Group 5 — puzzle system: COMPLETE** (c383a7a). `lib/core/puzzles/`:
  PuzzleSpec sealed registry (4 types, TRD §5) keyed by node_id;
  PuzzleController family (TRD §5 contract: requestHint 3 tiers persisted,
  solve→viewNode fires effects; kill-app restore tested). Shared PuzzleWidget
  in `lib/widgets/`, hosted in s11 email + s13 video editor. 6 tests.
- **Group 6 — live notifications: COMPLETE** (1148aa5, Option A in-app overlay
  per TRD §6 / design §21, no new deps). `lib/core/notifications/`:
  NotificationController (keepAlive) — FIFO queue, randomized 2-6s delay,
  routeForNode deep-links via device/app/thread. GameController.viewNode
  enqueues newly-unlocked MESSAGE nodes only (docs/photos = badge-only).
  MaterialApp.builder `_NotificationHost` reuses NotificationBannerOverlay;
  tap → appRouter.go(route), swipe → dismiss (stays unread). 7 tests.

## Test status
- **47/47 passing** (100%) as of Group 6 commit. Suites: story_engine,
  persistence, game_controller, story_data_validation, evidence_board,
  puzzle, notification, widget_test.
- NOTE: notification_test uses real Timer delays (~30s total). Fine for now;
  could inject a clock if suite speed matters later.

## In progress
- **Chapter 7-10 JSON conversion** (authorized). Convert chapters_3_10_content.md
  Ch7-10 → chapter_07..10.json, same rules as Ch3-6 pass. Then run full
  validation across ALL 10 chapters.

## Next steps (in order)
1. chapter_07.json (The Old Report) — notebook decode pages, locked-folder
   filename unlock (REID), remediation doc. Commit + validate.
2. chapter_08.json (Twenty Years) — 5-item timeline puzzle node
   (`ch8_timeline` spec ALREADY registered in puzzle_spec.dart — match its
   item ids/order), re-cut flashback, full board reorg.
3. chapter_09.json (Who's Been Texting You) — burner-trace puzzle, hidden
   phone thread, centerpiece exchange. Define branching flags here (Ch10
   endings read them).
4. chapter_10.json (Unit 114 finale) — withheld GPS pin, evidence curation
   groupings, 3 endings (A/B/C). Cross-check ending resolution against what
   Group 7 will read.
5. Add Ch7-10 to StoryLoader.chapterAssets; full validation suite green.
6. **Group 7 — endgame**: evidence curation state (s24) + branching-ending
   resolution (A/B/C) reading accumulated flags. Uses Ch10 content.
7. Wire remaining content-pending screens: s15 biometric, s17 notebook viewer,
   s18 notebook decode — same Consumer pattern as s04-s16.

## Dependency flags / design decisions (settled)
- GameState (Sets) vs GameSave (Lists) mapper — settled (Group 2).
- Puzzle payloads live in code (puzzle_spec.dart), not story JSON — writers
  own narrative, not mechanics. Puzzle nodes in JSON are plain `puzzle` type
  w/ flags; spec registered by node_id.
- Notifications: in-app overlay (Option A), not flutter_local_notifications —
  matches TRD §6 "offline-playable, custom overlay"; user-approved.
- ch8_timeline puzzle spec pre-registered before its node existed — Ch8 JSON
  MUST use node_id `ch8_timeline` and the item ids in puzzle_spec.dart.

## RESUME HERE (if session ended)
- Next unit: chapter_07.json. Follow chapter_05/06.json file style exactly.
- Flag naming: `chN_started` / `chN_complete` gate chapters; content flags are
  descriptive snake_case (saw_*, has_*, *_solved, *_identified). Every
  cross-device ref = explicit requires_flags / requires_nodes_viewed.
- After each chapter: add to StoryLoader.chapterAssets, run
  `flutter test test/story_data_validation_test.dart`, commit per chapter.
- Ch8 timeline node MUST match ch8_timeline spec (puzzle_spec.dart).
- Ch9/10 branching flags: define them in JSON as set_flags; Group 7 endgame
  resolution will read them — keep names stable once chosen.
