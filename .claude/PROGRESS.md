# Progress — Unit 114 backend

## Done
- Toolchain: Dart 3.10.3-compatible codegen stack resolved & verified
  (see memory `unit114-dep-resolution`).
- **Group 1 — story engine: COMPLETE** (commit 90d98e4). `lib/core/story_engine/`,
  Ch1-2 slice JSON, 11 tests.
- **Group 2 — persistence: COMPLETE** (commit ca5940e). Isar GameSave +
  SaveRepository + mapper, 6 tests.
- **Group 3 — Riverpod state layer: core + phone + laptop COMPLETE.**
  - e263cde: `lib/core/state/` — isar/saveRepository/storyEngine providers
    (keepAlive), GameController (viewNode/recordScreen/setHintTier/
    chooseDialogue/newGame), scoped selectors (unlockedNodes/hasFlag/
    nodeViewed/deviceUnlocked). ProviderScope in main. 6 tests.
  - 9023f3c: phone screens wired (s04 lock → viewNode on solve, passcode 0417
    per gameplay_design; s05 home → live badges; s06 list → threads from
    nodes; s07 thread → messages from nodes, mark-viewed w/ typing indicator
    on chain-unlock, pin via re-view; s08 gallery; s09 voicememo).
  - 30086ed: laptop desktop (intro auto-view, live Mail badge) + email
    (inbox from nodes, `_mailMeta` chrome map).
  - Remaining device screens (browser/video/watch/dashcam/notebook) get wired
    as their chapters' JSON lands — same pattern.
- **Story content conversion (Ch3-6 from chapters_3_10_content.md): Ch3+Ch4 done.**
  - 6f0b77c: chapter_03.json — watch GPS intro+6 pins; retroactive voice-memo
    unlock = `requires_nodes_viewed: [ch3_gps_pin_02]` (schema supports it,
    no workaround needed); HR-spike board pin; diner cutscene.
  - 08a0c80: chapter_04.json — 4 browser searches, article draft, 4 video
    clips (corrupted UNTITLED_07 hook), memorial flashback. PLUS
    test/story_data_validation_test.dart: unique ids, no dangling refs,
    no orphaned flags/devices, full fixpoint reachability, Ch8 timeline
    items. Loader now ships Ch1-4.

## In progress
- chapter_05.json (Ray Holt Isn't Real): records email + intake form,
  signature-comparison puzzle (browser birth-index search unlocked by email),
  board split pin. NOTE content doc says board pin "splits" — represented as
  new pin + connects_to; visual split is a Group 4/5 UI concern.
- chapter_06.json (The Dashcam): 6 sessions, Day-3 flagged session
  (`ch6_dashcam_day3` — name already referenced in validation test),
  three-device metadata-repair puzzle (needs saw_hr_spike +
  found_corrupted_clip), recovered footage cutscene, MAJOR board
  reorganization node (board_update type + set_flags for Group 4 animation
  trigger, e.g. `board_reorg_ch6`).

## Dependency flags (raised with user, per their instruction)
- Group 5 PuzzleWidget interface NOT implemented yet → Ch5/Ch6 puzzle nodes
  authored as plain `puzzle` nodes w/ flags only; puzzle-specific data shape
  (solution values etc.) to be added when Group 5 defines it. User told to
  flag rather than guess — done, proceeding with flags-only.

## Next steps (in order)
1. chapter_05.json + validate + commit.
2. chapter_06.json + validate + commit (incl. board_reorg flag for Group 4).
3. Wire remaining device screens (browser s12, video s13, watch s14/s15,
   dashcam s16) to their now-real nodes — same Consumer pattern as s04-s11.
4. Group 4: evidence board Isar wiring + reorganize animation (TRD §7,
   trigger = board_reorg_ch6 flag).
5. Group 5: PuzzleWidget interface + 4 types; back-fill puzzle node data.
6. Group 6: notifications. 7. Group 7: endgame (needs Ch7-10 content pass —
   NOT converted yet per user instruction).

## Open design decisions
- GameState (Sets) vs GameSave (Lists) mapper — settled (Group 2).
- Screens with no nodes yet render empty-state from providers (user chose
  content-conversion path instead of mock retention).

## RESUME HERE (if session ended)
- Ch5/Ch6 JSON: follow chapter_03/04 file style exactly; validation suite
  (`test/story_data_validation_test.dart`) must stay green — it enforces
  refs/flags/reachability. Add each file to StoryLoader.chapterAssets.
- `flutter test` green before each commit. Commit per chapter.
