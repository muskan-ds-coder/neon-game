import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import 'package:flutter/material.dart';

import '../../core/constants/constants.dart';
import '../neon_rush_game.dart';
import '../player/player.dart';

enum PowerUpType { shield, magnet, slowMotion, multiplier }

class PowerUp extends PositionComponent with HasGameRef<NeonRushGame>, CollisionCallbacks {
  final PowerUpType type;
  PowerUp({required this.type}) : super(size: Vector2(24, 24), anchor: Anchor.center);

  late final CircleHitbox hitbox;
  late final Paint _paint;
  double _time = 0;

  @override
  Future<void> onLoad() async {
    hitbox = CircleHitbox();
    add(hitbox);

    Color color;
    switch (type) {
      case PowerUpType.shield:
        color = GameConstants.neonCyan;
        break;
      case PowerUpType.magnet:
        color = GameConstants.neonMagenta;
        break;
      case PowerUpType.slowMotion:
        color = GameConstants.neonGreen;
        break;
      case PowerUpType.multiplier:
        color = GameConstants.neonYellow;
        break;
    }

    _paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..maskFilter = const MaskFilter.blur(BlurStyle.solid, 5);
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (gameRef.isGameOver) return;

    _time += dt;
    angle = _time * 3; // Fast rotation
    position.y += gameRef.scrollSpeed * dt;

    if (position.y > gameRef.size.y + size.y) {
      removeFromParent();
    }
  }

  @override
  void render(Canvas canvas) {
    // Draw a diamond shape for power ups
    final path = Path()
      ..moveTo(size.x / 2, 0)
      ..lineTo(size.x, size.y / 2)
      ..lineTo(size.x / 2, size.y)
      ..lineTo(0, size.y / 2)
      ..close();
    
    canvas.drawPath(path, _paint);
  }

  @override
  void onCollisionStart(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollisionStart(intersectionPoints, other);
    if (other is Player) {
      // Apply effect (to be implemented more fully)
      // gameRef.applyPowerUp(type);
      removeFromParent();
    }
  }
}
