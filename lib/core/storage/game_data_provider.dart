import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'storage_service.dart';

final gameDataProvider = StateNotifierProvider<GameDataNotifier, GameDataState>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return GameDataNotifier(prefs);
});

class GameDataState {
  final int highScore;
  final int totalCoins;

  GameDataState({required this.highScore, required this.totalCoins});

  GameDataState copyWith({int? highScore, int? totalCoins}) {
    return GameDataState(
      highScore: highScore ?? this.highScore,
      totalCoins: totalCoins ?? this.totalCoins,
    );
  }
}

class GameDataNotifier extends StateNotifier<GameDataState> {
  final SharedPreferences _prefs;

  static const _highScoreKey = 'high_score';
  static const _totalCoinsKey = 'total_coins';

  GameDataNotifier(this._prefs) : super(GameDataState(
    highScore: _prefs.getInt(_highScoreKey) ?? 0,
    totalCoins: _prefs.getInt(_totalCoinsKey) ?? 0,
  ));

  void saveHighScore(int newScore) {
    if (newScore > state.highScore) {
      _prefs.setInt(_highScoreKey, newScore);
      state = state.copyWith(highScore: newScore);
    }
  }

  void addCoins(int newCoins) {
    final updatedCoins = state.totalCoins + newCoins;
    _prefs.setInt(_totalCoinsKey, updatedCoins);
    state = state.copyWith(totalCoins: updatedCoins);
  }

  void spendCoins(int amount) {
    if (state.totalCoins >= amount) {
      final updatedCoins = state.totalCoins - amount;
      _prefs.setInt(_totalCoinsKey, updatedCoins);
      state = state.copyWith(totalCoins: updatedCoins);
    }
  }
}
