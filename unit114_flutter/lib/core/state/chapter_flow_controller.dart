import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'game_controller.dart';

/// Flow transition state for chapter transitions / auto-navigation.
class ChapterFlowController extends Notifier<void> {
  @override
  void build() {
    // Listen to flags to trigger side effects when new chapter flags land.
    ref.listen(gameControllerProvider, (previous, next) {
      final prevFlags = previous?.value?.flags ?? const <String>{};
      final nextFlags = next.value?.flags ?? const <String>{};

      // If a new flag was set that triggers a transition, handle it
      if (nextFlags.length > prevFlags.length) {
        // Additional side effects can be hooked here if needed
      }
    });
  }
}

final chapterFlowControllerProvider = NotifierProvider<ChapterFlowController, void>(
  ChapterFlowController.new,
);
