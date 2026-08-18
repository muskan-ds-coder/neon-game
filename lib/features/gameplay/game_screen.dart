import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../game/neon_rush_game.dart';
import '../../core/storage/game_data_provider.dart';
import '../../core/storage/shop_provider.dart';
import '../../core/storage/achievements_provider.dart';
import '../../core/storage/settings_provider.dart';
import '../../core/constants/constants.dart';
import '../game_over/game_over_screen.dart';

class GameScreen extends ConsumerStatefulWidget {
  const GameScreen({super.key});

  @override
  ConsumerState<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends ConsumerState<GameScreen> {
  late final NeonRushGame _game;
  bool _isGameOver = false;

  Color _getSkinColor(String skinId) {
    switch (skinId) {
      case 'purple': return GameConstants.neonMagenta;
      case 'gold': return GameConstants.neonYellow;
      case 'crimson': return GameConstants.neonRed;
      case 'default':
      default:
        return GameConstants.neonCyan;
    }
  }

  @override
  void initState() {
    super.initState();
    final selectedSkinId = ref.read(shopProvider).selectedSkinId;
    final settings = ref.read(settingsProvider);
    
    _game = NeonRushGame(
      skinColor: _getSkinColor(selectedSkinId),
      hapticsEnabled: settings.hapticsEnabled,
      soundEnabled: settings.soundEnabled,
    )
      ..onGameOver = () {
        setState(() {
          _isGameOver = true;
        });
        // Save score and coins
        ref.read(gameDataProvider.notifier).saveHighScore(_game.score.toInt());
        ref.read(gameDataProvider.notifier).addCoins(_game.coins);
        
        // Evaluate achievements
        final currentCoins = ref.read(gameDataProvider).totalCoins;
        ref.read(achievementsProvider.notifier).evaluateAchievements(
          _game.score.toInt(), 
          currentCoins,
        );
      };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // The Game
          GameWidget(game: _game),
          
          // HUD (Heads Up Display)
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Score
                  ValueListenableBuilder<int>(
                    valueListenable: _game.scoreNotifier,
                    builder: (context, score, child) {
                      return Text(
                        'SCORE\n$score',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      );
                    },
                  ),
                  // Coins
                  ValueListenableBuilder<int>(
                    valueListenable: _game.coinsNotifier,
                    builder: (context, coins, child) {
                      return Row(
                        children: [
                          const Icon(Icons.monetization_on, color: Colors.yellow),
                          const SizedBox(width: 4),
                          Text(
                            '$coins',
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ),

          // Game Over Overlay
          if (_isGameOver)
            Positioned.fill(
              child: GameOverScreen(
                score: _game.score.toInt(),
                coins: _game.coins,
                onPlayAgain: () {
                  setState(() {
                    _isGameOver = false;
                  });
                  _game.resetGame();
                },
                onHome: () {
                  Navigator.of(context).pop();
                },
              ),
            ),
        ],
      ),
    );
  }
}
