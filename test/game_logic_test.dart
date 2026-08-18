import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:neon_rush/core/storage/game_data_provider.dart';

void main() {
  test('GameDataNotifier saves high score and adds coins correctly', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    
    final notifier = GameDataNotifier(prefs);
    
    // Test initial state
    expect(notifier.state.highScore, 0);
    expect(notifier.state.totalCoins, 0);
    
    // Test high score update
    notifier.saveHighScore(150);
    expect(notifier.state.highScore, 150);
    
    // Test adding coins
    notifier.addCoins(50);
    expect(notifier.state.totalCoins, 50);
  });
}
