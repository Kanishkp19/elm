import 'package:isar_community/isar.dart';
import '../story_engine/story_engine.dart';
import 'game_save.dart';

/// Owns the single [GameSave] row: load, save, autosave, and the mapping
/// between the engine's in-memory [GameState] (Sets) and Isar's Lists.
///
/// Autosave contract (TRD §4): callers invoke [autosaveOnNodeView] on every
/// node view, [saveScreen] on every navigation, and puzzle widgets call
/// [saveHintTier] per interaction. Each is a full row rewrite — the row is
/// tiny (a few KB of strings), so this is well under frame budget and far
/// simpler than dirty-tracking. // ponytail: full-row rewrite; delta-save if profiling ever says so
class SaveRepository {
  SaveRepository(this._isar);
  final Isar _isar;

  /// Opens (or creates) the singleton save row.
  Future<GameSave> load() async {
    final existing = await _isar.gameSaves.get(GameSave.singletonId);
    if (existing != null) return existing;
    final fresh = GameSave();
    await _isar.writeTxn(() => _isar.gameSaves.put(fresh));
    return fresh;
  }

  Future<void> save(GameSave save) =>
      _isar.writeTxn(() => _isar.gameSaves.put(save));

  /// "New Game": wipe and recreate.
  Future<GameSave> reset() async {
    final fresh = GameSave();
    await _isar.writeTxn(() => _isar.gameSaves.put(fresh));
    return fresh;
  }

  // ── Engine mapping ──────────────────────────────────────────────────────────

  /// Project the persisted row into the engine's immutable snapshot.
  static GameState toGameState(GameSave save) => GameState(
        flags: save.setFlags.toSet(),
        viewedNodeIds: save.viewedNodeIds.toSet(),
        unlockedDevices: save.unlockedDevices.toSet(),
      );

  /// Write an engine snapshot back into the row (other fields untouched).
  static void applyGameState(GameSave save, GameState state) {
    save.setFlags = state.flags.toList();
    save.viewedNodeIds = state.viewedNodeIds.toList();
    save.unlockedDevices = state.unlockedDevices.toList();
  }

  // ── Autosave triggers (TRD §4: node view, puzzle interaction, navigation) ──

  /// Fires on EVERY node view: applies the engine result and persists.
  Future<void> autosaveOnNodeView(GameSave save, GameState newState) async {
    applyGameState(save, newState);
    await this.save(save);
  }

  Future<void> saveScreen(GameSave save, String route) async {
    save.lastActiveScreen = route;
    await this.save(save);
  }

  Future<void> saveHintTier(GameSave save, String puzzleId, int tier) async {
    final entries = [...save.hintTiersUsedPerPuzzle]
      ..removeWhere((e) => e.key == puzzleId);
    entries.add(StringIntEntry()
      ..key = puzzleId
      ..value = tier);
    save.hintTiersUsedPerPuzzle = entries;
    await this.save(save);
  }

  Future<void> saveDialogueChoice(
      GameSave save, String choiceNodeId, String optionId) async {
    final entries = [...save.dialogueChoicesMade]
      ..removeWhere((e) => e.key == choiceNodeId);
    entries.add(StringStringEntry()
      ..key = choiceNodeId
      ..value = optionId);
    save.dialogueChoicesMade = entries;
    await this.save(save);
  }
}
