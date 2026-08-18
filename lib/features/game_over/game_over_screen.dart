import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/storage/game_data_provider.dart';

class GameOverScreen extends ConsumerWidget {
  final int score;
  final int coins;
  final VoidCallback onPlayAgain;
  final VoidCallback onHome;

  const GameOverScreen({
    super.key,
    required this.score,
    required this.coins,
    required this.onPlayAgain,
    required this.onHome,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gameData = ref.watch(gameDataProvider);
    final isNewHighScore = score > gameData.highScore && score > 0;

    return Container(
      color: Colors.black87,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'GAME OVER',
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                color: Colors.red,
              ),
            ),
            const SizedBox(height: 20),
            if (isNewHighScore)
              Text(
                'NEW HIGH SCORE!',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Colors.yellow,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
            const SizedBox(height: 20),
            Text(
              'SCORE: $score',
              style: Theme.of(context).textTheme.displayMedium,
            ),
            Text(
              'BEST: ${isNewHighScore ? score : gameData.highScore}',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.monetization_on, color: Colors.yellow),
                const SizedBox(width: 8),
                Text(
                  '+$coins',
                  style: Theme.of(context).textTheme.displayMedium,
                ),
              ],
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: onPlayAgain,
              child: const Text('PLAY AGAIN'),
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: onHome,
              child: Text(
                'MAIN MENU',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Colors.white70,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
