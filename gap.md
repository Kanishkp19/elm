# Unit 114 — Completion Implementation Plan

> **Goal**: Take the app from its current state (Groups 1–6 done, Ch1–10 JSON authored, 47 tests passing, 25 screens built with mock data) to a **fully functioning, end-to-end playable** 10-chapter mystery thriller.

---

## Current State Assessment

### What's Done ✅
| Layer | Status | Evidence |
|---|---|---|
| Story Engine | Complete | [story_engine.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/core/story_engine/story_engine.dart) — node graph, evaluator, condition resolver |
| Persistence | Complete | [game_save.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/core/persistence/game_save.dart) — Isar schema, autosave on every mutation |
| Riverpod State | Complete | [game_controller.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/core/state/game_controller.dart) — `viewNode`, `chooseDialogue`, `movePin`, `applyBoardReorg`, scoped selectors |
| Story JSON (Ch1–10) | Complete | All 10 chapter files in [assets/story_data/](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/assets/story_data), registered in [story_loader.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/core/story_engine/story_loader.dart) |
| Puzzle Specs | Complete | [puzzle_spec.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/core/puzzles/puzzle_spec.dart) — all 7 puzzles registered (Ch2, Ch3, Ch5, Ch6, Ch7×2, Ch8, Ch9) |
| Evidence Board | Complete | [s19_evidence_board.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/screens/s19_evidence_board.dart) — drag, pin, persist, animated reorg |
| Notifications | Complete | [notification_controller.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/core/notifications/notification_controller.dart) — FIFO queue, randomized delay, deep-link, banner overlay |
| UI Screens (×25) | Shell complete, mock data | All 25 screens built with hardcoded `const` data, full visual design, transitions, and animations |
| Tests | 47/47 green | 8 test suites: engine, persistence, controller, validation, board, puzzle, notification, widget |

### What's NOT Done ❌

Every screen currently runs on **hardcoded mock data** (const lists, static `_spikes`, static `_scene`, etc.) with `// TODO(backend)` markers. The engine, persistence, and state layers exist and work, but **no screen actually reads from them**. There are **20 `TODO(backend)` markers** across 13 screen files.

The app has all the bones but zero live wiring. Every screen is a beautifully designed marionette with no strings attached to the puppet master.

---

## Proposed Changes

### Phase 1 — Wire Core Navigation Screens to Engine State

> **This is the single highest-impact phase.** Once these 5 screens read real data, the entire game loop becomes functional for the first time.

---

#### [MODIFY] [s01_main_menu.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/screens/s01_main_menu.dart)
**TODOs**: L18 (`check save state`), L112 (`clear save data`)
- Convert from `StatefulWidget` → `ConsumerStatefulWidget`
- Watch `gameControllerProvider` to determine `hasSave` (check if `viewedNodeIds` is non-empty)
- "New Game" calls `ref.read(gameControllerProvider.notifier).newGame()`
- "Continue" navigates to the `lastActiveScreen` from the save row
- Long-press confirmation dialog before overwrite uses the existing dialog pattern

#### [MODIFY] [s03_device_hub.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/screens/s03_device_hub.dart)
**TODO**: L22 (`load device unlock states`)
- Convert → `ConsumerStatefulWidget`
- For each device tile, watch `deviceUnlockedProvider(deviceName)` to drive locked/unlocked visual state
- Watch `unlockedNodesProvider(device: deviceName)` and compare against `nodeViewedProvider` to compute unread badge counts
- Locked-device tap → shake animation (already in code), just gate on real state instead of mock bool
- Phone "pulse/glow" state: watch `notificationControllerProvider` and pulse when the current notification targets the phone device

#### [MODIFY] [s04_phone_lock_screen.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/screens/s04_phone_lock_screen.dart)
- Watch `hasFlagProvider('phone_unlocked')` — if true, auto-redirect to Home Screen (unlocked-and-remembered state per design.md §4)
- Correct passcode entry calls `viewNode('ch1_phone_unlock')` to set flag and fire effects
- Watch `unlockedNodesProvider(device: 'phone')` to render notification previews on the lock screen

