# gameplay_design.md — Unit 114
### How the Story Becomes Gameplay

This document maps `story.md`'s five acts onto ten playable chapters: what the player does, solves, watches, and decides, chapter by chapter. Screen-level detail (layout, content, interaction) lives in `design.md` — this document is about pacing, mechanics, and story beats.

---

## STRUCTURE PRINCIPLE

Every chapter follows the same shape: **new device or app unlocks → clues gathered → a puzzle blocks progress → the puzzle's solution requires evidence from a different device than the one you're currently in → chapter ends on an unresolved beat.** This is the triangulation requirement from `PRD.md` 5.4, made concrete per-chapter below.

---

## CHAPTER BREAKDOWN

### Chapter 1 — The Unit
- **Devices unlocked:** phone (partial: lock screen + Messages app only).
- **Opening cutscene:** wordless. Auction hall, gavel, a storage unit door rolling up on a plastic tote and a duffel bag. Sam kneels, unzips the bag. Cut to black on the phone screen lighting up in Sam's hand.
- **First puzzle:** passcode lock. Solution is in a photo inside the tote (a printed photo with a date written on the back) — first-ever example of the "answer's not where you're looking" rule this game runs on.
- **Live-message beat:** three days after chapter start (in-fiction time, communicated via a title card, not real wait time), a text arrives from Jess Cole's number: *"You shouldn't have opened that unit. But since you did — keep going. Start with the hospital records."* Player has no laptop yet — can't act on this immediately, which is the hook into Chapter 2.
- **Ends on:** Sam staring at the message, laptop still zipped in its sleeve, unopened.

### Chapter 2 — Two Screens
- **Devices unlocked:** laptop (desktop + email client only).
- **Gameplay:** browsing Jess's inbox — hospital records requests, half-written pitches to editors, and one thread with a source she calls "R." Cross-referencing a phone number in an email against a saved contact in the phone's Messages app (already unlocked in Ch.1) is the chapter's first real triangulation moment.
- **Puzzle:** a partially redacted PDF attachment (hospital billing summary) requires matching redacted codes against a legend found in a *different* email — a look-in-two-places puzzle, not solvable from one screen alone.
- **Cutscene:** none — this chapter is deliberately quiet, letting the player sit with dry procedural documents before the game escalates, per the pacing table below.
- **Ends on:** the contact "R." resolves to a name — **Ray Holt** — with no context yet for who that is.

### Chapter 3 — The Diner
- **Devices unlocked:** smartwatch (GPS map only).
- **Gameplay:** the GPS trail shows Jess's movements over her last two weeks. Four separate nights, she parked outside the same building for hours: Ray Holt's diner. Player taps each GPS ping to reveal a timestamp, cross-referenced against the phone's Messages timestamps from Ch.1 to establish she was watching, not visiting.
- **Puzzle:** a heart-rate spike is flagged on the GPS map at one specific timestamp with no message or photo attached to explain it — the game deliberately leaves this unresolved until Chapter 7, planting a hook the player will remember.
- **Cutscene:** short, in-person — Sam visits the diner for an unrelated reason (buying coffee) and sees Ray Holt for the first time on-screen, ordinary and friendly. Dramatic irony beat: player knows he's being watched by Jess; he doesn't know Sam is now watching too.
- **Ends on:** Sam recognizing Ray from a photo in Jess's files, mid-transaction, and freezing.

### Chapter 4 — What the Water Knows
- **Devices unlocked:** laptop (browser history + article draft folder added).
- **Gameplay:** Jess's browser history reveals a pattern of searches ("canal runoff illness," "paper mill drum disposal 1990s") and her unfinished article draft names a cluster of illness cases on "the Low Row." Player highlights passages in the draft to auto-pin them to the evidence board.
- **Puzzle:** a video file in the article-draft folder won't open — corrupted — foreshadowing the dashcam footage that unlocks properly in Chapter 6.
- **Cutscene:** archival-style — a rendered "20 years ago" flashback of Danny Marsh's disappearance as the town told it: local news footage of the search, a memorial service. Establishes the "official story" the player will spend the rest of the game dismantling.
- **Ends on:** Jess's draft, mid-sentence: *"What actually happened to Danny Marsh depends entirely on who you ask, and I think I finally know why—"* — cut off, unfinished.

### Chapter 5 — Ray Holt Isn't Real
- **Devices unlocked:** laptop (email client — medical records sub-thread).
- **Gameplay:** a records-request reply includes Ray Holt's intake paperwork. His listed birth date doesn't match any birth certificate on file in the county (cross-referenced against a public-records search visible in his browser history from Ch.4).
- **Puzzle:** matching Ray Holt's intake handwriting sample against a signature elsewhere in the files (visual comparison puzzle — spot the differences between two signature images).
- **Cutscene:** none — chapter is puzzle-dense, deliberately picking up pace after Ch.4's slower flashback beat (see pacing table).
- **Ends on:** confirmed — Ray Holt is an assumed identity. Suspect board updates: Ray Holt node splits visually into two overlapping profiles, "Ray Holt" and "???", strings still tangled.

### Chapter 6 — The Dashcam
- **Devices unlocked:** dashcam SD card (full).
- **Gameplay:** scrubbing through dashcam footage (fast-forward/rewind mechanic) across multiple parked sessions outside the diner, looking for the moment something changes.
- **Puzzle:** the corrupted video file from Ch.4 turns out to be recoverable using a timestamp from the dashcam's metadata as a repair key — the game's first "three-device" puzzle (laptop file + dashcam timestamp + phone message confirming the date).
- **Cutscene:** the recovered footage plays as a full cutscene — Jess getting out of her car and approaching Ray Holt directly, a tense exchange, and then nothing: the recording cuts off exactly like the corrupted file did, at the exact same timestamp as Ch.3's unexplained heart-rate spike.
- **Ends on:** the two mysteries (why did the heart-rate spike, why is the footage cut) collapse into one moment — the night Jess disappeared.

