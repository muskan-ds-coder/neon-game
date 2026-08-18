import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'storage_service.dart';

final achievementsProvider = StateNotifierProvider<AchievementsNotifier, AchievementsState>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return AchievementsNotifier(prefs);
});

class Achievement {
  final String id;
  final String title;
  final String description;

  const Achievement(this.id, this.title, this.description);
}

const List<Achievement> allAchievements = [
  Achievement('first_flight', 'First Flight', 'Play your first game'),
  Achievement('collector', 'Collector', 'Collect a total of 100 coins'),
  Achievement('high_scorer', 'High Scorer', 'Score over 1,000 points'),
];

class AchievementsState {
  final List<String> unlockedIds;

  AchievementsState({required this.unlockedIds});
}

class AchievementsNotifier extends StateNotifier<AchievementsState> {
  final SharedPreferences _prefs;
  static const _key = 'unlocked_achievements';

  AchievementsNotifier(this._prefs) : super(AchievementsState(
    unlockedIds: _prefs.getStringList(_key) ?? [],
  ));

  void checkAndUnlock(String id) {
    if (!state.unlockedIds.contains(id)) {
      final updatedList = [...state.unlockedIds, id];
      _prefs.setStringList(_key, updatedList);
      state = AchievementsState(unlockedIds: updatedList);
    }
  }

  void evaluateAchievements(int score, int totalCoins) {
    checkAndUnlock('first_flight');
    if (totalCoins >= 100) {
      checkAndUnlock('collector');
    }
    if (score >= 1000) {
      checkAndUnlock('high_scorer');
    }
  }
}