#### [MODIFY] [s05_phone_home_screen.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/screens/s05_phone_home_screen.dart)
- Compute badge counts per app: `unlockedNodesProvider(device: 'phone', app: 'messages')` minus viewed nodes
- Each icon's badge reflects real unread content, clearing as the player views nodes

#### [MODIFY] [s02_opening_cutscene.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/screens/s02_opening_cutscene.dart)
**TODOs**: L24 (`replace with actual frame assets`), L100 (`hard cut into Phone Lock Screen`)
- On completion/skip: call `viewNode('ch1_opening')` to set `ch1_started` flag, then navigate to `/phone/lock`
- Frame assets remain placeholder illustrations for now (not a blocker for functionality)

---

### Phase 2 — Wire Content-Consumption Screens

> Each of these screens replaces its hardcoded `const` data with a `ref.watch(unlockedNodesProvider(...))` call, filtered by device/app/thread. This is the same pattern repeated across 8 screens.

---

#### [MODIFY] [s06_phone_messages_list.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/screens/s06_phone_messages_list.dart)
- Watch `unlockedNodesProvider(device: 'phone', app: 'messages')` → group by `threadId` → render thread list
- Thread preview = last node's `content` substring; unread indicator = any node in thread where `!nodeViewedProvider(nodeId)`
- Locked threads: show greyed entries for threads where the first node exists but is locked (requires checking `isUnlocked` against all phone/messages nodes)

#### [MODIFY] [s07_phone_messages_thread.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/screens/s07_phone_messages_thread.dart)
- Watch `unlockedNodesProvider(device: 'phone', app: 'messages', threadId: widget.threadId)` → render chat bubbles
- Each bubble's `onTap` calls `ref.read(gameControllerProvider.notifier).viewNode(node.nodeId)` → fires `on_view_effects` → unlocks downstream content
- Tappable pin-to-board phrases: parse `content` for `[pin:label]` markup (or handle via the existing `pin_to_board` effect, which already fires in `viewNode`)
- Typing-indicator animation on new incoming node: detect when `unlockedNodes` list grows while this screen is mounted → show dots → delay → append bubble
- **Critical for the Ch9 burner thread reveal**: the hidden `burner` thread_id must appear in the thread list only after `burner_traced` flag is set

#### [MODIFY] [s08_phone_gallery.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/screens/s08_phone_gallery.dart)
- Watch `unlockedNodesProvider(device: 'phone', app: 'gallery')` → render photo grid grouped by date
- Locked photos: blurred placeholders for nodes that exist but aren't unlocked
- Full-screen viewer: metadata overlay toggle, pinch/zoom, `viewNode` on open

#### [MODIFY] [s09_phone_voice_memo.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/screens/s09_phone_voice_memo.dart)
- Watch `unlockedNodesProvider(device: 'phone', app: 'voice_memo')` → render memo list
- For the Ch3 `ch3_voice_memo_stakeout` puzzle node: detect `type == 'puzzle'`, render draggable fragment puzzle using `puzzleSpecs['ch3_voice_memo_stakeout']`
- On solve: `viewNode('ch3_voice_memo_stakeout')` fires effects, sets `heard_stakeout_memo` flag

#### [MODIFY] [s11_laptop_email.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/screens/s11_laptop_email.dart)
**TODOs**: L447 (`load puzzle state`), L598 (`validate against correct answer`)
- Watch `unlockedNodesProvider(device: 'laptop', app: 'email')` → render inbox + detail
- Attachment viewer for Ch2 redacted document puzzle: load `puzzleSpecs['ch2_puzzle_redaction']` and validate input via `CipherDecodeSpec.matches()`
- On solve: `viewNode('ch2_puzzle_redaction')` → effects chain
- Ch5 signature comparison puzzle: same pattern with `puzzleSpecs['ch5_puzzle_signature']`

#### [MODIFY] [s12_laptop_browser.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/screens/s12_laptop_browser.dart)
- Watch `unlockedNodesProvider(device: 'laptop', app: 'browser')` → render history list
- Each entry tap → `viewNode(nodeId)` → fires effects (e.g., `saw_drowning_article` flag)
- Tappable pin-to-board phrases handled via existing `pin_to_board` on_view_effects

