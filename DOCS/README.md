# UNIT 114
### A Multi-Device Mystery Thriller — Project Documentation

---

## What This Is

**Unit 114** is a narrative investigation game. The player buys an abandoned storage unit at auction and discovers it belonged to a missing investigator, **Jess Cole**. Inside are five of her devices — phone, laptop, smartwatch, dashcam SD card, and a handwritten notebook. The player pieces together a 20-year-old cover-up in the town of **Millhaven**, triangulating evidence across all five devices, while receiving live text messages from a number that shouldn't exist.

Full narrative detail: see `story.md`.

---

## Documentation Map

| File | Purpose |
|---|---|
| `PRD.md` | What we're building and why — audience, features, scope, success criteria |
| `TRD.md` | How we're building it — stack, architecture, data models, systems |
| `story.md` | The complete narrative, characters, twists, endings |
| `gameplay_design.md` | How the story becomes gameplay — chapter breakdown, puzzles, cutscenes, pacing |
| `design.md` | Every screen in the game — content, layout, interaction, states |

Read in this order if you're new to the project: `PRD.md` → `story.md` → `gameplay_design.md` → `design.md` → `TRD.md`.

---

## Tech Stack (summary — full detail in TRD.md)

- **Engine/Framework:** Flutter (single codebase, iOS + Android)
- **State management:** Riverpod
- **Local persistence:** Isar
- **Story/content data:** JSON-driven node graph, decoupled from code
- **Audio:** just_audio
- **Backend (episodic content delivery, optional for MVP):** Supabase

---

## Current Project Status

**Implemented & Tested (10 Chapters, Full Game Flow)**. The complete Flutter codebase (`unit114_flutter`) is actively built and validated:
- **Story Engine & Chapters 1–10**: All 10 chapter JSON datasets authored, validated, and registered in `StoryLoader`.
- **State & Persistence**: Riverpod architecture (`GameController`, `ChapterFlowController`, `SettingsProvider`, `EndingResolver`) with Isar database autosave.
- **UI Screens (26 screens)**: Device hub, phone apps (lock screen, messages, gallery, voice memos), laptop (desktop, email, browser, video editor), smartwatch (GPS, biometrics), dashcam player, notebook (viewer & cipher decode), evidence board (drag-and-drop & animated reorg), dialogue choices, endgame evidence curation, and epilogue.
- **Puzzles & Systems**: 7 puzzle types in `PuzzleSpec`, live notification overlay queue, and multi-branch ending resolution.
- **Testing**: 52/52 automated tests passing across 9 test suites.

---

## Scope & Capabilities

- **All 10 Chapters**: End-to-end investigation narrative from auction discovery to finale.
- **7 Interactive Puzzle Types**: Passcodes, redacted codes, voice memos, photo metadata, timestamp repair, notebook ciphers, and timeline sequencing.
- **Evidence Board**: Manual pin positioning with persistence, thread connections, and dynamic story-driven board reorganizations.
- **Branching Endings**: 3 distinct narrative conclusions (Ending A: Justice Exposed, Ending B: Sealed Cover-Up, Ending C: Ambiguous Truth) calculated dynamically based on player choices and evidence curation.
