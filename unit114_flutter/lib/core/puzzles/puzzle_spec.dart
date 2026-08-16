/// Puzzle specifications (TRD §5): one spec per authored puzzle node.
///
/// The story JSON schema intentionally carries no puzzle payload (writers own
/// narrative, not mechanics), so specs are registered here keyed by node_id —
/// the same pattern as the screens' presentation maps. Solving a puzzle views
/// its node, which fires the authored on_view_effects.
library;

/// Marker for the four puzzle mechanics (TRD §5).
sealed class PuzzleSpec {
  const PuzzleSpec({required this.nodeId, required this.hints});

  /// The story node whose on_view_effects fire on solve.
  final String nodeId;

  /// Tiered hint copy; index = tier - 1. Three tiers per design.
  final List<String> hints;
}

/// Pinch-zoom photo/document with an EXIF-style overlay; solved when the
/// player taps the correct field. (Ch5 signature comparison.)
class PhotoMetadataSpec extends PuzzleSpec {
  const PhotoMetadataSpec({
    required super.nodeId,
    required super.hints,
    required this.fields,
    required this.correctField,
  });

  /// Field label → displayed value.
  final Map<String, String> fields;
  final String correctField;
}

/// Waveform fragments as draggable chips; solved when the chip order matches.
class AudioReconstructionSpec extends PuzzleSpec {
  const AudioReconstructionSpec({
    required super.nodeId,
    required super.hints,
    required this.fragments,
    required this.correctOrder,
  });

  /// Fragment id → short transcript/teaser shown on the chip.
  final Map<String, String> fragments;
  final List<String> correctOrder;
}

/// Drag-and-drop items into chronological order; items span devices by design.
class TimelineSortSpec extends PuzzleSpec {
  const TimelineSortSpec({
    required super.nodeId,
    required super.hints,
    required this.items,
    required this.correctOrder,
  });

  /// Item id → display label (source device noted in the label).
  final Map<String, String> items;
  final List<String> correctOrder;
}

/// Free-text answer discovered on another device (cipher key, timestamp,
/// redaction legend). Case/whitespace-insensitive match.
class CipherDecodeSpec extends PuzzleSpec {
  const CipherDecodeSpec({
    required super.nodeId,
    required super.hints,
    required this.prompt,
    required this.answer,
  });

  final String prompt;
  final String answer;

  bool matches(String input) =>
      input.trim().toLowerCase() == answer.trim().toLowerCase();
}

/// Registry of authored puzzles (Ch1-6 slice). Ch7+ puzzles register here as
/// their chapters' JSON lands.
const puzzleSpecs = <String, PuzzleSpec>{
  // Ch2 — match redacted billing codes against the legend from another email.
  'ch2_puzzle_redaction': CipherDecodeSpec(
    nodeId: 'ch2_puzzle_redaction',
    prompt: 'The redacted code 44-C repeats on every Low Row entry. '
        'Per the legend email, what does it stand for?',
    answer: 'remediation',
    hints: [
      'The legend is in a different email than the billing summary.',
      "The code appears only on entries dated after the mill's closure.",
      "It's an 11-letter word for 'cleanup' — starts with R.",
    ],
  ),
  // Ch5 — signature comparison: the DOB field is the tell.
  'ch5_puzzle_signature': PhotoMetadataSpec(
    nodeId: 'ch5_puzzle_signature',
    fields: {
      'Name': 'Raymond A. Holt',
      'DOB': 'March 4, 1991',
      'Address': "Fenn's Diner apt. above, Millhaven",
      'Signature': 'Handwritten — compare to 2006 composite',
    },
    correctField: 'Signature',
    hints: [
      'The county birth index has no Raymond Holt born in 1991.',
      'The 2006 missing-person composite included a handwriting sample.',
      'Zoom both signatures. Look at the capital H.',
    ],
  ),
  // Ch6 — three-device repair: the dashcam frame-info timestamp.
  'ch6_puzzle_repair': CipherDecodeSpec(
    nodeId: 'ch6_puzzle_repair',
    prompt: 'UNTITLED_07.mp4 — metadata timestamp field is corrupt. '
        'Enter the source timestamp (HH:MM) to repair.',
    answer: '23:47',
    hints: [
      'The dashcam Day-3 session covers the missing window.',
      'Toggle frame-info while scrubbing the flagged session.',
      'The session starts at 11:47 PM — enter it as 24-hour time.',
    ],
  ),
  // Audio reconstruction — the s09 voice-memo puzzle. Fragments from the Ch3
  // stakeout memo, scrambled; correct order restores the sentence flow.
  'ch3_voice_memo_stakeout': AudioReconstructionSpec(
    nodeId: 'ch3_voice_memo_stakeout',
    fragments: {
      'f1': '"Okay. Day three."',
      'f2': '"He closes at eleven…"',
      'f3': '"…checked the parking lot three times…"',
      'f4': '"…done this before. Checked for someone before."',
    },
    correctOrder: ['f1', 'f2', 'f3', 'f4'],
    hints: [
      'It starts with a date stamp, like every memo.',
      'The parking-lot detail comes before the conclusion it leads to.',
      'Order: day marker → routine → anomaly → what it means.',
    ],
  ),
  // Timeline sort — placeholder registration for the Ch8 five-item puzzle;
  // items reference nodes across all five devices per the content doc.
  'ch8_timeline': TimelineSortSpec(
    nodeId: 'ch8_timeline',
    items: {
      't_remediation': '1999 — Remediation report signed (laptop)',
      't_drowning': '2006 — Danny Marsh "drowning" (browser)',
      't_investigation': '8 months ago — Illness-cluster investigation begins (notebook)',
      't_confrontation': '3 weeks ago — Day-3 dashcam confrontation (dashcam)',
      't_present': 'Present — Unit 114 opened (GPS)',
    },
    correctOrder: [
      't_remediation', 't_drowning', 't_investigation',
      't_confrontation', 't_present',
    ],
    hints: [
      'Start with the oldest paper record.',
      'The confrontation happened after the investigation began.',
      'Cover-up → staged death → investigation → confrontation → now.',
    ],
  ),
  // Ch7 — build the shorthand cipher key from the repeated marks.
  'ch7_decode_page1': CipherDecodeSpec(
    nodeId: 'ch7_decode_page1',
    prompt: "Page 1's shorthand repeats one two-letter mark before every "
        'signature reference. Decode it — whose initials are they?',
    answer: 'rh',
    hints: [
      'The notebook is about one person more than any other.',
      "It's an initials pair, not a word.",
      "Ray Holt — enter his initials.",
    ],
  ),
  // Ch7 — locked folder opens on the surname from decoded Page 2.
  'ch7_puzzle_locked_folder': CipherDecodeSpec(
    nodeId: 'ch7_puzzle_locked_folder',
    prompt: 'Locked folder — filename search. Enter the surname the archive '
        'clerk named in the notebook.',
    answer: 'reid',
    hints: [
      'Page 2 recorded a name Jess "wasn\'t expecting".',
      'It appears in brackets in the decoded text.',
      "It's Sam's own surname.",
    ],
  ),
  // Ch9 — trace the burner number to where the prepaid card was sold.
  'ch9_trace_puzzle': CipherDecodeSpec(
    nodeId: 'ch9_trace_puzzle',
    prompt: 'The burner number traces to a prepaid card. Where was it bought?',
    answer: "fenn's diner",
    hints: [
      'The voice memo mentions Ray counting the drawer each night.',
      'Prepaid cards are sold at the counter of that same business.',
      "Fenn's Diner.",
    ],
  ),
};