#### [MODIFY] [s10_laptop_desktop.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/screens/s10_laptop_desktop.dart)
- Locked Folder icon: watch `hasFlagProvider('unlocked_reid_folder')` to toggle from inert → active
- Double-tap interaction pattern (distinct from phone single-tap, per design.md §10)

---

### Phase 3 — Wire Device-Specific Screens (Watch, Dashcam, Notebook)

---

#### [MODIFY] [s14_smartwatch_gps.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/screens/s14_smartwatch_gps.dart)
- Watch `unlockedNodesProvider(device: 'watch', app: 'gps')` → render pins on the illustrated map
- Each pin's `onTap` → `viewNode(nodeId)` → effects fire
- Ch3 heart-rate-spike pin: distinct visual for flagged nodes (already in design, just gate on story data)
- **Ch10 surprise pin (`ch10_withheld_pin`)**: this pin must NOT appear as a locked placeholder — it materializes only after `ch9_complete` + `got_ellen_tip` flags are set. This is the one deliberate exception to the "show scope even when locked" principle.

#### [MODIFY] [s15_smartwatch_biometric.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/screens/s15_smartwatch_biometric.dart)
**TODO**: L19 (`load real biometric data`)
- Convert → `ConsumerStatefulWidget`
- Watch `unlockedNodesProvider(device: 'watch', app: 'gps')` to build spike data from actual nodes
- Each spike maps to a GPS node via `nodeId`; tapping cross-references the corresponding map pin
- Tab-switch between GPS Map and Biometric Graph: shared device context, no push/pop animation

#### [MODIFY] [s16_dashcam_player.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/screens/s16_dashcam_player.dart)
- Watch `unlockedNodesProvider(device: 'dashcam')` → render session list
- Session lock/unlock state driven by story flags
- Ch6 pivotal session (`ch6_dashcam_day3`): flagged visual once `has_dashcam_timestamp` is known
- Recovered footage (Ch6 puzzle completion) → full-screen cutscene takeover on solve

#### [MODIFY] [s17_notebook_viewer.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/screens/s17_notebook_viewer.dart)
**TODO**: L22 (`load decode state`)
- Convert → `ConsumerStatefulWidget`
- Watch `hasFlagProvider('decoded_page1')`, `hasFlagProvider('decoded_page2')`, etc. to determine which pages show pre-decode vs. post-decode text
- "Decode" button availability gated on `hasFlagProvider('ch7_started')` (decode key discovered elsewhere, Ch7)
- Page swipe interaction (horizontal, book-like — already implemented in mock)

#### [MODIFY] [s18_notebook_decode.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/screens/s18_notebook_decode.dart)
**TODO**: L23 (`load cipher state + correct mappings`)
- Convert → `ConsumerStatefulWidget`
- Load puzzle spec: `puzzleSpecs['ch7_decode_page1']` and `puzzleSpecs['ch7_puzzle_locked_folder']`
- On solve: `viewNode('ch7_decode_page1')` → sets `decoded_page1` → unlocks page 2 decode
- Key-building area persists via `hintTiersUsedPerPuzzle` in save data (the key IS the puzzle state)

---

### Phase 4 — Wire Game-Flow Screens (Dialogue, Chapters, Cutscenes)

---

#### [MODIFY] [s20_dialogue_choice.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/screens/s20_dialogue_choice.dart)
**TODOs**: L25 (`load dialogue tree`), L81 (`record choice flag`)
- Convert → `ConsumerStatefulWidget`
- Accept `dialogueNodeId` as a constructor/route parameter
- Build a `DialogueScene` data model that can be loaded from story JSON `choice` type nodes
- On choice selection: `ref.read(gameControllerProvider.notifier).chooseDialogue(nodeId, optionId)` — this already calls `viewNode` internally, firing all effects
- Multiple dialogue scenes: Ch4 Ray Holt confrontation, Ch10 Jess conversation, Ch10 Ellen Grant confrontation

