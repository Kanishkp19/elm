# CHAPTERS 3–10 — FULL CONTENT SCRIPT
### Unit 114 — Written Narrative, Puzzle Logic, and Cutscene Content

This document contains actual content for every device/screen across Chapters 3-10 — real message text, email bodies, notebook pages, dashcam scene descriptions, and puzzle solutions — written to be converted directly into `story_data/chapter_0X.json` files matching the schema in `TRD.md` §3. Tone follows `story.md`: grounded small-town dread, dry procedural detail undercut by dread, twists that recontextualize earlier "boring" content rather than arriving out of nowhere.

---

## CHAPTER 3 — THE DINER
**New device:** Smartwatch (GPS Map only)

### GPS Map — Pin Content
Six pins across two weeks, each opens a detail card:

- **Pin 1 (Day 1, 9:47 PM–11:52 PM):** parked outside Fenn's Diner, Millhaven Rd. No notes attached.
- **Pin 2 (Day 3, 9:31 PM–12:04 AM):** same location. A single logged voice-memo timestamp (links to phone Voice Memo app, item already unlocked from Ch.1 but this note wasn't visible until now — a deliberate retroactive unlock, rewarding the player for having already explored).
- **Pin 3 (Day 3, 11:58 PM):** **flagged pin** — heart rate spike, 61bpm → 134bpm over 90 seconds, no message, no note. Tapping it only shows: *"No linked content found."* This is the Ch.3 hook, unresolved until Ch.6.
- **Pin 4 (Day 6, 8:15 PM–10:40 PM):** same location.
- **Pin 5 (Day 9, 9:02 PM–1:15 AM):** same location, longest session.
- **Pin 6 (Day 11):** the canal trailhead, once, briefly — 14 minutes. No return visit logged after.

### Voice Memo (retroactively unlocked, Pin 2's linked audio)
Transcript, 47 seconds, recorded from inside a parked car, engine off, distant diner ambience:
> *"Okay. Day three. He closes at eleven, stays till almost midnight doing the till by himself every night, alone, lights half off. That's — normal, maybe. Small business owner stuff. But he checked the parking lot three times tonight before he even started counting the drawer. That's not normal. That's someone who's done this before. Checked for someone before."*

### Cutscene — The Diner, In Person
Sam visits Fenn's Diner for coffee (unrelated pretext — a genuinely mundane errand, the mundanity is the point). Ray Holt, warm, unremarkable, refills Sam's cup without being asked, makes easy small talk about the weather. As Sam leaves, they glance at a taped-up community bulletin board by the door — a faded flyer, decades old, laminated: **"MISSING: DANNY MARSH, AGE 16."** Sam's phone buzzes in their pocket — a photo Jess took of the same flyer, same faded lamination, timestamped three weeks ago. Sam looks up. Ray is watching them look at the board. He doesn't stop smiling. Scene ends there — no dialogue about it yet.

### End-of-chapter board update
New pin: "Ray Holt — Fenn's Diner (surveillance target)." New pin: "Unexplained spike — Day 3, 11:58 PM." No connection drawn yet between them and the flyer — left for the player to draw manually if they want (rewarding proactive theorizing per `design.md` cross-screen principle 5).

---

## CHAPTER 4 — WHAT THE WATER KNOWS
**New device:** Laptop (Browser Sim + Video Editor Sim added)

### Browser History — entries (reverse chronological)
1. *"paper mill runoff contamination symptoms"* — opens a static page: a public health forum thread, three posts, un-attributed, describing unexplained rashes and one leukemia case on "the three streets closest to the canal," dated eight months ago, no responses from anyone official.
2. *"Millhaven Grant family mill closure 1998"* — opens a scanned local newspaper clipping: mill closure announced as "voluntary restructuring," a photo of a young Ellen Grant (then in her twenties) shaking hands with a state official.
3. *"Danny Marsh canal drowning 2006"* (the flagged, most-clicked entry, visited eleven times) — opens the archived local news article: *"Search called off after nine days. Sheriff's office confirms accidental drowning consistent with the canal's known undertow. Memorial service Sunday."* A single named quote from the sheriff at the time, un-cited beyond "the sheriff's office," about the tragedy being "a hard reminder of how dangerous that water always was."
4. *"low row cancer cluster"* — a dead search, zero results, timestamped the same night as entry #1's forum thread.

### Article Draft (Word-processor-style document, laptop)
Excerpt, mid-draft, visibly unfinished — bracketed editorial notes still in the text (`[NEED: confirm w/ county records]`, `[cut? too speculative]`):

> *Millhaven doesn't talk about the canal. Not really. Ask anyone under forty and they'll tell you a drowning happened there once, a sad story, old news. Ask anyone who's lived on Birch or Alder or Sumner Street for more than fifteen years [NEED: confirm w/ county records] and the story gets quieter, not louder. Nobody wants to be the one who says it out loud first.*
>
> *What actually happened to Danny Marsh depends entirely on who you ask, and I think I finally know why—*

(Cuts off exactly here — the corrupted video clip referenced below is meant to be the "rest" of this thought, unrecoverable until Ch.6.)

### Video Editor Sim — Clip Bin
Four clips:
- `interview_millworker_01.mp4` — playable. Transcript (partial, first 20 seconds only, rest requires the Ch.7 notebook cross-reference to fully contextualize): an older man, unnamed on screen, says: *"We all knew Danny didn't go in that water. Some of us just got real good at not saying so."* Cuts abruptly — Jess's voice off-camera: *"Can you say that again, on the record, with your—"* clip ends.
- `bulletin_board_flyer.mp4` — playable, 8 seconds, a static shot of the same missing-person flyer from Ch.3's diner scene, held slightly too long, like she was thinking about something while filming it.
- `canal_bwalk.mp4` — playable, ambient, no dialogue, footage of the canal trailhead at dusk.
- `UNTITLED_07.mp4` — **corrupted.** Attempting playback shows a glitch-pattern placeholder and the feedback: *"File cannot be read. Recovery may require matching source metadata."* (Solution lands in Ch.6.)

### Cutscene — Archival Flashback
Rendered as old-news-footage style: a search party at the canal, twenty years ago, volunteers in orange vests, a young sheriff giving a brief statement to a single local camera crew. Ends on a freeze-frame of the memorial service — folding chairs, a photo of teenage Danny Marsh propped on an easel, a crowd, and — barely visible, at the edge of frame, unremarked upon — a teenage Ellen Grant, not crying, watching the water.

### Puzzle this chapter
None standalone — this chapter is intentionally puzzle-light (per `gameplay_design.md` pacing notes), letting dread accumulate through reading rather than mechanics.

---

## CHAPTER 5 — RAY HOLT ISN'T REAL
**New content:** Laptop Email Client — medical records sub-thread

### Email 1 — From: Millhaven County Records Office — To: Jess Cole
Subject: *RE: Records Request #4471-B*
> *Ms. Cole — per your request, please find attached the intake form on file for the individual you referenced. Note our office cannot release full medical history without patient consent per HIPAA; the attached is limited to the administrative intake sheet from his most recent physical, which is public per the county's own retention-disclosure policy for licensed food-service handlers. Let us know if you need anything further.*
> *— B. Ferris, Records Office*

**Attachment: intake_scan_004.pdf** (opens Document Viewer, Section 11a)
Visible fields: Name: **Raymond A. Holt**. DOB: **March 4, 1991**. Address: Fenn's Diner apt. above, Millhaven. Signature at bottom, handwritten.

### Puzzle — Signature/Date Cross-Reference
The player must notice the listed DOB (making Ray 35 at time of story) doesn't match a public birth-index result the player can find by returning to Ch.4's Browser Sim and searching a new available query unlocked by this email: *"Holt Millhaven county birth records."* Result: **zero matches for a Raymond Holt born in 1991 anywhere in the county.** Separately, the intake form's handwritten signature must be visually compared (pinch-zoom, spot-the-difference interaction per `design.md` §11a) against a *second* signature the player already has on file from Ch.4's newspaper clipping — a young man's handwriting sample from a 2006 missing-person composite the county published at the time, listing physical identifiers for Danny Marsh including a handwriting sample from his school records (included in the original article as a sidebar, easy to have skimmed past). The signatures match.

### Board Update
"Ray Holt" pin visually splits into two overlapping cards: "Ray Holt (public identity)" and "??? (true identity, unconfirmed)," strings still loose, not yet connected to "Danny Marsh."

---

## CHAPTER 6 — THE DASHCAM
**New device:** Dashcam SD Card (full)

### Dashcam Session List
Six sessions matching the GPS pins from Ch.3, each scrubbable at high speed by default. Five are unremarkable — a parked car, a diner window, hours of nothing. The sixth, **Day 3, 11:47 PM–11:59 PM**, is flagged once the player has both the Ch.3 heart-rate spike and Ch.4's corrupted-file hook in mind.

### Puzzle — Three-Device Repair
The corrupted `UNTITLED_07.mp4` (Ch.4) can now be repaired: its file metadata contains a broken timestamp field; the dashcam session's own embedded timestamp (visible by tapping a frame-info toggle during scrubbing) provides the missing value. Entering that timestamp into the video editor's repair prompt (a simple text-field puzzle, the "answer" having been found by scrubbing the dashcam, not guessed) restores the file.

### Recovered Footage — `UNTITLED_07.mp4` (full transcript, plays as cutscene)
Handheld, shaky, clearly filmed from inside a car through a windshield. Jess's voice, quieter than her interview voice:

> *(whispering, to camera)* "It's eleven fifty. He just came outside — he never comes outside." *(a car door; footsteps approaching, off-frame)* "Okay — okay, he's — "

**(cut to a second angle, the dashboard-facing camera, capturing Jess's face as the car door opens from outside)**

Jess, startled, phone/camera still recording but pointed downward now: *"Ray, I wasn't— I'm sorry, I was just—"*

Ray Holt's voice, calm, not raised, almost gentle: *"You've been out here four nights. I know why you're here. You're not the first person to come looking. You should go home."*

Jess: *"I know who you are."*

A long pause. Then, quieter than anything before it:

Ray: *"No. You don't. Not yet."*

**(The recording cuts here — matches the exact timestamp of the Ch.3 heart-rate spike, resolving that hook.)**

### Board Update — Major Reorganization
Per `TRD.md` §7 and `design.md` §19: pins animate into new positions. "??? (true identity)" pin and "Danny Marsh (declared drowned, 2006)" pin draw an automatic connection for the first time, labeled: **"SAME PERSON — UNCONFIRMED."** The player has enough to suspect it now, though it isn't stated outright until Ch.7.

---

## CHAPTER 7 — THE OLD REPORT
**New device:** Notebook (introduced); Laptop locked folder unlocks

### Notebook — Decode Mechanic Content
Pages are shorthand marks (rendered as stylized illegible scrawl for design purposes) that decode, once the cipher key is built (per `design.md` §18), into these lines:

**Page 1 (decodes early, seeds the key):** *"R.H. signature ≠ diner lease sig. Compare to '06 composite."* (This line, once decoded, is what should have nudged the player toward the Ch.5 signature puzzle in hindsight — the notebook was hinting at it the whole time, just illegible until now.)

**Page 2:** *"Called county archive re: mill remediation reports, 1998-2001. Clerk mentioned a name I wasn't expecting: [REID]."* (First direct textual link to Sam's own last name — a gut-punch beat, not narrated, just placed there for the player to notice.)

**Page 3:** *"Grant sig. on the '06 incident report AND the '99 remediation sign-off. Same family, twenty years apart. Coincidence stopped being believable around report #3."*

**Page 4 (final page, hardest to decode, requires full key):** *"If anything happens to me: it's not Ray. Ray didn't do anything but keep a secret that was never his to keep. Look at Grant. Always look at Grant."*

### Locked Folder (laptop) — unlock condition
Key derived from Page 2's bracketed surname once decoded, combined with the file-naming convention already established (`intake_scan_004.pdf` style) — player enters "REID" into a filename-search prompt, surfacing: **`remediation_1999_signed.pdf`**.

### Document — remediation_1999_signed.pdf
A scanned county filing, mostly dense bureaucratic language, one signature block clearly legible: **"Site remediation confirmed complete and compliant. — T. Reid, Site Supervisor, Grant Paper Mill."**

### Cutscene — Personal Beat (non-interactive, no dialogue)
Sam, alone, looking at the document on a laptop screen in a static wide shot — the framing holds a beat longer than any previous document-reveal in the game, deliberately uncomfortable. No text confirms what Sam is thinking. The scene simply ends.

### Puzzle this chapter
The decode-key-building interaction itself (per `design.md` §18) is the puzzle; no separate puzzle layered on top, letting the emotional weight of Page 2/4 land without competing for attention.

---

## CHAPTER 8 — TWENTY YEARS
**No new device — synthesis chapter, revisits all five**

### Guided Case-Review Sequence (content, not full screens — presented as prompts)
The game surfaces five specific earlier nodes for re-reading, framed as "worth another look now": Ch.2's "R." email thread, Ch.3's diner voice memo, Ch.4's article draft fragment, Ch.5's intake form, Ch.7's Page 3. Each re-opens exactly as it appeared originally — no new text added — but the player is meant to read them differently now, per `gameplay_design.md`'s design intent.

### The Central "Everything Connects" Puzzle
The player must assemble a five-item timeline using: (1) the 2006 newspaper date (Ch.4 browser), (2) the 1999 remediation report date (Ch.7 laptop), (3) the dashcam Day-3 timestamp (Ch.6), (4) a GPS pin date (Ch.3 smartwatch), (5) Notebook Page 3's dated notebook entry (Ch.7). Correct chronological ordering reveals the full sequence: mill dumps waste (1999, covered up by T. Reid's sign-off) → a teenage Danny witnesses something at the canal and is silenced, his "drowning" staged (2006, covered up by a Grant signature on the incident report) → Jess starts investigating the illness cluster (eight months ago) → Jess finds Danny alive as "Ray Holt" and confronts him (three weeks ago, the Day-3 dashcam footage) → present day.

### Cutscene — Re-cut Flashback
The Ch.4 archival memorial-service flashback replays, now with the previously-unremarked teenage Ellen Grant given a brief added beat: she steps away from the crowd toward the water's edge alone, looks at it for a long moment, and walks back — the same freeze-frame as before, recontextualized entirely by everything the player now knows.

### Board Update — Full Reorganization
Every pin redraws. Central structure becomes legible for the first time: Grant family (two signatures, twenty years apart) sits at the center, with strings to both the 1999 remediation cover-up and the 2006 disappearance cover-up; "Danny Marsh / Ray Holt" sits to one side, victim-not-villain; Sam's own family name sits at the edge, connected but unresolved.

---

## CHAPTER 9 — WHO'S BEEN TEXTING YOU
**New content:** Phone — hidden second thread revealed

### Trace Puzzle
A call-log entry buried in the Locked Folder's metadata (a phone number referenced in passing in the remediation report's cover letter, easy to have skimmed past) matches the burner number that's been texting "as Jess" since Chapter 1. Cross-referencing it against Ch.3's diner voice-memo transcript (which mentions Ray "counting the drawer" — a till, cash, prepaid cards for sale at the counter) confirms: the burner was bought at Fenn's Diner.

### The Centerpiece Exchange (full-screen, no chrome, per `design.md` §9/§7)
Player sends a message to the traced number, uncertain what will happen. A long "typing…" beat. Then:

> **Unknown:** *I'm sorry. I know this isn't what you were expecting.*

> **Sam:** *Who is this?*

> **Unknown:** *You already know. You've known since the diner, probably. I just needed you to keep going before you said it out loud.*

> **Sam:** *Where's Jess?*

> **Unknown:** *Safe. Hiding, same as I've been for twenty years, except she chose it and I didn't get to. I took her phone that night — not to hurt her. To buy time. I needed to know if you were someone who'd actually finish this, or just someone who'd get scared and stop. You didn't stop. So now I need you to know the rest, because I can't be the one who says it.*

> **Sam:** *Say what?*

> **Unknown:** *Ask Ellen Grant what she saw at the canal. Not what happened. What she saw. There's a difference, and it's the whole case.*

**(Thread goes silent after this — no further replies, regardless of what the player sends next.)**

---

## CHAPTER 10 — UNIT 114 (FINALE)
**New content:** Smartwatch — one final, previously unlogged GPS ping

### The Withheld Pin
A seventh GPS pin appears on the smartwatch map for the first time, no prior indication it existed (per `design.md` §14's deliberate late-surprise principle): a location behind the old mill building, logged the same night as the Ch.6 dashcam confrontation, active for **six hours**, far longer than Jess's car was seen anywhere else. This is where she's been.

### Cutscene — Finding Jess
Sam approaches a boarded structure behind the mill. Jess, thinner, wary, opens the door before Sam knocks — she's been watching the approach. First real spoken exchange between them (branching lightly based on flags — e.g., if the player was patient with Ray Holt back in Ch.3/Ch.6's confrontation-adjacent choices, Jess is warier of trusting Sam faster; if aggressive, she's colder initially but respects directness). Regardless of branch, she hands over a final folder: her own gathered evidence of Ellen Grant's ongoing role — not just the 2006 cover-up, but a **current, active** falsified water-testing report for the Low Row, dated four months ago, confirming the contamination cover-up never stopped.

### Evidence Curation Screen (per `design.md` §24)
Player reviews and toggles inclusion of evidence grouped by implicated party:
- **Ray Holt / Danny Marsh:** his fraudulent identity, his knowledge of the 2006 cover-up (never his crime, but evidence nonetheless).
- **Ellen Grant:** both signatures, the current falsified water report, the dashcam confrontation.
- **Sam's own family:** T. Reid's 1999 remediation sign-off.

Including everything produces the strongest case but implicates Ray and Sam's late parent alongside Ellen Grant. Curating carefully (excluding Ray's fraud, excluding the family document) produces a narrower but survivable case for everyone except Grant.

### Confrontation — Ellen Grant
Branches directly on the evidence submitted. Regardless of branch, one universal beat plays first: when confronted with "what did you see at the canal" (per Ch.9's tip from "M."), Ellen's composure breaks for the only time in the whole game:

> *"I was nineteen. My father told me to go home. I didn't. I watched the whole thing and I never said a word, not that night, not for twenty years, and every year since I've stood at that same podium at Founders' Day and talked about what this town owes its history. I know exactly what it owes. I've just never been the one who had to pay it. Until now, I suppose."*

### Endings (branch determined by curation choices + accumulated flags)

**Ending A — Full Exposure:** All evidence submitted. Grant arrested; contamination case goes public; Ray Holt's fraud is exposed alongside it — he loses the identity and life he built, but Sam ensures (via a final dialogue choice) that his cooperation is documented as mitigating, not incriminating. Epilogue montage: news headlines, a "Low Row Medical Fund Established" article, a final image of Jess — credited under her real name for the first time in months — at a press conference. Bittersweet, not triumphant.

**Ending B — Quiet Fix:** Ray's fraud and Sam's family document excluded. Grant is forced into a private settlement — funding cleanup and a medical fund without a public trial, under threat of the withheld evidence. Ray keeps his life as Ray, but Sam's last scene with him is him finally telling Deputy Cole Marsh the truth in person, off-screen, implied only by a final text: *"He knows now. Thank you."* Quieter, more contained close.

**Ending C — Too Close (hidden):** Player chooses, at the curation stage, to exclude the 1999 remediation document to protect their own late parent's estate/liability. This weakens the case against Grant considerably — she faces only the lesser, current-day charge, not the twenty-year pattern. Epilogue is deliberately unresolved and colder: Sam alone in the storage unit one last time, closing the tote, no montage of consequences — because the player chose to make sure there wouldn't be any that reached their own family. Final line, text on screen only: *"Some names you don't touch."* — a direct callback to the supervisor's line from `story.md`'s original Ch.6 flashback concept, now recontextualized as Sam's own choice rather than something done to them.

---

## PUZZLE MECHANICS SUMMARY (for implementation reference)

| Chapter | Puzzle Type | Cross-Device Requirement |
|---|---|---|
| 3 | Retroactive unlock (no traditional puzzle) | GPS pin unlocks previously-inaccessible phone content |
| 4 | None (intentional lull) | — |
| 5 | Visual signature comparison + cross-reference search | Email attachment + Browser Sim search + Ch.4 newspaper clipping |
| 6 | Metadata-repair puzzle | Corrupted laptop file + dashcam timestamp |
| 7 | Cipher/shorthand decode | Notebook + laptop locked-folder filename |
| 8 | Chronological assembly (5-item timeline) | All five devices |
| 9 | Number-trace / cross-reference | Locked folder metadata + Ch.3 voice memo detail |
| 10 | Evidence curation (judgment, not puzzle) | All accumulated flags/pins from every chapter |

---

## WHAT STILL NEEDS TO HAPPEN BEFORE THIS IS PLAYABLE

1. **Convert this document into actual JSON** matching `TRD.md` §3's node schema — one file per chapter (`chapter_03.json` through `chapter_10.json`), each node given proper `node_id`, `unlock_condition`, and `on_view_effects` fields (the cross-references described in prose above need to become explicit `requires_flags`/`requires_nodes_viewed` conditions).
2. **Illustration/asset needs:** the archival flashback (Ch.4, Ch.8), the memorial service freeze-frame, the diner bulletin board flyer, the finale confrontation scene — these need actual visual assets (per the opening-cutscene "illustrated frames" approach from `design.md` §2), not just text.
3. **Voice/audio recording:** the Ch.3 voice memo and Ch.6 recovered-footage dialogue need actual voice performance if the game uses voiced audio (confirm this is in scope — `gameplay_design.md` mentions voiced dialogue as a genre convention but it wasn't locked down as required for MVP).
4. **Branching-flag audit:** several beats above reference "prior choices" (Ch.3/6 confrontation tone, Ch.4 patience with Ray) that need to be explicitly defined as trackable flags in the JSON — this document describes their narrative effect but the exact flag names should be finalized during JSON conversion to stay consistent with whatever flags Groups 1-2 already established for Ch.1-2.
5. **Playtesting the puzzle difficulty curve** across all eight new chapters once implemented, per the hint-tier-usage metric in `PRD.md` §6.