### Chapter 7 — The Old Report
- **Devices unlocked:** laptop (a locked folder, keyed via the notebook — see below).
- **Devices unlocked:** notebook (introduced this chapter).
- **Gameplay:** the notebook's shorthand is illegible until the player finds a decode key hidden in a scanned document inside the laptop's locked folder (unlocked using a code derived from Ch.5's signature comparison). Once decoded, notebook pages reveal Jess had identified a name on a 20-year-old incident report: a Grant family signature.
- **Puzzle:** the decode overlay itself — a substitution cipher where the player builds the alphabet key by matching decoded fragments the game already revealed against their shorthand equivalents, then applies it to the remaining un-decoded pages.
- **Cutscene:** a personal, non-story-critical beat — Sam finds a name in an old maintenance report and recognizes their own late parent's signature on a document from the same year. No dialogue, just Sam sitting with the file for a long beat. This is the emotional turn of the game (per `story.md`'s "Sam's own thread").
- **Ends on:** Sam's own family now implicated, unresolved.

### Chapter 8 — Twenty Years
- **Devices unlocked:** none new — this is a synthesis chapter, revisiting all five devices.
- **Gameplay:** a guided but non-linear "case review" sequence — the game prompts the player to revisit specific earlier nodes across all devices in a new light (e.g., re-reading Ch.2's email thread now that "R." is confirmed to be Danny Marsh). This deliberately rewards players who remember earlier content, and lets returning players catch up if they don't.
- **Puzzle:** the central "everything connects" puzzle — assembling a full timeline that requires at least one item from all five devices, unlocking the true sequence of Danny's disappearance and the Grant family cover-up.
- **Cutscene:** the "official story" flashback from Ch.4 replays, re-cut with new footage/audio the player has since unlocked, showing what actually happened at the canal — the game's structural mind-bend, literally re-showing an earlier cutscene with the missing pieces restored.
- **Ends on:** full picture assembled. Suspect board undergoes its major reorganization animation (per `TRD.md` Section 7).

### Chapter 9 — Who's Been Texting You
- **Devices unlocked:** phone (a second, hidden thread revealed).
- **Gameplay:** tracing the "Jess" texts to their actual origin — a burner number tied to a prepaid card purchased at the diner. This re-contextualizes every message received since Chapter 1.
- **Centerpiece cutscene:** a real-time exchange, full-screen, no UI chrome — the player, now certain they're texting Jess, instead gets a reply that reveals it's been Ray/Danny the whole time, holding Jess's old phone, steering the investigation away from himself out of fear, not malice.
- **No traditional puzzle this chapter** — deliberate pacing choice, letting the twist land without gameplay friction immediately after it.
- **Ends on:** the real question the finale must answer — where is Jess, actually?

### Chapter 10 — Unit 114 (Finale)
- **Devices unlocked:** smartwatch (one final, previously-unlogged GPS ping, deliberately withheld until now).
- **Gameplay:** the evidence-curation mechanic (per `PRD.md` 5.5 and `TRD.md` Section 5) — player selects which evidence to include in a final case file. This is not a puzzle but a judgment call with consequences.
- **Cutscene:** Sam finds Jess, alive, hiding behind the mill. A real conversation scene, player-selected dialogue responses.
- **Confrontation cutscene:** Ellen Grant, branching based on curated evidence and prior flags (including the Ch.4 "push vs. easy" choice with Ray Holt, tracked since Chapter 3).
- **Branching epilogues:** Endings A/B/C per `story.md`, each a wordless montage epilogue, distinctly scored.

---

## PACING TABLE

| Chapter | Approx. Runtime | New Device | Emotional Beat |
|---|---|---|---|
| 1 | 10 min | Phone (partial) | Hook |
| 2 | 12 min | Laptop (partial) | Quiet procedural groundwork |
| 3 | 15 min | Smartwatch | First real suspicion (Ray Holt) |
| 4 | 15 min | Laptop (expanded) | Official story established |
| 5 | 12 min | Laptop (expanded) | First hard twist (Ray isn't real) |
| 6 | 18 min | Dashcam | Two mysteries collapse into one |
| 7 | 18 min | Notebook | Personal stakes (Sam's family) |
| 8 | 15 min | — (synthesis) | Full picture assembled |
| 9 | 10 min | Phone (hidden thread) | Central twist: who's texting you |
| 10 | 20 min | Smartwatch (final ping) | Player-driven finale |

**Total:** ~2.5–3 hours, single playthrough. Built for a second pass across the other two endings, since early-chapter content (Ch.2's quiet emails, Ch.3's dashboard-watching) reads differently once the twists land.

---

## HOOK & RETENTION MECHANICS

- **Live-feel notifications:** per `TRD.md` Section 6, delivered with randomized delay windows so the game feels like it's "still happening" between sessions, not a static archive waiting to be read.
- **Cross-chapter callbacks:** Ch.3's unexplained heart-rate spike isn't resolved until Ch.6 — deliberate long-tail hook to pull players through the slower Ch.4-5 stretch.
- **Second-viewing cutscene technique (Ch.8):** replaying an earlier scene with new information recontextualized is the single strongest "hook" beat in the design — flagged here as the moment most likely to generate word-of-mouth/social clips.
- **3-tier hint system:** every puzzle listed above must ship with all three tiers before the chapter is considered complete (see `TRD.md` Section 5 and `PRD.md` Section 6 churn-risk metric).
