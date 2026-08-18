import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/storage/game_data_provider.dart';
import '../gameplay/game_screen.dart';
import '../shop/shop_screen.dart';
import '../achievements/achievements_screen.dart';
import '../settings/settings_screen.dart';
import '../tutorial/tutorial_screen.dart';
import '../../core/storage/daily_reward_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gameData = ref.watch(gameDataProvider);
    final dailyReward = ref.watch(dailyRewardProvider);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'NEON RUSH',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.displayLarge,
              ),
              const SizedBox(height: 20),
              Text(
                'BEST SCORE: ${gameData.highScore}',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.monetization_on, color: Colors.yellow),
                  const SizedBox(width: 8),
                  Text(
                    '${gameData.totalCoins}',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ],
              ),
              if (dailyReward.canClaimToday) ...[
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: () {
                    final amount = ref.read(dailyRewardProvider.notifier).claimReward();
                    ref.read(gameDataProvider.notifier).addCoins(amount);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Claimed $amount coins!')),
                    );
                  },
                  icon: const Icon(Icons.card_giftcard, color: Colors.yellow),
                  label: const Text('CLAIM DAILY REWARD'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white10,
                  ),
                ),
              ],
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () {
                  final hasSeenTutorial = ref.read(tutorialProvider);
                  if (!hasSeenTutorial) {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => TutorialScreen(
                          onComplete: () {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(builder: (_) => const GameScreen()),
                            );
                          },
                        ),
                      ),
                    );
                  } else {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const GameScreen()),
                    );
                  }
                },
                child: const Text('PLAY NOW'),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const ShopScreen()),
                  );
                },
                child: const Text('SHOP'),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const AchievementsScreen()),
                  );
                },
                child: const Text('ACHIEVEMENTS'),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const SettingsScreen()),
                  );
                },
                child: const Text('SETTINGS'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
