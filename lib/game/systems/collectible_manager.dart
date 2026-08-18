import 'package:flame/components.dart';
import 'dart:math';

import '../neon_rush_game.dart';
import '../collectibles/coin.dart';
import '../powerups/powerup.dart';

class CollectibleManager extends Component with HasGameRef<NeonRushGame> {
  double _timer = 0;
  final Random _random = Random();
  double _spawnInterval = 1.0;

  @override
  void update(double dt) {
    super.update(dt);
    if (gameRef.isGameOver) return;

    _timer += dt;

    if (_timer >= _spawnInterval) {
      _timer = 0;
      _spawnCollectible();
    }
  }

  void _spawnCollectible() {
    final gameWidth = gameRef.size.x;
    final xPos = 40 + _random.nextDouble() * (gameWidth - 80);

    // 10% chance to spawn powerup, 90% coin
    if (_random.nextDouble() < 0.1) {
      final types = PowerUpType.values;
      final type = types[_random.nextInt(types.length)];
      final powerUp = PowerUp(type: type)..position = Vector2(xPos, -50);
      gameRef.world.add(powerUp);
    } else {
      // Spawn a line of coins
      final coinCount = 3 + _random.nextInt(4); // 3 to 6 coins
      for (int i = 0; i < coinCount; i++) {
        final coin = Coin()..position = Vector2(xPos, -50 - (i * 40.0));
        gameRef.world.add(coin);
      }
    }
  }
}
