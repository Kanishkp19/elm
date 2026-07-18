import 'dart:convert';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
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

  test('Ch.8 timeline items authored so far are reachable', () {
    // The five-item "everything connects" puzzle needs: the 2006 article
    // (ch4), the 1999 remediation report (ch7), the dashcam Day-3 timestamp
    // (ch6), a GPS pin (ch3), and Notebook Page 3 (ch7). Chapters 7+ are not
    // yet converted — assert the ones that exist, and this test will grow.
    const authored = ['ch4_search_drowning', 'ch3_gps_pin_03'];
    const pending = ['ch6_dashcam_day3']; // added with chapter_06.json
    for (final id in [...authored, if (ids.contains(pending.first)) ...pending]) {
      expect(ids, contains(id));
    }
  });
}
