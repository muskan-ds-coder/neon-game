import 'package:flame/components.dart';
import 'dart:math';

import '../neon_rush_game.dart';
import '../obstacles/obstacle.dart';
import '../../core/constants/constants.dart';

class ObstacleManager extends Component with HasGameRef<NeonRushGame> {
  double _timer = 0;
  final Random _random = Random();
  double _spawnInterval = 2.0;

  @override
  void update(double dt) {
    super.update(dt);
    if (gameRef.isGameOver) return;

    _timer += dt;

    // Adjust spawn interval based on scroll speed to keep distance roughly consistent
    _spawnInterval = 2.0 * (GameConstants.baseScrollSpeed / gameRef.scrollSpeed);
    // Clamp to a minimum interval to avoid impossible situations
    _spawnInterval = max(0.5, _spawnInterval);

    if (_timer >= _spawnInterval) {
      _timer = 0;
      _spawnObstacle();
    }
  }

  void _spawnObstacle() {
    final gameWidth = gameRef.size.x;
    
    // Determine obstacle size and position
    // We want to leave a gap for the player to pass through
    final gapSize = 100.0 + _random.nextDouble() * 50; // Gap between 100 and 150
    final maxObstacleWidth = gameWidth - gapSize;
    
    // Is it coming from left, right, or middle?
    final type = _random.nextInt(3);
    
    LaserObstacle obs1;
    LaserObstacle? obs2;
    
    if (type == 0) {
      // Left side only
      final width = maxObstacleWidth * (0.3 + _random.nextDouble() * 0.7);
      obs1 = LaserObstacle(width: width)..position = Vector2(width / 2, -50);
    } else if (type == 1) {
      // Right side only
      final width = maxObstacleWidth * (0.3 + _random.nextDouble() * 0.7);
      obs1 = LaserObstacle(width: width)..position = Vector2(gameWidth - width / 2, -50);
    } else {
      // Both sides with gap in middle
      final leftWidth = maxObstacleWidth * _random.nextDouble();
      final rightWidth = maxObstacleWidth - leftWidth;
      
      obs1 = LaserObstacle(width: leftWidth)..position = Vector2(leftWidth / 2, -50);
      obs2 = LaserObstacle(width: rightWidth)..position = Vector2(gameWidth - rightWidth / 2, -50);
    }
    
    gameRef.world.add(obs1);
    if (obs2 != null) gameRef.world.add(obs2);
  }
}
