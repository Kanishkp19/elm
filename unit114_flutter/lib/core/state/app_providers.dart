import 'package:flutter/foundation.dart';
import 'package:isar_community/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../persistence/game_save.dart';
import '../persistence/save_repository.dart';
import '../story_engine/story_engine.dart';
import '../story_engine/story_loader.dart';

part 'app_providers.g.dart';

/// App-wide Isar instance, opened once at startup (TRD §2). Screens never
/// touch this directly — they go through [GameController] / selectors.
/// Tests override this with a temp-directory instance.
@Riverpod(keepAlive: true)
Future<Isar> isar(Ref ref) async {
  if (kIsWeb) {
    return Isar.open([GameSaveSchema], directory: '');
  }
  final dir = await getApplicationDocumentsDirectory();
  return Isar.open([GameSaveSchema], directory: dir.path);
}

/// Repository over the singleton save row; depends on [isar].
@Riverpod(keepAlive: true)
Future<SaveRepository> saveRepository(Ref ref) async =>
    SaveRepository(await ref.watch(isarProvider.future));

/// Loads the Ch1-2 story slice once; the engine itself is pure/synchronous
/// after this point. Tests override with a hand-built graph.
@Riverpod(keepAlive: true)
Future<StoryEngine> storyEngine(Ref ref) async =>
    StoryEngine(await const StoryLoader().loadSlice());
