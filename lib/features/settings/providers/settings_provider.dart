import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flow/core/constants.dart';

class SettingsState {
  final bool soundEnabled;
  final bool hapticsEnabled;
  final bool darkMode;
  final int focusDuration;
  final int shortBreakDuration;
  final int longBreakDuration;

  SettingsState({
    this.soundEnabled = true,
    this.hapticsEnabled = true,
    this.darkMode = true,
    this.focusDuration = AppConstants.defaultFocusTime,
    this.shortBreakDuration = AppConstants.defaultShortBreakTime,
    this.longBreakDuration = AppConstants.defaultLongBreakTime,
  });

  SettingsState copyWith({
    bool? soundEnabled,
    bool? hapticsEnabled,
    bool? darkMode,
    int? focusDuration,
    int? shortBreakDuration,
    int? longBreakDuration,
  }) {
    return SettingsState(
      soundEnabled: soundEnabled ?? this.soundEnabled,
      hapticsEnabled: hapticsEnabled ?? this.hapticsEnabled,
      darkMode: darkMode ?? this.darkMode,
      focusDuration: focusDuration ?? this.focusDuration,
      shortBreakDuration: shortBreakDuration ?? this.shortBreakDuration,
      longBreakDuration: longBreakDuration ?? this.longBreakDuration,
    );
  }
}

class SettingsNotifier extends StateNotifier<SettingsState> {
  SettingsNotifier() : super(SettingsState()) {
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    state = SettingsState(
      soundEnabled: prefs.getBool('soundEnabled') ?? true,
      hapticsEnabled: prefs.getBool('hapticsEnabled') ?? true,
      darkMode: prefs.getBool('darkMode') ?? true,
      focusDuration: prefs.getInt('focusDuration') ?? AppConstants.defaultFocusTime,
      shortBreakDuration: prefs.getInt('shortBreakDuration') ?? AppConstants.defaultShortBreakTime,
      longBreakDuration: prefs.getInt('longBreakDuration') ?? AppConstants.defaultLongBreakTime,
    );
  }

  Future<void> toggleSound() async {
    state = state.copyWith(soundEnabled: !state.soundEnabled);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('soundEnabled', state.soundEnabled);
  }

  Future<void> toggleHaptics() async {
    state = state.copyWith(hapticsEnabled: !state.hapticsEnabled);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('hapticsEnabled', state.hapticsEnabled);
  }

  Future<void> toggleDarkMode() async {
    state = state.copyWith(darkMode: !state.darkMode);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('darkMode', state.darkMode);
  }

  Future<void> updateDuration(String type, int minutes) async {
    final prefs = await SharedPreferences.getInstance();
    if (type == 'focus') {
      state = state.copyWith(focusDuration: minutes);
      await prefs.setInt('focusDuration', minutes);
    } else if (type == 'shortBreak') {
      state = state.copyWith(shortBreakDuration: minutes);
      await prefs.setInt('shortBreakDuration', minutes);
    } else if (type == 'longBreak') {
      state = state.copyWith(longBreakDuration: minutes);
      await prefs.setInt('longBreakDuration', minutes);
    }
  }
}

final settingsProvider = StateNotifierProvider<SettingsNotifier, SettingsState>((ref) {
  return SettingsNotifier();
});
