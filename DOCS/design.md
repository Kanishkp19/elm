# design.md — Unit 114
### Screen-by-Screen Design Specification

**What this document is:** a complete inventory of every screen the player will see, what content lives on it, how that content is arranged, and how the player interacts with it.

**What this document is deliberately not:** color palettes, typography, spacing values, or component styling. Those decisions belong to a licensed UI kit applied uniformly afterward (see `README.md` design system note). This document defines *what exists and how it behaves*, not *what it looks like*.

Every screen below lists: **Purpose**, **Content**, **Layout**, **Interactions**, **States**, **Transitions In/Out**.

---

## 1. MAIN MENU

**Purpose:** entry point, resume point, settings access.

**Content:** game title treatment area, three actions — "Continue" (only visible if a save exists), "New Game," "Settings" — plus a small chapter/progress indicator if a save exists (e.g. "Chapter 4 of 10").

**Layout:** vertical stack, title area occupies upper half, action list occupies lower half, single column, one action per row.

**Interactions:** tap any action to navigate. Long-press "New Game" when a save exists triggers a confirmation dialog before overwriting.

**States:** first-launch (no save, "Continue" hidden), returning-player (save exists, "Continue" prominent/default focus).

**Transitions:** app launch → Main Menu (no animation, this is the first frame). Main Menu → Device Hub (New/Continue) via a simple cross-fade. Main Menu → Settings via a slide-up sheet, not a full navigation push (implies it's a lightweight overlay, not a "place" in the world).

---

## 2. OPENING CUTSCENE PLAYER (Chapter 1 Cold Open)

**Purpose:** wordless establishing sequence — the auction, the unit, the tote, the phone lighting up.

**Content:** full-bleed sequential illustrated/animated frames (not live-action video for MVP — see TRD asset strategy), no UI chrome at all, no skip button visible for the first 3 seconds, then a small skip affordance fades in at a corner.

**Layout:** single full-screen frame at a time, auto-advancing based on a fixed timed sequence, not player-paced.

**Interactions:** tap anywhere to advance faster through auto-timed beats (not required, just available for impatient players); skip affordance appears after 3 seconds and, if tapped, jumps straight to the Phone Lock Screen (Section 4).

**States:** playing, skipped.

**Transitions:** Main Menu "New Game" → this screen directly, no menu chrome in between. This screen → Phone Lock Screen via a hard cut on the beat where the phone screen lights up (matching content, not a generic wipe/fade — the last frame of the cutscene and the first frame of the lock screen should be the same image, phone-lighting-up, for continuity).

---

## 3. DEVICE HUB

**Purpose:** central navigation point between all five devices; the "table" the player has spread the case out on.

**Content:** five device representations (phone, laptop, smartwatch, dashcam/SD card, notebook), each shown as a distinct object rather than a generic icon grid — the phone looks like a phone lying on a surface, the notebook looks like a physical notebook, etc. Locked devices are visually present but inert (not hidden — the player should always know a fifth device exists even before unlocking it, to signal scope). Each unlocked device shows a small unread/new-content indicator when it contains something not yet viewed. A persistent, always-visible access point to the Evidence Board (Section 12) sits apart from the five devices, framed as a separate object (e.g., a corkboard leaning against the same surface) rather than a sixth "device" — it's the synthesis tool, not a data source.

**Layout:** the five devices arranged as if placed on a flat surface/desk, non-grid, slightly irregular positioning (some overlapping edges, rotated slightly) to read as "physical items on a table" rather than an app launcher grid. Evidence Board access point positioned distinctly off to one side, larger or otherwise visually separated from the five devices to signal its different category of function.

**Interactions:** tap a device to open it. Tap the Evidence Board access point to open the board. Locked devices, when tapped, show a brief non-modal response (a subtle shake or dim-flash) rather than a full popup, indicating "not yet" without breaking flow with a dialog box.

**States:** each device independently tracks: locked / unlocked-unread / unlocked-read. The whole hub screen has a "new message arrived" state, where the phone specifically pulses/glows even if the player is looking at the hub screen and not inside the phone (this is where the live-notification system surfaces if the player is on this screen rather than elsewhere — see Section 15).

**Transitions:** tapping a device does a "push in" transition — the device visually enlarges to fill the screen rather than a generic slide, reinforcing "you're now looking closely at this specific object." Backing out of a device does the reverse — shrink back to its position on the hub.

---

## 4. PHONE — LOCK SCREEN

**Purpose:** the passcode gate for Jess's phone; also the recurring "return to phone" screen every time the player re-enters this device from the hub.

**Content:** current in-fiction date/time display, a notification preview area showing any unread message senders (without full content, per real lock-screen convention — this seeds curiosity), a numeric passcode entry pad.

**Layout:** date/time occupies the upper area, notification previews stack immediately below that (most recent on top), passcode pad occupies the lower half.

**Interactions:** tap digits to enter passcode; incorrect attempts trigger a brief shake feedback on the pad, no lockout timer (avoid frustrating a mobile-session player — see PRD churn risk). Tapping a notification preview on the lock screen without unlocking first does nothing (must unlock to read, matching real-phone behavior and reinforcing the "this is a real phone" fiction).

**States:** locked (first entry, requires puzzle solve per `gameplay_design.md` Ch.1), unlocked-and-remembered (subsequent entries from the hub skip straight past this into the Home Screen, since re-entering a passcode every time would be tedious — this screen is only a true gate once).

**Transitions:** correct code → brief "unlock" animation (a simple resolve/settle motion, not a swipe gesture since this is a numeric-code phone, not a swipe-pattern phone) → Home Screen.

---

## 5. PHONE — HOME SCREEN

**Purpose:** app launcher for the phone's contents.

**Content:** app icons for Messages, Gallery, Voice Memos (and later, a Notes app if introduced — confirm against final content scope), each icon showing an unread-content badge when relevant. A persistent "back to hub" affordance (distinct from in-world content, this is a system-level navigation element).

**Layout:** icons arranged in a simple grid, consistent with real phone home-screen conventions (this is one of the few places genre convention should be followed closely, since the whole point is "this feels like a real phone").

**Interactions:** tap an icon to open that app. 

**States:** each icon's badge state reflects unread content within; badges clear once the player has viewed all currently-unlocked content in that app (not necessarily all content that will ever exist there — new content unlocking later re-triggers the badge).

**Transitions:** icon tap → app screen (simple push, standard for this genre, no need for the "enlarge" treatment used at the Device Hub level since this is a sub-navigation, not the primary device selection).

---

## 6. PHONE — MESSAGES APP (Thread List)

**Purpose:** overview of all conversation threads on Jess's phone.

**Content:** list of threads, each showing contact name (or "Unknown" for unresolved numbers, later resolving to a name once the player identifies them — e.g., "Unknown" becomes "Ray Holt" mid-story, and this list should visually update the existing entry rather than adding a new one, reinforcing that it was the same person all along), a preview of the most recent message in that thread, a timestamp, and an unread indicator.

**Layout:** simple vertical list, most recently active thread at top, standard messaging-app convention.

**Interactions:** tap a thread to open it (Section 7). 

**States:** threads can be locked (greyed, un-tappable, with a small "requires further investigation" cue rather than being invisible — same "show scope even when locked" principle as the Device Hub) until story flags unlock them.

**Transitions:** thread tap → Thread View, standard push transition.

---

## 7. PHONE — MESSAGES APP (Thread View)

**Purpose:** read a specific conversation; this is where most core narrative text lives.

**Content:** chat bubbles alternating by sender, each with a timestamp, some messages containing inline tappable elements (specific words/phrases that pin themselves to the Evidence Board when tapped — a distinct visual affordance separates these from plain text, e.g. an underline-style treatment, without specifying exact styling here). Occasionally, an inline photo or voice-memo attachment appears directly in the thread rather than only living in the Gallery/Voice Memo apps — attachments sent *within a specific conversation* stay contextual to that conversation.

**Layout:** standard chat-thread vertical scroll, oldest at top or bottom per platform convention (pick one and apply consistently — recommend newest-at-bottom, matching real messaging apps, since this is a "familiar app" screen).

**Interactions:** scroll to read history. Tap a highlighted phrase to pin it to the Evidence Board (with a brief non-blocking confirmation, e.g. a small pin-icon animation flying toward the edge of the screen, not a modal interrupting reading flow). Tap an inline attachment to open it full-screen (photo → Gallery-style viewer, voice memo → Voice Memo-style player), both as an overlay so the player doesn't lose their place in the thread.

**States:** live-arriving message state — when a new message arrives while the player is actually inside this screen, it should animate in with a typing-indicator beat first (three-dot animation, brief pause, then the message appears) rather than just materializing, to sell the "someone is there right now" feeling core to the mystery-texter mechanic.

**Transitions:** back gesture/button → Thread List, preserving scroll position on return.

---

## 8. PHONE — GALLERY APP

**Purpose:** browse photos found on the phone.

**Content (grid view):** thumbnail grid of all unlocked photos, grouped by date (matching real gallery-app convention — date-based sections, not albums, since these are candid case-relevant photos, not curated albums).

**Content (photo viewer, full-screen single photo):** the photo itself, plus a toggle-able metadata overlay (date taken, location if geotagged, and for the specific Chapter 1 puzzle photo, a caption field containing the passcode clue) — the overlay is hidden by default and revealed by a specific interaction, not shown automatically, since discovering that metadata exists is part of the puzzle.

**Layout:** grid view is a standard multi-column thumbnail grid. Photo viewer is single full-bleed image with the metadata overlay anchored to one edge when toggled on.

**Interactions:** grid — tap a thumbnail to open full-screen. Full-screen — pinch/drag to zoom and pan (critical interaction, since several puzzles require zooming into image detail), swipe left/right to move between photos without returning to grid, tap a dedicated toggle to show/hide the metadata overlay.

**States:** locked photos appear as blurred/silhouette placeholders in the grid (not absent entirely) to preserve the "show scope" principle, unlocking as story flags progress.

**Transitions:** thumbnail tap → full-screen viewer (this specific transition should visually originate from the thumbnail's position, "growing" from where it was tapped, since photo-viewing apps commonly do this and it reinforces spatial continuity). Back → grid, returning to the same scroll position.

---

## 9. PHONE — VOICE MEMO APP

**Purpose:** listen to recorded audio (interview snippets, ambient recordings).

**Content:** list of memo entries (label/description, duration, date); selecting one opens a player view with a waveform visualization, a play/pause control, and a scrub position indicator.

**Layout:** list view is a simple vertical list. Player view is a focused single-item screen — waveform as the dominant visual element, transport controls below it.

**Interactions:** tap an entry to open its player. Tap play/pause. Drag along the waveform to scrub to a specific point (necessary for the audio-reconstruction puzzle type, where players need to isolate specific fragments precisely).

**States:** for the Chapter-specific audio-reconstruction puzzle, the waveform is visually segmented into draggable fragments rather than a single continuous waveform — this is a distinct puzzle state layered onto the normal player view, not a separate screen, so the player understands they're still "in" the voice memo but now manipulating it.

**Transitions:** standard push/pop between list and player.

---

## 10. LAPTOP — DESKTOP

**Purpose:** entry point into the laptop's contents, styled as a familiar OS desktop.

**Content:** a small number of desktop icons (Email, Browser, Video Project folder, and later, a Locked Folder), a background area with no interactive content (deliberately sparse — this isn't a sandbox desktop, just a launcher dressed as one for fictional consistency).

**Layout:** icons arranged along one edge (matching a real desktop's icon-column convention), rest of the screen empty.

**Interactions:** tap/double-tap an icon (double-tap reinforces "desktop," distinct from the single-tap convention used on phone icons — a deliberate small detail that helps the two devices feel like genuinely different objects rather than reskins of each other) to open that app.

**States:** Locked Folder icon present but inert until its unlock condition (per `gameplay_design.md` Ch.7) is met, at which point it visually activates (subtle attention cue) rather than simply appearing out of nowhere.

**Transitions:** icon open → full-screen app view, standard push.

---

## 11. LAPTOP — EMAIL CLIENT

**Purpose:** read Jess's email correspondence — the densest procedural-document content in the game.

**Content:** a two-pane-equivalent layout adapted for mobile: an inbox list (sender, subject line, preview, timestamp) that expands into a full reading view when an item is tapped (not a true split-pane, since this is a phone-first game — treat it as list → detail, same pattern as Messages, but visually dressed as an email client rather than a chat app, e.g., subject lines, "Re:" threading, attachment icons on relevant emails).

**Layout:** inbox is a vertical list. Reading view is a single scrollable document with sender/subject header info fixed at the top, body text below, and any attachments listed at the bottom of the body.

**Interactions:** tap an email to read it. Within the reading view, tap an attachment (e.g., a PDF-style document) to open it as a full-screen document viewer (Section 11a) rather than a generic modal, since documents themselves are sometimes the puzzle object (redacted PDF, intake forms).

**States:** some emails are read-only reference material; others contain the redacted-document puzzle (Ch.2) or the medical-intake puzzle (Ch.5) as attachments — these attachments visually indicate they're "inspectable" (e.g., a distinct affordance showing they can be zoomed/interacted with beyond just viewing) versus attachments that are just flavor/context.

**Transitions:** inbox → reading view (push), reading view → attachment viewer (overlay, so returning preserves exact scroll position in the email body, since redacted document puzzles may require the player to flip back and forth between the email text and the attachment).

### 11a. Document Viewer (Attachment Sub-Screen)

**Purpose:** inspect a document closely enough to solve document-based puzzles.

**Content:** the document image/scan itself, zoomable; for redacted documents, tappable regions where a code/value can be entered once discovered elsewhere.

**Layout:** full-bleed document image, a small input affordance appears only in relation to the specific redacted field once the player attempts to interact with it (not a permanently visible input box cluttering the reading experience).

**Interactions:** pinch/pan to zoom, tap a redacted field to bring up entry, type/select the discovered value.

**States:** unsolved / solved (once solved, the redacted field visually reveals its true content permanently, and this document's puzzle-solved state should be reflected back on the Evidence Board automatically).

**Transitions:** overlay dismiss returns to the exact email reading position.

---

## 12. LAPTOP — BROWSER SIM

**Purpose:** browse Jess's search/browsing history as evidence of what she was investigating.

**Content:** a simplified "history list" (search queries and visited page titles, each with a timestamp) rather than a fully simulated browser — the player isn't meant to "browse the internet," only inspect what Jess already looked at. Tapping an entry opens a static, pre-authored "page" (a search-results-style list or an article-style page, depending on the entry) rather than a live web experience.

**Layout:** history list is a simple reverse-chronological vertical list, grouped by date. Opened "pages" are single scrollable documents.

**Interactions:** tap a history entry to view the corresponding static page. Some page content contains tappable pin-to-board phrases, same interaction pattern as Section 7's messages.

**States:** entries can be locked/greyed pending story flags, same principle as other apps.

**Transitions:** standard push/pop.

---

## 13. LAPTOP — VIDEO EDITOR SIM

**Purpose:** inspect Jess's unfinished article-adjacent video project, including the corrupted clip central to Chapters 4 and 6.

**Content:** a simplified timeline/bin view showing a small number of video clips as thumbnails with durations, one of which displays a "corrupted/unreadable" state visually distinct from the others (a glitch-pattern placeholder rather than a normal thumbnail).

**Layout:** horizontal clip bin/timeline across the upper portion, a preview player area below that plays whichever clip is selected.

**Interactions:** tap a clip to load it into the preview player, standard play/pause/scrub controls in the preview area. Attempting to play the corrupted clip (Ch.4) produces a distinct "won't play" feedback rather than an error dialog — visual glitch effect in the preview area itself. Once repaired (Ch.6, via the cross-device puzzle), the same clip becomes playable in place, and this is presented as the recovered-footage cutscene content (Section 2-style full-bleed playback triggered from within this screen).

**States:** corrupted / repaired, per above.

**Transitions:** repaired-clip playback takes over full-screen (removing the timeline/bin chrome) for the cutscene beat, then returns to the editor view.

---

## 14. SMARTWATCH — GPS MAP

**Purpose:** review Jess's movement history as location-based evidence.

**Content:** a stylized map (not a live real-world map service, a simplified illustrated town map of Millhaven, since this is fictional geography) with a route trail and discrete pins at points of interest, each pin showing a timestamp and duration when tapped.

**Layout:** full-bleed map, pins distributed according to actual story geography (diner, canal, mill, Sam's own reference points), a simple date/range selector element (e.g., a horizontal scrub bar along one edge) to filter which days' routes are currently displayed, since two weeks of movement shown all at once would be visually overwhelming.

**Interactions:** tap a pin to see its detail (timestamp, duration, and if relevant, a linked flag such as the unexplained heart-rate spike from Chapter 3). Drag the date/range selector to change which day's route is displayed.

**States:** the Chapter-3 heart-rate-spike pin has a distinct visual treatment (flagged/highlighted) versus ordinary pins, signaling "this one matters and doesn't have an explanation yet" without giving away what that explanation is. The Chapter-10 finale pin (previously never surfaced) appears for the first time on this same screen with no prior indication it was withheld — a deliberate late-game surprise, not front-loaded as a "locked pin" the way other content uses the show-scope-even-locked principle, since this one is meant to be a genuine reveal, not an anticipated unlock.

**Transitions:** standard push/pop from the Device Hub.

---

## 15. SMARTWATCH — BIOMETRIC GRAPH

**Purpose:** secondary view of the same device, showing heart-rate-over-time data correlated to the GPS map's timestamps.

**Content:** a horizontal timeline graph (heart rate over the two-week period), with spikes visually apparent, each tappable to cross-reference the corresponding GPS pin.

**Layout:** graph occupies the majority of the screen, a simple toggle or tab-equivalent lets the player switch between this and the Map view (Section 14) without leaving the smartwatch device context — these two are sub-views of one device, not two separate devices.

**Interactions:** tap a spike to jump to/highlight the corresponding location on the Map view. Drag along the timeline to scrub through the period generally.

**States:** same flagged/unflagged spike treatment as Section 14.

**Transitions:** tab-equivalent switch to/from Map view is instantaneous (no push/pop animation — reinforces "same device, different view" rather than "different screen").

---

## 16. DASHCAM — VIDEO PLAYER / SCRUBBER

**Purpose:** review dashcam footage from multiple parked sessions.

**Content:** a session list (date/time-stamped recording sessions) and, within a selected session, a full video player with a scrubber bar showing a condensed/sped-up default playback (since real dashcam footage of someone sitting in a parked car for hours would be tedious at real speed) with the ability to slow down at a specific point.

**Layout:** session list is a simple vertical list (similar pattern to Voice Memo App, Section 9, for consistency across "list of recordings" screens in different devices — deliberate cross-device consistency so the player's learned interaction transfers). Player view is full-bleed video with scrubber controls fixed at the bottom.

**Interactions:** tap a session to open its player. Scrub bar supports both a fast "skim" drag and a fine-grained frame-by-frame nudge (via a secondary, smaller control) for the moments precision matters (spotting the exact frame something changes).

**States:** sessions are locked/unlocked per story flags. The Chapter-6 pivotal session has a distinct "flagged" visual treatment once the player has enough context to know to look here specifically (tied to the Ch.3 GPS timestamp cross-reference).

**Transitions:** session tap → player (push). Recovered/central footage moment transitions into a full-screen cutscene treatment identical in behavior to Section 13's repaired-clip handling — reinforcing that "important footage takes over the whole screen" is a consistent rule across every device that has video content.

---

## 17. NOTEBOOK — PAGE VIEWER

**Purpose:** read Jess's handwritten notes, initially illegible.

**Content:** scanned/illustrated notebook pages, rendered as images (since this is handwriting, not selectable text) with visible shorthand marks that are initially meaningless to the player.

**Layout:** single page at a time, full-bleed image, swipe left/right to move between pages (book-like paging, distinct from the vertical-scroll convention used elsewhere, reinforcing "this is a physical object" different from the digital devices).

**Interactions:** swipe to turn pages. Pinch/zoom to inspect handwriting closely (necessary since some shorthand marks are small). A dedicated "decode" affordance opens the Decode Overlay (Section 18) once the decode key has been discovered elsewhere (Ch.7).

**States:** pre-decode (pages show only the raw shorthand, illegible), post-decode (once the player has built the cipher key via the Decode Overlay, previously-illegible pages the player has already viewed become permanently readable in this same viewer — not just in the overlay — since re-reading old notebook pages is meant to feel rewarding).

**Transitions:** standard push/pop from Device Hub; internal page-turn is its own distinct swipe gesture, not a screen transition.

---

## 18. NOTEBOOK — DECODE OVERLAY

**Purpose:** the Chapter-7 cipher puzzle interface.

**Content:** a partially-built substitution key (shorthand mark → letter/word), built progressively as the player confirms decoded fragments the game has already revealed elsewhere, plus the remaining undecoded marks on the current page for the player to apply the key against.

**Layout:** the key-building area occupies a fixed portion of the screen (e.g., a persistent strip), with the current notebook page's content in the main area, marks becoming visually "resolved" (replaced by their decoded text) as the key fills in.

**Interactions:** tap a shorthand mark to see candidate matches (informed by fragments already decoded), confirm a match to add it to the key, apply the growing key automatically to remaining marks across the page (the game does the mechanical substitution once a mark's meaning is established — the puzzle is in identifying meaning, not in manually retyping every instance).

**States:** in-progress (key partially built), complete (page fully decoded).

**Transitions:** overlay dismiss returns to Page Viewer with the current page now shown decoded (per Section 17's post-decode state).

---

## 19. EVIDENCE / SUSPECT BOARD

**Purpose:** the synthesis screen — visualize everything discovered and how it connects; also the player's primary tool for actively theorizing, not just passively collecting.

**Content:** pinned items (each a small card summarizing a piece of evidence — a quote, a photo thumbnail, a name/profile card for a person), connecting lines/strings drawn between related pins, and a loose free-space canvas area where pins the player hasn't yet connected to anything sit until organized.

**Layout:** an open canvas (pannable/zoomable, since the number of pins grows substantially by the late game — per `TRD.md` Section 9's 40+-pin performance requirement) rather than a fixed grid or list — this needs to feel like a corkboard the player is arranging, not a database table.

**Interactions:** pan/zoom the canvas. Drag a pin to reposition it. Drag from one pin to another to draw/remove a connection. Tap a pin to see its full detail (expanding into a brief overlay showing the source content it was pinned from, with a link back to "view in original context" that navigates to the actual device/app/thread it came from — critical, since the board should function as an index back into the source material, not just a disconnected summary).

**States:** auto-organized (right after a major story beat, per `gameplay_design.md`'s Chapter 6/8/finale reorganization events, pins animate to new positions and some new connections draw themselves automatically to reflect newly-confirmed relationships) versus player-organized (the player's own manual arrangement, preserved between sessions per `TRD.md` Section 4 save schema, and not overwritten by auto-organize events except for the specific pins/connections that story logic dictates must change).

**Transitions:** entry from Device Hub (push, matching the Hub's distinct-object treatment for this being its own "place" rather than a menu). Pin detail overlay dismiss returns to exact canvas pan/zoom position. "View in original context" navigates directly into the relevant device/app/screen, adding a visible "return to board" affordance for the duration of that visit so the player doesn't lose their thread back.

---

## 20. DIALOGUE / CHOICE SCREEN

**Purpose:** player-facing conversations with branching outcomes (Ray Holt confrontation, Ellen Grant confrontation, Jess conversation in the finale).

**Content:** a conversational exchange rendered as a scene (not chat-bubble style like the phone Messages app — this is meant to read as an in-person or voice conversation, visually distinct from texting) with the other character's dialogue appearing progressively, and, at decision points, 2-3 player response options presented clearly as choices rather than free text entry.

**Layout:** the scene's dialogue text occupies the lower/central portion of the screen (leaving room above for any accompanying still illustration of the scene/characters), choice options appear as a stacked list beneath the dialogue text when a decision point is reached, replacing the "continue" tap-to-advance affordance used for non-choice beats.

**Interactions:** tap/advance through non-choice dialogue at the player's own pace (not auto-advancing — respecting that this genre's players often reread lines). At choice points, tap one option to select it — no ability to preview outcomes or undo a choice once confirmed, consistent with the game's stakes-driven design.

**States:** mid-conversation (advancing), choice-pending (options visible, waiting on player input), resolved (choice made, conversation continues down the corresponding branch).

**Transitions:** enters as a full-screen takeover (no device chrome visible during a dialogue scene, reinforcing that this is a distinct "cutscene-adjacent" mode, not browsing a device) and exits back to whatever screen triggered it (typically the Device Hub or a specific device screen, per the chapter structure in `gameplay_design.md`).

---

## 21. NOTIFICATION BANNER (System-Wide Overlay)

**Purpose:** simulate a real phone notification arriving regardless of what screen the player is currently on.

**Content:** sender name/icon, a short message preview (not full content — mirrors real notification conventions and preserves the "open the app to read the rest" incentive).

**Layout:** appears as a banner overlaying the top portion of whatever screen is currently active, without altering that screen's own layout underneath.

**Interactions:** tap the banner to jump directly into the relevant app/thread (deep-link behavior, skipping whatever the player was previously doing, with their prior context preserved for when they back out). Swipe the banner away to dismiss without opening (the message remains unread, marked in the relevant app's badge state per Section 5/6).

**States:** appears / auto-dismisses after a few seconds if untouched (falling back to just leaving an unread badge on the relevant device/app) / manually dismissed / tapped-and-opened.

**Transitions:** overlay appears with a brief slide-down-then-settle motion (typical of real notification banners) regardless of underlying screen; disappears either via auto-timeout, swipe, or tap-to-open.

---

## 22. CHAPTER TRANSITION / TITLE CARD

**Purpose:** mark the passage of in-fiction time between chapters (e.g., "Three days later") and give the player a clean mental break point.

**Content:** a short line of text indicating time passed or chapter number/title, no interactive content.

**Layout:** centered text on an otherwise empty screen.

**Interactions:** tap anywhere to continue (or auto-advances after a short pause).

**States:** none beyond displayed/dismissed.

**Transitions:** appears as a simple fade over whatever screen the prior chapter ended on; dismisses into the Device Hub for the new chapter (this is the natural point where newly-unlocked devices/apps become available, so the Hub screen the player lands on afterward should reflect the new unlock state immediately).

---

## 23. HINT SYSTEM OVERLAY

**Purpose:** the 3-tier hint affordance available within any active puzzle screen (per `TRD.md` Section 5 and `PRD.md` Section 6).

**Content:** a single "hint" affordance visible whenever a puzzle is unsolved; tapping it reveals hint text appropriate to the current tier (tier 1: a nudge in the right direction; tier 2: narrows down where/what to look for; tier 3: near-answer).

**Layout:** a small persistent element within the puzzle screen's own layout (not a separate full-screen destination), positioned so it doesn't obscure the puzzle content itself.

**Interactions:** tap to reveal the current tier's hint text as a brief overlay/tooltip near the affordance itself; tapping again after viewing progresses to request the next tier (with a light confirmation on tiers 2 and 3, since committing to a stronger hint should feel like a deliberate choice, not an accidental tap).

**States:** tier 0 (unused, hint available but not yet requested) through tier 3 (near-answer shown); state persists per-puzzle in save data (per `TRD.md` Section 4) so reopening a puzzle later doesn't reset hint progress.

**Transitions:** appears/disappears inline within whatever puzzle screen it's attached to; no independent navigation of its own.

---

## 24. ENDGAME — EVIDENCE CURATION SCREEN

**Purpose:** the finale's core interaction — selecting which evidence goes into the final case file, directly shaping which ending plays out.

**Content:** a checklist-style review of major evidence pins pulled from the Evidence Board (Section 19), each with a brief summary and a clear include/exclude toggle, organized by which person/thread each piece implicates (Ray Holt, Ellen Grant, Sam's own family) so the player understands the consequence category of each choice, not just a flat undifferentiated list.

**Layout:** grouped list, one section per implicated party, each evidence item as a row with its toggle.

**Interactions:** tap a toggle to include/exclude an item. A running, unobtrusive indicator (not a score/counter that feels game-y, more a simple textual summary like "case file: strong / partial / thin" per section) reflects the cumulative effect of current selections, giving the player enough signal to make an informed choice without spelling out exactly which ending each combination produces.

**States:** in-progress (adjusting selections, freely reversible), submitted (locked in, proceeds to the Confrontation dialogue scene, Section 20, with no further edits possible).

**Transitions:** enters directly from the final story beat preceding it (Ch.10 per `gameplay_design.md`); a clear, deliberate "submit case file" action (not an ambient auto-advance) marks the transition into the Confrontation scene, since this moment should feel consequential and player-initiated, not accidental.

---

## 25. ENDGAME — ENDING EPILOGUE

**Purpose:** deliver the wordless montage epilogue for whichever ending the player's choices produced.

**Content:** a sequence of still images/short clips (photos, texts, news-style headlines) implying what happened after the confrontation, distinctly paced/scored per ending per `story.md`/`gameplay_design.md`.

**Layout:** identical presentation pattern to the Opening Cutscene Player (Section 2) — full-bleed, sequential, auto-advancing — deliberately mirroring the opening so the game visually "closes the loop" it opened.

**Interactions:** tap to advance faster, same as Section 2; a skip affordance appears after a few seconds, same as Section 2, for consistency.

**States:** playing, complete (leads to a final credits/"thank you for playing" screen, out of scope for this document beyond noting it exists).

**Transitions:** from Confrontation scene, hard cut into this sequence; at completion, transitions to a simple end screen (title, "Play Again" option returning to Main Menu, potentially a note on which ending the player received, if that's a desired design choice worth confirming before implementation).

---

## 26. SETTINGS

**Purpose:** accessibility and basic app-level controls.

**Content:** text size adjustment, audio volume (separate sliders/controls for voice/dialogue vs. ambient/music if the audio design ends up warranting that split — confirm during implementation), a manual "restart from chapter select" option if that feature is in scope, and basic account/data controls (e.g., "erase save data," which requires confirmation).

**Layout:** simple vertical list of settings, grouped logically (accessibility together, audio together, data management together).

**Interactions:** standard toggle/slider interactions per control type; destructive actions (erase save) require an explicit confirmation step.

**States:** none beyond the settings' own current values.

**Transitions:** accessed from Main Menu (Section 1) as a slide-up sheet, and also accessible from within the Device Hub via a smaller persistent settings affordance (so players mid-game can adjust text size without quitting to the main menu) — dismissing returns to whichever screen it was opened from.

---

## CROSS-SCREEN DESIGN PRINCIPLES (apply everywhere above)

1. **Show scope even when locked.** Locked devices, apps, threads, and photos remain visually present (dimmed/silhouetted/inert) rather than hidden, so the player always senses how much game remains rather than discovering new sections with no warning. This is a deliberate, repeated pattern across Sections 3, 6, 8, 10, 12, 16.
2. **Attachments and evidence stay contextual first, indexed second.** Content is discovered inside its native app/device (a photo in the Gallery, a document in an email) before it becomes a pinned summary on the Evidence Board — the board is a synthesis tool referencing the source, never a replacement for visiting the source.
3. **Important footage always takes over the full screen.** Any time a cutscene-worthy moment plays from within a device screen (repaired video, dashcam reveal), the surrounding device chrome disappears for that moment and returns afterward — consistent across Sections 13 and 16.
4. **Devices behave like genuinely different objects, not reskinned menus.** Distinct navigation conventions per device (single-tap on phone vs. double-tap on laptop, vertical scroll for digital devices vs. page-swipe for the physical notebook) reinforce that the player is handling five different kinds of things, not one interface with five skins.
5. **The Evidence Board is the only screen designed for player-driven theorizing rather than pure content consumption.** Every other screen is about finding/reading/solving; only the Board is about arranging and connecting on the player's own initiative, and its auto-organize moments (Section 19) are the game's key "reward" beats tied directly to story progress.
