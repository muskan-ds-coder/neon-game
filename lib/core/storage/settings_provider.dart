import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'storage_service.dart';

final settingsProvider = StateNotifierProvider<SettingsNotifier, SettingsState>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return SettingsNotifier(prefs);
});

class SettingsState {
  final bool soundEnabled;
  final bool musicEnabled;
  final bool hapticsEnabled;

  SettingsState({
    required this.soundEnabled,
    required this.musicEnabled,
    required this.hapticsEnabled,
  });

  SettingsState copyWith({
    bool? soundEnabled,
    bool? musicEnabled,
    bool? hapticsEnabled,
  }) {
    return SettingsState(
      soundEnabled: soundEnabled ?? this.soundEnabled,
      musicEnabled: musicEnabled ?? this.musicEnabled,
      hapticsEnabled: hapticsEnabled ?? this.hapticsEnabled,
    );
  }
}

class SettingsNotifier extends StateNotifier<SettingsState> {
  final SharedPreferences _prefs;

  static const _soundKey = 'sound_enabled';
  static const _musicKey = 'music_enabled';
  static const _hapticsKey = 'haptics_enabled';

  SettingsNotifier(this._prefs) : super(SettingsState(
    soundEnabled: _prefs.getBool(_soundKey) ?? true,
    musicEnabled: _prefs.getBool(_musicKey) ?? true,
    hapticsEnabled: _prefs.getBool(_hapticsKey) ?? true,
  ));

  void toggleSound() {
    final newValue = !state.soundEnabled;
    _prefs.setBool(_soundKey, newValue);
    state = state.copyWith(soundEnabled: newValue);
  }

  void toggleMusic() {
    final newValue = !state.musicEnabled;
    _prefs.setBool(_musicKey, newValue);
    state = state.copyWith(musicEnabled: newValue);
  }

  void toggleHaptics() {
    final newValue = !state.hapticsEnabled;
    _prefs.setBool(_hapticsKey, newValue);
    state = state.copyWith(hapticsEnabled: newValue);
  }
}
