# PRD.md — Unit 114
### Product Requirements Document

---

## 1. Vision

A mobile mystery-thriller where the player solves a 20-year-old cover-up by triangulating evidence across five real, believable devices — not a single found phone. The game should feel less like "reading a story" and more like actual forensic digital archaeology: cross-referencing a GPS ping against a text timestamp against a blurry dashcam frame, and having the pieces click.

**One-line pitch:** *You bought a stranger's storage unit at auction. Now her missing case is yours to finish.*

---

## 2. Target Audience

- Primary: mobile players 16–34 who play narrative/puzzle mystery games (Duskwood, Simulacra, Sara Is Missing, An Elmwood Trail players specifically — same audience, different hook).
- Secondary: true-crime podcast/documentary audience — the "investigator sifting through evidence" fantasy is the actual draw, more than the "detective" fantasy.
- Play pattern: short sessions (10–20 min), mobile-first, likely played in bed/commute — game must tolerate frequent interruption and resuming mid-puzzle.

---

## 3. Goals

- Deliver a complete, self-contained mystery in a single release (not episodic at MVP stage — episodic is a post-launch retention lever, see Section 8).
- Make cross-device triangulation the signature mechanic — every marketing screenshot and trailer beat should sell "5 devices, 1 case," distinct from single-phone competitors.
- Achieve a completion rate (players who finish Ch.1–9) competitive with genre benchmarks (~35-40% is typical for this genre; below that signals pacing or difficulty problems).

---

## 4. Non-Goals (explicitly out of scope)

- Not a live-service game with daily quests or energy systems.
- Not multiplayer or social/competitive.
- Not open-world exploration — navigation between devices/screens is deliberately constrained and linear-with-branches, not free-roam.
- No real-money loot mechanics. If monetized, it's premium unlock or one-time episode purchase, never pay-to-progress.

---

## 5. Core Features (Functional Requirements)

### 5.1 The Five-Device System
- Player has access to a **Device Hub** screen listing all unlocked devices.
- Each device unlocks progressively — not all five are available from Chapter 1.
- Each device contains internally consistent, cross-referenced content (a date in one device must be checkable against another).
- Player must be able to freely revisit any previously unlocked device at any time (no "used up" content) — critical for the triangulation mechanic to work at all.

### 5.2 Evidence & Suspect Board
- Central visual hub where discovered clues get pinned automatically or manually.
- Player can draw connections between pinned items.
- Board must visually reorganize at major story beats (see `gameplay_design.md` Ch.6 and Ch.8) to reward progress.

### 5.3 Live Messaging System
- The mystery texter ("M."/Danny, per `story.md`) sends messages that arrive as real push-style notifications, not just inbox items — including while the player is on other screens.
- Player can reply where the story calls for a choice (branching dialogue, not free text).

### 5.4 Puzzle System
- Minimum puzzle types for MVP: photo/metadata inspection, audio reconstruction, timeline/chronological sorting, cipher/shorthand decoding.
- Every puzzle has a 3-tier hint system (nudge → narrow → near-answer).
- No puzzle should be solvable without evidence gathered from at least one other device by Act 3 onward (enforces the triangulation goal).

### 5.5 Branching Choices & Endings
- Dialogue choices tracked as flags affecting later chapter content (see `story.md` Ch.4 example: pushing vs. going easy on Ray Holt).
- Three endings (A/B/C) per `story.md`, gated by an evidence-curation mechanic at the finale, not a single dialogue choice — reduces "obvious ending picker" feel.

### 5.6 Save & Resume
- Full state persistence: unlocked devices, read/unread message states, solved puzzles, board layout, flags — must resume mid-chapter, not just at chapter boundaries.

### 5.7 Hint / Accessibility
- Hint system per 5.4.
- Text size scaling and screen-reader-compatible labeling for the fake-OS chrome (accessibility baseline, not optional).

---

## 6. Success Metrics

- **Completion rate** (starts Ch.1 → finishes any ending): target 35%+.
- **Session length**: target 12–18 min average (matches intended commute/bed play pattern).
- **Puzzle hint usage**: if >60% of players use hint tier 3 on any given puzzle, that puzzle is miscalibrated and should be revised.
- **Ending distribution**: track which of A/B/C players choose — informs whether the finale's evidence-curation mechanic is legible (a wildly skewed distribution, e.g. 90% picking one ending, suggests the choice isn't actually meaningful to players).

---

## 7. Platform & Technical Constraints (detail in TRD.md)

- iOS + Android, mobile-first, portrait orientation only.
- Offline-playable after initial content download (no requirement for constant connectivity, per genre convention — see `story.md`/`gameplay_design.md` for content structure that doesn't require live servers for the core narrative).

---

## 8. Monetization (if applicable)

- MVP: single premium purchase, full game, no IAP.
- Post-launch option: episodic follow-up cases in the same engine (different town, different devices) sold as expansions — not chapters of Unit 114 itself, since Unit 114 is designed as a complete single story per Section 3.

---

## 9. Risks

- **Puzzle difficulty miscalibration** — biggest churn risk in this genre. Mitigated by hint system + planned playtesting pass before launch (see TRD.md testing strategy).
- **UI/visual quality** — genre lives or dies on how convincing the fake-OS chrome feels. Mitigated by licensed UI kit strategy (see `design.md` and README design system note) rather than ad hoc styling.
- **Content volume** — five devices with cross-referenced content is significantly more writing/data-entry work than a single phone. Mitigated by JSON-driven story engine (TRD.md) so content can be authored independent of code.

---

## 10. Milestones

1. Documentation complete (this set of files) — done.
2. UI kit licensed, design tokens extracted, `design.md` screens validated against kit.
3. Vertical slice: Ch.1–2, one device, one puzzle type, one live-message beat.
4. Full Act 1–2 content (Chapters 1–5) with all five devices unlockable.
5. Full Act 3–5 content (Chapters 6–9), all three endings.
6. Playtesting pass, hint/difficulty tuning.
7. Launch.
