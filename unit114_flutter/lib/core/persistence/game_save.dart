import 'package:flutter/foundation.dart';
import 'package:isar_community/isar.dart';

part 'game_save.g.dart';

/// Persisted save state (TRD §4). Single-row collection: there is exactly one
/// active save (id = [singletonId]); "New Game" clears and rewrites it.
///
/// Isar can't store Sets or Maps directly, so:
/// - engine Sets persist as List<String> (mapper in save_repository.dart),
/// - dialogueChoicesMade / hintTiersUsedPerPuzzle persist as parallel
///   key/value lists, embedded via [StringIntEntry]/[StringStringEntry].
@collection
class GameSave {
  static const singletonId = 0;

  Id id = singletonId;

  int currentChapter = 1;
  List<String> unlockedDevices = [];
  List<String> viewedNodeIds = [];
  List<String> setFlags = [];
  List<BoardPin> boardPins = [];
  List<BoardConnection> boardConnections = [];
  List<StringStringEntry> dialogueChoicesMade = [];
  List<StringIntEntry> hintTiersUsedPerPuzzle = [];
  String lastActiveScreen = '/';

  /// Story-triggered board reorganizations already animated+applied (TRD §7),
  /// so each plays exactly once even across restarts.
  List<String> appliedBoardReorgs = [];
}

/// A pinned clue on the evidence board; exact position persists (TRD §7).
@embedded
class BoardPin {
  String nodeId = '';
  String label = '';
  double x = 0;
  double y = 0;
}

/// A string between two pins on the board.
@embedded
class BoardConnection {
  String fromNodeId = '';
  String toNodeId = '';
}

/// Map entry stand-ins (Isar has no Map support).
@embedded
class StringStringEntry {
  String key = '';
  String value = '';
}

@embedded
class StringIntEntry {
  String key = '';
  int value = 0;
}
