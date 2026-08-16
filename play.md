# Unit 114 — Complete Puzzle Walkthrough & Guide (`play.md`)

Welcome to **Unit 114: A Multi-Device Mystery Thriller**. This guide provides step-by-step solutions for every puzzle across all 10 chapters, as well as the evidence curation guide to reach all 3 distinct endings.

---

## Quick Reference Summary

| Chapter | Device | Puzzle Name | Target Answer / Solution |
|---|---|---|---|
| **Ch 1** | Phone | Lock Screen Passcode | `0417` |
| **Ch 2** | Laptop | Redacted Billing Code | `remediation` |
| **Ch 3** | Phone | Stakeout Voice Memo | `f1` → `f2` → `f3` → `f4` |
| **Ch 5** | Laptop | Signature Photo Metadata | Select field: **`Signature`** |
| **Ch 6** | Dashcam | Timestamp Repair | `23:47` |
| **Ch 7** | Notebook | Page 1 Cipher Decode | `rh` |
| **Ch 7** | Laptop | Locked Folder Filename | `reid` |
| **Ch 8** | System | 5-Device Timeline Sort | `t_remediation` → `t_drowning` → `t_investigation` → `t_confrontation` → `t_present` |
| **Ch 9** | Phone | Burner Trace Location | `fenn's diner` |
| **Ch 10** | System | Endgame Curation | See Ending Matrix below |

---

## Detailed Chapter-by-Chapter Guide

### Chapter 1: The Auction & Tote Recovery
* **Device**: Jess's Phone (Lock Screen)
* **Puzzle ID**: `ch1_phone_locked`
* **Passcode**: **`0417`**
* **Clue**: The photo of the plastic tote found in Unit 114 has a timestamp scribbled on the back: `04-17`.

---

### Chapter 2: The Redacted Records
* **Device**: Laptop (Email Client)
* **Puzzle ID**: `ch2_puzzle_redaction`
* **Prompt**: *"The redacted code 44-C repeats on every Low Row entry. Per the legend email, what does it stand for?"*
* **Answer**: **`remediation`**
* **Clue**: Cross-reference the billing summary PDF with the legend email from County Records. Code 44-C corresponds to the 11-letter word for site cleanup.

---

### Chapter 3: Stakeout Audio Reconstruction
* **Device**: Phone (Voice Memos)
* **Puzzle ID**: `ch3_voice_memo_stakeout`
* **Goal**: Drag the 4 audio fragments into chronological order to reconstruct Jess's stakeout recording.
* **Correct Order**:
  1. `f1` — *"Okay. Day three."* (Date marker)
  2. `f2` — *"He closes at eleven…"* (Routine)
  3. `f3` — *"…checked the parking lot three times…"* (Anomaly)
  4. `f4` — *"…done this before. Checked for someone before."* (Deduction)

---

### Chapter 5: Identity Discrepancy
* **Device**: Laptop (Email Attachment / Photo Viewer)
* **Puzzle ID**: `ch5_puzzle_signature`
* **Goal**: Compare Raymond Holt's intake form photo metadata against the 2006 missing person composite.
* **Winning Field**: Tap **`Signature`**
* **Clue**: Zooming into the capital **H** in the signature reveals it matches Danny Marsh's 2006 handwriting sample, confirming Ray Holt's fake identity.

---

### Chapter 6: Recovering the Dashcam Footage
* **Device**: Laptop / Dashcam Player
* **Puzzle ID**: `ch6_puzzle_repair`
* **Prompt**: *"UNTITLED_07.mp4 — metadata timestamp field is corrupt. Enter the source timestamp (HH:MM) to repair."*
* **Answer**: **`23:47`**
* **Clue**: Scrubbing the Day-3 dashcam session reveals frame-info starting at 11:47 PM. Convert to 24-hour format: `23:47`.

---

### Chapter 7: The Field Notebook & Locked Folder
#### Puzzle 1: Page 1 Cipher Decode
* **Device**: Notebook
* **Puzzle ID**: `ch7_decode_page1`
* **Prompt**: *"Page 1's shorthand repeats one two-letter mark before every signature reference. Whose initials are they?"*
* **Answer**: **`rh`** (Ray Holt)

#### Puzzle 2: Laptop Locked Folder
* **Device**: Laptop (Desktop Folder)
* **Puzzle ID**: `ch7_puzzle_locked_folder`
* **Prompt**: *"Locked folder search: Enter the surname the archive clerk named in the notebook."*
* **Answer**: **`reid`**
* **Reward**: Opens `remediation_1999_signed.pdf`, uncovering T. Reid's (Sam's parent's) signature on the mill remediation report.

---

### Chapter 8: "Everything Connects" Timeline
* **Device**: System / Evidence Board
* **Puzzle ID**: `ch8_timeline`
* **Goal**: Drag the 5 items gathered from across all 5 devices into exact chronological sequence.
* **Correct Order**:
  1. `t_remediation` — **1999**: Remediation report signed (Laptop)
  2. `t_drowning` — **2006**: Danny Marsh "drowning" (Browser)
  3. `t_investigation` — **8 months ago**: Illness-cluster investigation begins (Notebook)
  4. `t_confrontation` — **3 weeks ago**: Day-3 dashcam confrontation (Dashcam)
  5. `t_present` — **Present**: Unit 114 opened (GPS)

---

### Chapter 9: Tracing the Burner
* **Device**: Phone (Messages)
* **Puzzle ID**: `ch9_trace_puzzle`
* **Prompt**: *"The burner number traces to a prepaid card. Where was it bought?"*
* **Answer**: **`fenn's diner`**
* **Clue**: Cross-reference Ray Holt's register receipts in the diner stakeout memo.

---

### Chapter 10: Endgame Evidence Curation & Endings

During Chapter 10, you review accumulated evidence grouped by party and select which items to include in the final case file:

```
[Group 1: Re: Ray Holt / Danny Marsh]
• ray_dob       — DOB Mismatch
• ray_gps       — Diner GPS Watch
• ray_texts     — Phone Text Log
• ray_dashcam   — Day-3 Dashcam Clip

[Group 2: Re: Ellen Grant]
• ellen_canal     — Notebook Decoded Entry
• ellen_final_clip — Canal Dashcam Clip
• ellen_illness   — Low Row Medical Records
• ellen_coverup   — 20yr Cover-Up Signatures

[Group 3: Re: Sam's Own Family]
• sam_father    — T. Reid Remediation Signature
• sam_complicit — Reid Co-signing Cover-Up
```

#### Ending Decision Matrix

- 🏆 **Ending A — Full Exposure**
  - **Requirement**: Include ALL 10 evidence items (Ray + Ellen + Sam's Family).
  - **Outcome**: Both Ray's identity fraud and Ellen Grant's 20-year cover-up are exposed. Full public justice, bittersweet resolution.

- ⚖️ **Ending B — Quiet Fix**
  - **Requirement**: Omit some Ray/Ellen evidence, but INCLUDE Sam's Family evidence (`sam_father` / `sam_complicit`).
  - **Outcome**: Private settlement forces cleanup without destroying Ray's new life.

- 🔒 **Ending C — Too Close (Hidden Ending)**
  - **Requirement**: EXCLUDE Sam's Family evidence (`sam_father` / `sam_complicit`).
  - **Outcome**: Sam protects their late parent's name. Case against Ellen weakens. Unresolved, haunting conclusion: *"Some names you don't touch."*
