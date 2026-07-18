# TRD.md — Unit 114
### Technical Requirements Document

---

## 1. Tech Stack

| Layer | Choice | Reason |
|---|---|---|
| Framework | **Flutter** | Single codebase iOS/Android; strongest fit for custom fake-OS UI mimicry and tight animation control (typing indicators, unlock gestures, notification banners) |
| State management | **Riverpod** | Predictable, testable state; scales well with the multi-device/multi-flag system this game needs |
| Local persistence | **Isar** | Fast local NoSQL DB, good fit for save-state (unlocked devices, read flags, board layout, chapter progress) |
| Audio | **just_audio** | Voice memos, ambient SFX, notification sounds |
| Backend (optional, post-MVP) | **Supabase** | Only needed if episodic/expansion content is delivered remotely; MVP ships fully offline |
| Story content format | **JSON node graph** (custom schema, detailed below) | Decouples narrative content from code so writing/editing story doesn't require touching Dart |

---

## 2. Architecture Overview

```
lib/
  main.dart
  core/
    state/            -> Riverpod providers (game state, flags, unlocks)
    persistence/       -> Isar schemas + repository layer
    story_engine/       -> JSON graph loader, node resolver, condition evaluator
    audio/
  features/
    device_hub/
    phone/
      lock_screen/
      home_screen/
      messages_app/
      gallery_app/
      voice_memo_app/
    laptop/
      desktop/
      email_client/
      browser_sim/
      video_editor_sim/
    smartwatch/
      gps_map/
      biometric_graph/
    dashcam/
      video_player/
      timestamp_scrubber/
    notebook/
      page_viewer/
      decode_overlay/
    evidence_board/
    puzzles/
      photo_metadata/
      audio_reconstruction/
      timeline_sort/
      cipher_decode/
    dialogue/
      choice_tree_renderer/
    endgame/
      evidence_curation/
      ending_renderer/
  shared_widgets/
    fake_os_chrome/     -> status bar, notification banner, lock pattern
    zoomable_image/
    draggable_pin/
  assets/
    story_data/          -> JSON files per chapter
    audio/
    images/
```

---

## 3. Story Engine — Data Model

The narrative is authored as a **node graph**, not hardcoded strings. Each node is one of: `message`, `document`, `photo`, `audio`, `puzzle`, `choice`, `cutscene`, `board_update`.

```json
{
  "node_id": "ch2_ray_thread_msg_04",
  "type": "message",
  "device": "phone",
  "app": "messages",
  "thread_id": "ray_holt",
  "sender": "ray_holt",
  "content": "Don't come by the diner again. Please.",
  "unlock_condition": {
    "requires_flags": ["ch2_started"],
    "requires_nodes_viewed": ["ch2_ray_thread_msg_03"]
  },
  "on_view_effects": {
    "set_flags": ["ray_holt_evasive"],
    "pin_to_board": {
      "label": "Ray Holt — evasive re: diner visits",
      "connects_to": ["node_ray_holt_profile"]
    },
    "unlock_nodes": ["ch2_dashcam_clip_02"]
  }
}
```

**Design rationale:** every node can declare what it unlocks and what flags it sets. This lets writers add/edit content and cross-references without touching game logic, and lets the engine enforce the triangulation requirement (PRD 5.4) structurally — a puzzle node's `unlock_condition` can require flags from multiple different devices.

---

## 4. Save State Schema (Isar)

```
GameSave
  - currentChapter: int
  - unlockedDevices: List<String>
  - viewedNodeIds: List<String>
  - setFlags: List<String>
  - boardPins: List<BoardPin>
  - boardConnections: List<BoardConnection>
  - dialogueChoicesMade: Map<String, String>  // choiceNodeId -> selectedOptionId
  - hintTiersUsedPerPuzzle: Map<String, int>
  - lastActiveScreen: String   // for exact mid-chapter resume
```

