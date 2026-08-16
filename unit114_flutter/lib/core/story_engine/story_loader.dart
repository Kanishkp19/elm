import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'story_node.dart';

/// Loads and parses chapter story JSON from the asset bundle.
///
/// Each chapter file is a JSON array of node objects. Kept separate from
/// [StoryEngine] so the engine stays pure/testable and the loader owns all I/O.
class StoryLoader {
  const StoryLoader();

  /// Chapter files shipped in the current build (Ch1-10, full story).
  static const chapterAssets = <String>[
    'assets/story_data/chapter_01.json',
    'assets/story_data/chapter_02.json',
    'assets/story_data/chapter_03.json',
    'assets/story_data/chapter_04.json',
    'assets/story_data/chapter_05.json',
    'assets/story_data/chapter_06.json',
    'assets/story_data/chapter_07.json',
    'assets/story_data/chapter_08.json',
    'assets/story_data/chapter_09.json',
    'assets/story_data/chapter_10.json',
  ];

  Future<List<StoryNode>> loadNodes(List<String> assetPaths) async {
    final nodes = <StoryNode>[];
    for (final path in assetPaths) {
      final raw = await rootBundle.loadString(path);
      final decoded = jsonDecode(raw);
      if (decoded is! List) {
        throw FormatException('Story file $path must be a JSON array');
      }
      for (final item in decoded) {
        nodes.add(StoryNode.fromJson(item as Map<String, dynamic>));
      }
    }
    return nodes;
  }

  /// Convenience: load the full slice defined by [chapterAssets].
  Future<List<StoryNode>> loadSlice() => loadNodes(chapterAssets);
}