#### [MODIFY] [s22_chapter_transition.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/screens/s22_chapter_transition.dart)
**TODO**: L11 (`receive chapterNumber, timeLabel, chapterTitle as params`)
- Accept `chapter`, `timeLabel`, `title` as route parameters
- On dismiss: navigate to `/hub` where newly-unlocked devices are immediately visible
- Build a `ChapterTransitionData` map keyed by chapter number with the time labels from [gameplay_design.md](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/docs/gameplay_design.md)

#### [MODIFY] [app_router.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/core/app_router.dart)
- Add route parameters to `/dialogue/:nodeId`, `/chapter/:chapterNumber`, `/endgame/epilogue/:ending`
- Add a `GoRouter.redirect` guard: if no save exists and route ≠ `/` or `/cutscene`, redirect to `/`
- Add `RouteObserver` integration: on every navigation, call `gameController.recordScreen(route)` for autosave

---

### Phase 5 — Endgame System (Group 7)

> **This is the most complex new logic.** It requires a new `EndingResolver` class and wiring two screens to it.

---

#### [NEW] [ending_resolver.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/core/state/ending_resolver.dart)
- Pure function: takes `Set<String> includedEvidenceIds` + `Set<String> flags` → returns `'a'` | `'b'` | `'c'`
- Logic:
  - If `sam_father` AND `sam_complicit` are EXCLUDED → Ending C eligible
  - If ALL Ray evidence + ALL Ellen evidence included, AND Sam evidence included → Ending A
  - If Ray evidence partially excluded OR Sam evidence excluded → Ending B
  - Ending C fires only if the player specifically excludes the `sam_father` remediation document (the "Too Close" hidden ending)
- Unit test for all three paths

#### [MODIFY] [s24_endgame_curation.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/screens/s24_endgame_curation.dart)
**TODOs**: L22 (`load evidence items`), L131 (`lock selections, proceed`)
- Convert → `ConsumerStatefulWidget`
- Evidence items: filter `saveRow.boardPins` to build the curation list (only pins the player has actually discovered appear — not all 10 possible items)
- Group by implicated party (already structured in the mock data)
- "Submit" action: lock selections, call `viewNode('ch10_curation')`, determine ending via `EndingResolver`, navigate to `/dialogue/ch10_confront_ellen`, then on dialogue completion → `/endgame/epilogue/:ending`

#### [MODIFY] [s25_ending_epilogue.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/screens/s25_ending_epilogue.dart)
**TODO**: L11 (`receive which ending as parameter`)
- Accept `ending` from route parameter (already has constructor parameter, just needs route wiring)
- On completion: `viewNode('ch10_ending_$ending')` to set `ending_X_reached` + `ch10_complete` flags
- Navigate to end screen → Main Menu with "Play Again" option

#### [MODIFY] [s26_settings.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/screens/s26_settings.dart)
**TODOs**: L16 (`load from preferences`), L149 (`chapter select`), L193 (`clear Isar save`)
- Convert → `ConsumerStatefulWidget`
- Text size: persist via `SharedPreferences` (add dependency), expose as a Riverpod provider, wrap `MaterialApp` in a `MediaQuery` with scaled text factor
- "Erase Save Data": call `gameController.newGame()` with confirmation dialog
- Chapter select: out of scope for MVP (add a disabled menu item with "Coming soon" label)

---

### Phase 6 — Chapter Flow Orchestration

> The screens exist. The engine exists. But there's no **conductor** that triggers chapter transitions, cutscenes, and dialogue scenes at the right moments. This phase adds that layer.

---

#### [NEW] [chapter_flow_controller.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/core/state/chapter_flow_controller.dart)
A Riverpod provider that watches key flags and triggers navigation events:

```
Flag Watched               → Action
ch1_started                → show chapter 1 title card (already handled by cutscene flow)
ch2_started                → navigate to chapter 2 title card
ch3_started..ch10_started  → navigate to chapter N title card
ch7_complete               → trigger Ch7 personal cutscene (s20 dialogue, then hub)
ch8_complete               → trigger Ch8 board reorg animation
ch9_complete + got_ellen_tip → trigger Ch9→Ch10 transition
ch10_curation_ready        → navigate to endgame curation (s24)
ch10_confrontation_done    → navigate to epilogue (s25)
```

