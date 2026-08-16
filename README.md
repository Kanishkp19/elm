# Unit 114 — Multi-Device Mystery Thriller

> **A narrative investigation game built in Flutter.** The player purchases an abandoned storage unit at auction and discovers it belonged to missing investigator **Jess Cole**. Inside are five recovered devices — her smartphone, laptop, smartwatch, dashcam SD card, and handwritten notebook. Triangulate evidence across all five devices to unravel a 20-year-old cover-up in Millhaven while receiving live texts from an impossible number.

---

## 📂 Repository Structure

```
├── DOCS/                        # Core design & architecture specifications
│   ├── README.md                # Project documentation overview
│   ├── PRD.md                   # Product requirements & game vision
│   ├── TRD.md                   # Technical requirements & data architecture
│   ├── story.md                 # Complete narrative canon & character arcs
│   ├── gameplay_design.md       # Mechanics, pacing, & chapter progression
│   └── design.md                # Screen-by-screen UX/UI specification (26 screens)
├── unit114_flutter/             # Flutter production application
│   ├── assets/story_data/       # JSON story graph chapters (Ch01–Ch10)
│   ├── lib/
│   │   ├── core/                # Engine, persistence, state, puzzles, notifications
│   │   ├── screens/             # 26 UI screen widgets (s01–s26)
│   │   ├── theme/               # Device & app design system themes
│   │   └── widgets/             # Reusable UI, cinematic overlays, & puzzles
│   └── test/                    # 9 automated test suites (52 passing tests)
├── chapters_3_10_content.md     # Narrative script and content data
├── gap.md                       # Implementation gap analysis & wiring map
└── play.md                      # Complete puzzle walkthrough & ending guide
```

---

## 🎮 Key Features & Systems

- **All 10 Story Chapters Implemented**: Authored JSON datasets (`chapter_01.json` – `chapter_10.json`) driving nodes, unlocked messages, photos, audio memos, documents, and video clips.
- **26 Interactive Screens**: Simulating 5 distinct devices and native apps:
  - **Phone**: Lock screen (`0417` passcode), Home screen, Messages threads, Photo gallery, Voice memos.
  - **Laptop**: Desktop OS, Encrypted email client, Browser, Video playback & editing.
  - **Smartwatch**: Interactive GPS route maps, Biometric heart rate spike tracking.
  - **Dashcam**: Timestamp-repaired night surveillance footage.
  - **Notebook**: Handwritten journal viewer, Cipher decryption tool.
  - **Evidence Board**: Freeform pin dragging, yarn connectors, and 1.5s animated story-triggered board reorganizations.
- **7 Puzzle Types (`PuzzleSpec`)**: Passcodes, redacted billing codes, voice memo audio filters, signature metadata inspection, timestamp repair, notebook ciphers, and timeline reordering.
- **Dynamic In-App Notifications**: Background queue with randomized 2–6s delays, banner overlay, and deep-link routing.
- **3 Branching Endings (`EndingResolver`)**:
  - **Ending A (Expose Reid)**: Justice served through town hall evidence submission.
  - **Ending B (Protect Fenn)**: Sealed pact protecting the diner owner.
  - **Ending C (The Cover-up)**: Ambiguous resolution leaving truth buried.
- **State & Persistence**: Built with **Riverpod 2** and **Isar NoSQL** for instantaneous auto-saving and full offline playability.

---

## 🚀 Running the Project

### Prerequisites
- Flutter SDK `3.10.x` or higher
- Dart SDK `3.0.x` or higher

### Commands

```bash
# Navigate to the Flutter app directory
cd unit114_flutter

# Install dependencies
flutter pub get

# Run the full automated test suite (52 tests across 9 suites)
flutter test

# Run the game on your connected device or simulator
flutter run
```

---

## 🧪 Test Suite Summary

All core systems and narrative graphs are verified with automated tests:

- `test/story_engine_test.dart` — Graph evaluation, requirements, and effects
- `test/persistence_test.dart` — Isar schema serialization and save repository
- `test/game_controller_test.dart` — State mutations, unlocks, and action handlers
- `test/story_data_validation_test.dart` — Cross-chapter graph integrity for all 10 chapters
- `test/evidence_board_test.dart` — Pin coordinates and animated board reorganization
- `test/puzzle_test.dart` — Hint tier progression, validation, and on-solve effects
- `test/notification_test.dart` — Notification queue, delays, and deep-link routing
- `test/ending_resolver_test.dart` — Ending A/B/C condition resolution, priority, and fallback
- `test/widget_test.dart` — App bootstrapping and widget smoke tests