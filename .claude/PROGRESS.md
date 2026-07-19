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

- **Story content conversion Ch3-6: ALL FOUR DONE** (6f0b77c, 08a0c80,
  a6e171f Ch5 — intake email/form, birth-index dead search, signature puzzle,
  identity-split board node; 44136a3 Ch6 — 6 dashcam sessions, Day-3 gated on
  saw_hr_spike+found_corrupted_clip, three-device repair puzzle, recovered
  footage, `board_reorg_ch6` flag = Group 4 animation trigger). Loader ships
  Ch1-6. Validation suite green (unique ids, no dangling refs, no orphaned
  flags/devices, fixpoint reachability).

- **Group 3 — Riverpod state layer: COMPLETE** (e263cde core, 9023f3c phone,
  30086ed laptop, 3380f13 browser/video/watch-GPS/dashcam). All screens with
  authored nodes read from unlockedNodes + scoped selectors; presentation
  metadata (map coords, mail chrome, session rows) in per-screen const maps
  keyed by node_id. s15 biometric + s17/s18 notebook wait on Ch7+ content.

## In progress
- Group 4: evidence board (s19) — wire pins/connections to GameSave.boardPins
  (persisted since Group 2, written by GameController.viewNode), reorganize
  animation triggered by `board_reorg_ch6` flag per TRD §7 (~1.5s implicit
  animation, not a snap).

## Dependency flags (raised with user, per their instruction)
- Group 5 PuzzleWidget interface NOT implemented yet → Ch5/Ch6 puzzle nodes
  authored as plain `puzzle` nodes w/ flags only; puzzle-specific data shape
  (solution values etc.) to be added when Group 5 defines it. User told to
  flag rather than guess — done, proceeding with flags-only.

## Next steps (in order)
1. Wire s12/s13/s14/s16 to Ch3-6 nodes (finishes Group 3 for authored content;
   s15 biometric + s17/s18 notebook wait on Ch7+ content).
2. Group 4: evidence board Isar wiring + reorganize animation (TRD §7,
   trigger = board_reorg_ch6 flag).
3. Group 5: PuzzleWidget interface + 4 types; back-fill puzzle node data.
4. Group 6: notifications. 5. Group 7: endgame (needs Ch7-10 content pass —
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
