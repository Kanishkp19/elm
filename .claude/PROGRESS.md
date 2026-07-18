# Progress — Unit 114 backend

## Done
- Toolchain: Dart 3.10.3-compatible codegen stack resolved & verified
  (`build_runner`, riverpod_generator, freezed, json_serializable,
  isar_community_generator all green; see memory `unit114-dep-resolution`).
- MCP: serena + dart added at project scope (`.mcp.json`); repomix map at
  `unit114_flutter/repomix-map.md` (~17k tokens, 31 files).
- **Group 1 — story engine: COMPLETE.** `lib/core/story_engine/`
  (story_node.dart freezed models, story_engine.dart pure evaluator,
  story_loader.dart asset loader), Ch1-2 slice JSON in `assets/story_data/`,
  11/11 tests in `test/story_engine_test.dart`.

## In progress
- **Group 2 — persistence layer** (Isar GameSave schema per TRD §4, repository,
  GameState↔GameSave mapper, autosave-on-node-view, kill/resume round-trip test
  + autosave-frequency test).

## Next steps (in order)
1. Finish Group 2, commit, update this file.
2. Group 3: Riverpod providers replacing mock data, phone screens first.
3. Group 4: evidence board persistence + reorganize animation triggers.
4. Group 5: PuzzleWidget interface + 4 puzzle types.
5. Group 6: flutter_local_notifications w/ randomized delays.
6. Group 7: endgame curation + branching endings.

## Open design decisions
- GameState (engine, in-memory Sets) vs GameSave (Isar, persisted Lists) kept
  separate by design; mapper bridges them (agreed with user before Group 2).

## RESUME HERE (if session ended)
- Group 2 files go in `unit114_flutter/lib/core/persistence/`.
- After schema changes run:
  `dart run build_runner build --delete-conflicting-outputs`.
- Keep `flutter test` green before each commit.
