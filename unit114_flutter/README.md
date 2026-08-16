# Unit 114 — Flutter Mobile Application

The primary Flutter codebase for **Unit 114: A Multi-Device Mystery Thriller**.

## Requirements
- Flutter SDK `3.10.x` or newer
- Dart `3.0.x` or newer

## Commands

```bash
# Fetch pub dependencies
flutter pub get

# Run all 52 unit, widget, and story validation tests
flutter test

# Run the app locally
flutter run
```

## Structure
- `lib/core/` — Story engine, Isar persistence, Riverpod state controllers, puzzle specs, notifications, and ending resolver.
- `lib/screens/` — 26 device UI screens (`s01_main_menu.dart` through `s26_settings.dart`).
- `lib/theme/` — Theme tokens and custom component styling per device.
- `lib/widgets/` — Reusable components, puzzle widgets, and notification overlay.
- `assets/story_data/` — Chapters 1 through 10 story graph JSON files.
- `test/` — 9 test suites verifying story data integrity, game state, puzzles, and endings.