Autosave triggers: on every node view, every puzzle interaction, every screen navigation. This game must never lose progress on an interrupted session (see PRD 5.6 and audience play pattern in PRD Section 2).

---

## 5. Puzzle System — Technical Requirements

Each puzzle type is a self-contained widget implementing a shared interface:

```dart
abstract class PuzzleWidget {
  bool get isSolved;
  int get hintTierUsed;
  void requestHint();
  void onSolved(); // triggers node_id's on_view_effects
}
```

- **Photo/metadata inspection:** pinch-zoom + a data overlay toggle revealing EXIF-style fields; solution = player taps the correct field/value.
- **Audio reconstruction:** waveform fragments as draggable chips; solved when chip order matches target order.
- **Timeline/chronological sort:** drag-and-drop list of timestamped items (photos, GPS pings, messages) into correct order; cross-device by design — some items come from smartwatch, some from dashcam, some from messages.
- **Cipher/shorthand decode:** substitution-cipher-style input where the key is discovered in a different device (e.g., laptop browser history reveals the shorthand key used in the physical notebook).

Hint system: each puzzle widget exposes `requestHint()`, incrementing `hintTierUsed`, which the story engine can react to (e.g., after tier 2, dim/circle the relevant board pin as a nudge).

---

## 6. Live Messaging / Notification System

- Implemented via local scheduled notifications (not push-server-dependent for MVP, since the game is meant to be fully offline-playable) — triggered by story-engine flags reaching certain states, with a randomized delay window (per PRD's "feels alive" requirement) rather than instant delivery.
- Notification banner is a custom overlay widget (`fake_os_chrome/notification_banner.dart`) rendered above whatever screen is currently active, matching real OS notification behavior (tap to open relevant app, swipe to dismiss without opening).

---

## 7. Evidence Board — Technical Requirements

- Canvas-based (custom `CustomPainter` for connection strings) with draggable pin widgets.
- Pins and connections are part of save state (Section 4) — must persist exact positions across sessions, not just existence.
- Story-triggered "reorganize" events (per `gameplay_design.md`) animate pins to new positions over ~1.5s using implicit animation, not an instant snap — this is a key emotional beat and must not feel like a glitch.

---

## 8. Testing Strategy

- **Unit tests:** story engine node resolution, flag/condition logic, save/load round-trip.
- **Widget tests:** each puzzle type in isolation (solved/unsolved/hint states).
- **Playtesting pass (manual, pre-launch):** full playthrough by 8-10 external testers per PRD Section 9 risk (puzzle difficulty), tracking hint-tier usage per puzzle against the PRD 6 success metric threshold (>60% hitting tier 3 = revise).
- **Regression on save/resume:** explicit test matrix for "kill app mid-puzzle, mid-cutscene, mid-notification" states, since this genre's real-world play pattern guarantees frequent interruption.

---

## 9. Performance Requirements

- Cold start to lock-screen-interactive: under 3 seconds on a 3-year-old mid-range device.
- Video (dashcam) and audio (voice memo) assets: streamed from local bundle, not fully decoded into memory at once — device content can accumulate significantly across 9 chapters.
- Evidence board must remain performant with 40+ pins/connections without frame drops (canvas redraw scoping, not full-canvas repaint on every drag).

---

## 10. Third-Party Dependencies (indicative, confirm versions at implementation time)

- `riverpod`, `isar`, `just_audio`, `flutter_local_notifications`, a canvas/drawing package for the evidence board (or custom `CustomPainter`), a rich-text/markdown renderer for document nodes (laptop email/article content).

---

## 11. Out of Scope for TRD (Deferred)

- Multiplayer/social infra — not applicable (see PRD Non-Goals).
- Remote content delivery (Supabase) — deferred until an episodic expansion is greenlit post-launch.
- Analytics/telemetry pipeline — needed for PRD Section 6 metrics in production but not required for MVP vertical slice; local-only debug logging is sufficient until then.
