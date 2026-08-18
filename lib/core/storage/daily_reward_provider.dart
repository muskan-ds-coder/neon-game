import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'storage_service.dart';

final dailyRewardProvider = StateNotifierProvider<DailyRewardNotifier, DailyRewardState>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return DailyRewardNotifier(prefs);
});

class DailyRewardState {
  final int streak;
  final DateTime? lastClaimDate;
  final bool canClaimToday;

  DailyRewardState({
    required this.streak,
    this.lastClaimDate,
    required this.canClaimToday,
  });
}

class DailyRewardNotifier extends StateNotifier<DailyRewardState> {
  final SharedPreferences _prefs;

  static const _streakKey = 'reward_streak';
  static const _lastClaimKey = 'last_claim_date';

  DailyRewardNotifier(this._prefs) : super(_initialize(_prefs));

  static DailyRewardState _initialize(SharedPreferences prefs) {
    final lastClaimStr = prefs.getString(_lastClaimKey);
    DateTime? lastClaim;
    bool canClaim = true;

    if (lastClaimStr != null) {
      lastClaim = DateTime.parse(lastClaimStr);
      final now = DateTime.now();
      
      // If same day, can't claim
      if (now.year == lastClaim.year && now.month == lastClaim.month && now.day == lastClaim.day) {
        canClaim = false;
      }
      // If missed a day, reset streak
      else if (now.difference(lastClaim).inDays > 1) {
        prefs.setInt(_streakKey, 0); // reset
      }
    }

    return DailyRewardState(
      streak: prefs.getInt(_streakKey) ?? 0,
      lastClaimDate: lastClaim,
      canClaimToday: canClaim,
    );
  }

  int getRewardAmount() {
    final amounts = [50, 75, 100, 150, 200, 300, 500];
    int idx = state.streak % amounts.length;
    return amounts[idx];
  }

  int claimReward() {
    if (!state.canClaimToday) return 0;

    final amount = getRewardAmount();
    final newStreak = state.streak + 1;
    final now = DateTime.now();

    _prefs.setInt(_streakKey, newStreak);
    _prefs.setString(_lastClaimKey, now.toIso8601String());

    state = DailyRewardState(
      streak: newStreak,
      lastClaimDate: now,
      canClaimToday: false,
    );

    return amount;
  }
}