- Uses `ref.listen` on flag providers, not `ref.watch` — so it fires navigation side-effects without rebuilding the whole tree
- Respects `lastActiveScreen` for resume: if app restarts mid-chapter, the flow controller re-evaluates flags and doesn't re-trigger already-seen transitions

#### [MODIFY] [game_controller.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/core/state/game_controller.dart)
- Add `curateEvidence(Set<String> includedIds)` method: stores the curation selection in the save row (new field on `GameSave`)
- Add a `dialogueChoicesMade` accessor that returns `Map<String, String>` for the ending resolver to read

#### [MODIFY] [game_save.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/core/persistence/game_save.dart)
- Add `List<String> curatedEvidenceIds = []` field for the Ch10 evidence curation selection
- Run `build_runner` to regenerate `.g.dart`

---

### Phase 7 — Audio Integration

> **Not a launch blocker**, but required for the full experience per [TRD.md](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/docs/TRD.md) §1.

---

#### [MODIFY] [pubspec.yaml](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/pubspec.yaml)
- Add `just_audio: ^0.9.40` dependency

#### [NEW] [lib/core/audio/audio_controller.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/core/audio/audio_controller.dart)
- Riverpod `keepAlive` provider wrapping `just_audio.AudioPlayer`
- Methods: `playNotificationChime()`, `playAmbient(String track)`, `playVoiceMemo(String memoId)`, `stopAll()`
- Voice memo scrub support: expose `seek(Duration)` and `position` stream for waveform scrubber

#### [NEW] [assets/audio/](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/assets/audio/)
- Directory for: `notification_chime.mp3`, `ambient_dark.mp3`, `ending_a.mp3`, `ending_b.mp3`, `ending_c.mp3`, voice memo clips
- **Placeholder files are acceptable for MVP** — the system should be wired even if final audio assets come later

#### Screen integrations:
- `s09_phone_voice_memo.dart`: wire real audio playback + waveform scrub via `audioController.playVoiceMemo()`
- `s21_notification_demo.dart` + `main.dart` banner: play chime on notification arrival
- `s25_ending_epilogue.dart`: play ending-specific ambient track
- `s02_opening_cutscene.dart`: play ambient track during cutscene

---

### Phase 8 — Accessibility & Settings Persistence

---

#### [MODIFY] [pubspec.yaml](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/pubspec.yaml)
- Add `shared_preferences: ^2.3.0`

#### [NEW] [lib/core/state/settings_provider.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/core/state/settings_provider.dart)
- Riverpod provider exposing `textScaleFactor`, `musicVolume`, `sfxVolume`
- Persisted via `SharedPreferences`

#### [MODIFY] [main.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/main.dart)
- Wrap `MaterialApp.router` in a `MediaQuery` override that reads `settingsProvider.textScaleFactor`
- Add screen-reader semantic labels to the fake-OS chrome elements (status bar, notification banner)

#### [MODIFY] [s26_settings.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/screens/s26_settings.dart)
- Read/write `settingsProvider` for all controls (sliders, toggles)

---

## Verification Plan

### Automated Tests

Run after every phase:

```bash
cd unit114_flutter
flutter test                                          # all 47+ existing tests
flutter test test/story_data_validation_test.dart      # referential integrity across all 10 chapters
```

New tests to add per phase:

| Phase | New Test File | Coverage |
|---|---|---|
| 5 | `test/ending_resolver_test.dart` | All 3 ending paths, edge cases (empty curation, all-included, Sam-excluded) |
| 6 | `test/chapter_flow_test.dart` | Flag-to-navigation mapping, resume-from-save correctness |
| 7 | `test/audio_controller_test.dart` | Play/stop/seek, graceful failure on missing assets |

### Manual Verification

After all phases:

