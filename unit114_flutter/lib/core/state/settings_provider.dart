import 'package:flutter_riverpod/flutter_riverpod.dart';

class SettingsState {
  final double textScaleFactor;
  final double musicVolume;
  final double sfxVolume;
  final bool showHints;
  final bool hapticFeedback;
  final bool notificationSound;

  const SettingsState({
    this.textScaleFactor = 1.0,
    this.musicVolume = 0.6,
    this.sfxVolume = 0.8,
    this.showHints = true,
    this.hapticFeedback = true,
    this.notificationSound = true,
  });

  SettingsState copyWith({
    double? textScaleFactor,
    double? musicVolume,
    double? sfxVolume,
    bool? showHints,
    bool? hapticFeedback,
    bool? notificationSound,
  }) {
    return SettingsState(
      textScaleFactor: textScaleFactor ?? this.textScaleFactor,
      musicVolume: musicVolume ?? this.musicVolume,
      sfxVolume: sfxVolume ?? this.sfxVolume,
      showHints: showHints ?? this.showHints,
      hapticFeedback: hapticFeedback ?? this.hapticFeedback,
      notificationSound: notificationSound ?? this.notificationSound,
    );
  }
}

class SettingsNotifier extends Notifier<SettingsState> {
  @override
  SettingsState build() => const SettingsState();

  void setTextScale(double scale) => state = state.copyWith(textScaleFactor: scale);
  void setMusicVolume(double vol) => state = state.copyWith(musicVolume: vol);
  void setSfxVolume(double vol) => state = state.copyWith(sfxVolume: vol);
  void setShowHints(bool val) => state = state.copyWith(showHints: val);
  void setHaptic(bool val) => state = state.copyWith(hapticFeedback: val);
  void setNotificationSound(bool val) => state = state.copyWith(notificationSound: val);
}

final settingsProvider = NotifierProvider<SettingsNotifier, SettingsState>(
  SettingsNotifier.new,
);
