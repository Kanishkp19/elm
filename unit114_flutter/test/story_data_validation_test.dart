import 'dart:convert';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:unit114/core/puzzles/puzzle_spec.dart';
import 'package:unit114/core/story_engine/story_engine.dart';
import 'package:unit114/core/story_engine/story_node.dart';

/// Validates the authored story JSON as data (not engine logic):
/// referential integrity, no orphaned flags, and full reachability by
/// fixpoint simulation from a fresh GameState.
///
/// Reads the asset files straight from disk so pure `dart test` works
/// without a Flutter asset bundle.
List<StoryNode> _loadAll() {
  final dir = Directory('assets/story_data');
  final files = dir
      .listSync()
      .whereType<File>()
      .where((f) => f.path.endsWith('.json'))
      .toList()
    ..sort((a, b) => a.path.compareTo(b.path));
  final nodes = <StoryNode>[];
  for (final f in files) {
    final decoded = jsonDecode(f.readAsStringSync()) as List;
    nodes.addAll(
        decoded.map((e) => StoryNode.fromJson(e as Map<String, dynamic>)));
  }
  return nodes;
}

void main() {
  final nodes = _loadAll();
  final ids = {for (final n in nodes) n.nodeId};

  test('node ids are unique across all chapters', () {
    expect(ids.length, nodes.length,
        reason: 'duplicate node_id across chapter files');
  });

  test('every node-id reference points to a node that exists', () {
    final missing = <String>[];
    for (final n in nodes) {
      for (final ref in [
        ...n.unlockCondition.requiresNodesViewed,
        ...n.onViewEffects.unlockNodes,
        ...?n.onViewEffects.pinToBoard?.connectsTo,
      ]) {
        if (!ids.contains(ref)) missing.add('${n.nodeId} -> $ref');
      }
    }
    expect(missing, isEmpty, reason: 'dangling node references');
  });

  test('no orphaned flags: every required flag is set by some node', () {
    final setFlags = {for (final n in nodes) ...n.onViewEffects.setFlags};
    final orphaned = <String>[];
    for (final n in nodes) {
      for (final f in n.unlockCondition.requiresFlags) {
        if (!setFlags.contains(f)) orphaned.add('${n.nodeId} requires $f');
      }
    }
    expect(orphaned, isEmpty, reason: 'flags required but never set');
  });

  test('every required device is unlocked by some node', () {
    final unlocked = {for (final n in nodes) ...n.onViewEffects.unlockDevices};
    final orphaned = <String>[];
    for (final n in nodes) {
      for (final d in n.unlockCondition.requiresDevices) {
        if (!unlocked.contains(d)) orphaned.add('${n.nodeId} requires $d');
      }
    }
    expect(orphaned, isEmpty, reason: 'devices required but never unlocked');
  });

  test('all nodes reachable from a fresh game (fixpoint over views)', () {
    final engine = StoryEngine(nodes);
    var state = const GameState();
    var progressed = true;
    while (progressed) {
      progressed = false;
      for (final n in nodes) {
        if (!state.viewedNodeIds.contains(n.nodeId) &&
            engine.isUnlocked(n.nodeId, state)) {
          state = engine.applyView(n.nodeId, state).state;
          progressed = true;
        }
      }
    }
    final unreachable =
        ids.difference(state.viewedNodeIds).toList()..sort();
    expect(unreachable, isEmpty,
        reason: 'nodes that can never unlock from a fresh save');
  });

  test('Ch.8 "everything connects" puzzle: all five sources reachable', () {
    // The five-item timeline draws one item from each device. Assert the
    // source nodes exist AND the puzzle gates on the flags they set.
    const sources = {
      'ch7_remediation_doc': 'found_reid_signature', // 1999 report (laptop)
      'ch4_search_drowning': 'saw_drowning_article', // 2006 date (browser)
      'ch6_dashcam_day3': 'has_dashcam_timestamp', // Day-3 (dashcam)
      'ch3_gps_pin_03': 'saw_hr_spike', // GPS pin (smartwatch)
      'ch7_decode_page3': 'saw_grant_pattern', // notebook Page 3
    };
    for (final id in sources.keys) {
      expect(ids, contains(id), reason: 'missing Ch8 timeline source $id');
    }

    final timeline = nodes.firstWhere((n) => n.nodeId == 'ch8_timeline');
    for (final flag in sources.values) {
      expect(timeline.unlockCondition.requiresFlags, contains(flag),
          reason: 'ch8_timeline must gate on $flag');
    }
  });

  test('all three endings are reachable and mutually exclusive by flag', () {
    // Reachability != shown in one playthrough: Group 7 picks the ending at
    // runtime from curation choices, so all three must be graph-reachable.
    for (final id in ['ch10_ending_a', 'ch10_ending_b', 'ch10_ending_c']) {
      final n = nodes.firstWhere((x) => x.nodeId == id);
      expect(n.unlockCondition.requiresFlags, contains('ch10_confrontation_done'));
      expect(n.onViewEffects.setFlags, contains('ch10_complete'));
    }
    final endFlags = [
      for (final id in ['ch10_ending_a', 'ch10_ending_b', 'ch10_ending_c'])
        nodes
            .firstWhere((x) => x.nodeId == id)
            .onViewEffects
            .setFlags
            .firstWhere((f) => f.endsWith('_reached')),
    ];
    expect(endFlags.toSet().length, 3, reason: 'each ending needs its own flag');
  });

  test('every registered puzzle spec has a matching story node', () {
    for (final specId in puzzleSpecs.keys) {
      expect(ids, contains(specId),
          reason: 'puzzle spec $specId has no node in the story graph');
    }
  });
}