1. **Full playthrough**: New Game → Ch1 unlock → navigate all 5 devices → solve all 7 puzzles → reach all 3 endings via 3 separate playthroughs
2. **Kill-app resilience matrix**: Force-quit at these exact points and verify resume:
   - Mid-puzzle (Ch2 redaction input half-typed)
   - Mid-dialogue (Ch4 Ray confrontation, choices visible)
   - Mid-notification (banner on screen, untapped)
   - Mid-cutscene (Ch7 personal beat)
   - Mid-curation (Ch10, some evidence toggled, not submitted)
3. **Evidence board stress**: Accumulate 40+ pins, verify no frame drops during pan/zoom/drag
4. **Chapter transition continuity**: Verify each `chN_complete` → `ch(N+1)_started` transition fires exactly once and the title card shows the correct time label

---

## Open Questions

> [!IMPORTANT]
> **Dialogue content authoring**: The [s20_dialogue_choice.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/screens/s20_dialogue_choice.dart) currently has one hardcoded dialogue scene (Ray Holt confrontation). The game requires at minimum **3 dialogue scenes** (Ch4 Ray, Ch10 Jess, Ch10 Ellen Grant). Should these be:
> - **(a)** Authored as JSON in the story data files (new `choice` type nodes with a `dialogue_lines` payload) — more flexible, writers can edit without code changes
> - **(b)** Kept as Dart const maps in a dedicated `lib/data/dialogue_scenes.dart` file — simpler, no schema extension needed
>
> Recommendation: Option (b) for MVP speed, with a note to migrate to (a) post-launch.

> [!IMPORTANT]
> **Audio assets**: The TRD specifies `just_audio` for voice memos, ambient SFX, and notification sounds. Do you have audio files ready, or should I:
> - **(a)** Wire the full audio system with placeholder silent files (ready for asset drop-in later)
> - **(b)** Skip audio entirely for now and ship a silent MVP
>
> Recommendation: Option (a) — the system should be wired even if final audio comes later.

> [!WARNING]
> **Cutscene frame assets**: The opening cutscene ([s02](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/screens/s02_opening_cutscene.dart)) and all story cutscenes use gradient/icon placeholders, not illustrated frames. This is a **visual quality issue**, not a functionality blocker. The cutscene player itself works correctly. Consider commissioning illustration assets in parallel with code work.

> [!NOTE]
> **Chapter select in Settings**: [design.md §26](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/docs/design.md) mentions a "restart from chapter select" option. This would require a `jumpToChapter(int)` method on `GameController` that resets state to a known-good snapshot for each chapter boundary. This is **deferred** — the Settings screen will show it as disabled for MVP.

---

## Execution Order & Estimated Effort

| Phase | Description | Estimated Effort | Dependencies |
|---|---|---|---|
| **1** | Wire core navigation (Menu, Hub, Lock, Home, Cutscene) | ~4 hours | None |
| **2** | Wire content screens (Messages, Gallery, Voice Memo, Email, Browser, Desktop) | ~6 hours | Phase 1 |
| **3** | Wire device screens (GPS, Biometric, Dashcam, Notebook, Decode) | ~4 hours | Phase 1 |
| **4** | Wire game-flow screens (Dialogue, Chapter, Router) | ~3 hours | Phases 2–3 |
| **5** | Endgame system (Resolver, Curation, Epilogue, Settings) | ~4 hours | Phase 4 |
| **6** | Chapter flow orchestrator | ~3 hours | Phases 4–5 |
| **7** | Audio integration | ~2 hours | Phase 1 (parallel-safe) |
| **8** | Accessibility & settings persistence | ~1 hour | Phase 7 |

**Total estimated**: ~27 hours of focused implementation.

Phases 1–6 are sequential (each builds on the last). Phase 7 can run in parallel with Phases 2–6. Phase 8 depends on Phase 7.

---

> [!TIP]
> **Resume point if session ends**: Start with Phase 1, specifically [s01_main_menu.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/screens/s01_main_menu.dart) → [s03_device_hub.dart](file:///Users/kanishk_pandey/Desktop/Design%2026%20UI%20Screens/unit114_flutter/lib/screens/s03_device_hub.dart). Once these two screens read real state, the entire game loop becomes testable.
