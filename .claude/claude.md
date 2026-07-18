# Unit 114 — Working Rules

Multi-device mystery-thriller game. 26 UI screens already built with mock data
(`lib/screens/s01..s26`). Backend/logic is being wired behind them per
`../DOCS/{TRD,PRD,gameplay_design,design,story}.md`.

## Toolchain (do not "fix" — these pins are deliberate)
- Dart 3.10.3 / Flutter 3.38.4. Codegen deps left as `any` so the solver threads
  the analyzer/source_gen window; `path_provider_foundation` pinned `<2.5.0`
  (2.5+ pulls `objective_c`, whose native build hook breaks build_runner on this
  SDK). See memory `unit114-dep-resolution`.
- Persistence: `isar_community` (maintained fork), not abandoned `isar`.
- Codegen: `dart run build_runner build --delete-conflicting-outputs`.

## Code rules
- **Use Serena's symbol search to locate code before reading full files.** Fall
  back to full reads only when the symbol map is insufficient.
- **Targeted edits only** (str_replace / diffs). Never rewrite a full file when
  only part changed.
- **Don't re-read a file already read this session** unless it's been modified.
- **Prefer generated code** (freezed / riverpod_generator / isar_community_generator)
  over hand-written boilerplate. Write annotated classes; let build_runner emit
  `*.g.dart` / `*.freezed.dart`. Never hand-edit generated files.
- Don't rewrite the existing UI — wire real state behind it, screen group by group.

## Architecture (TRD §2)
```
lib/core/story_engine/  JSON node-graph loader, resolver, condition evaluator
lib/core/persistence/   Isar GameSave schema + repository
lib/core/state/         Riverpod providers (flags, unlocks, viewed nodes)
assets/story_data/      JSON per chapter (Ch1-2 only for the vertical slice)
```

## Token-budget discipline
- Serena symbol search / repomix map (`unit114_flutter/repomix-map.md`) before any
  full-file read; read only the symbol's range when possible.
- Don't re-read unmodified files; don't re-run builds/tests that nothing invalidated.
- Batch independent shell commands into one call; keep command output filtered
  (`tail`/`grep`) instead of dumping full logs.
- Work in small committed increments; update `.claude/PROGRESS.md` after each.
- If context is running low: stop at the next clean checkpoint (committed, tests
  green), write exact resume instructions in PROGRESS.md, and end the session.
