/// Resolves which of the three endings (A, B, C) the player reached based on
/// the evidence items included in the final endgame curation (TRD §5).
class EndingResolver {
  const EndingResolver();

  /// Returns 'a', 'b', or 'c'.
  static String resolve(Set<String> includedEvidenceIds) {
    // If the Sam/Family evidence item is excluded, trigger Ending C ("Too Close")
    final excludedSamFamily = !includedEvidenceIds.contains('sam_father') &&
        !includedEvidenceIds.contains('sam_complicit');
    if (excludedSamFamily) {
      return 'c';
    }

    // Required items for Full Exposure (Ending A)
    const requiredForA = {
      'ray_dob',
      'ray_gps',
      'ray_texts',
      'ray_dashcam',
      'ellen_canal',
      'ellen_final_clip',
      'ellen_illness',
      'ellen_coverup',
      'sam_father',
      'sam_complicit',
    };

    final hasAllForA = requiredForA.every(includedEvidenceIds.contains);
    if (hasAllForA) {
      return 'a';
    }

    // Otherwise, Ending B ("Quiet Fix")
    return 'b';
  }
}
