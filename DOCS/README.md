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

Pre-production — documentation and design spec phase. No code written yet. Once `design.md` is validated against a purchased UI kit (see design system note below), implementation begins with the Chapter 1 vertical slice: unlock puzzle → phone home screen → Messages app → first live notification.

---

## Design System Note

`design.md` intentionally does not specify colors, type scale, or component styling. Those come from a licensed UI kit (mobile chat/lock-screen/notification component pack) applied consistently across every screen listed in `design.md`. This keeps visual decisions in one controlled place instead of improvised per-screen.

---

## Scope for MVP (Vertical Slice)

- Chapters 1–2 only (Unit unlock → first live "Jess" text → Messages app fully functional → one laptop app functional)
- One working puzzle type (passcode/photo-metadata)
- Suspect/evidence board with manual pin + string connect
- Single ending path (endings/branching deferred to full build)

Full scope, milestones, and out-of-scope items are detailed in `PRD.md`.
