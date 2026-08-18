import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/constants/constants.dart';
import '../neon_rush_game.dart';
import '../player/player.dart';

class Coin extends PositionComponent with HasGameRef<NeonRushGame>, CollisionCallbacks {
  Coin() : super(size: Vector2(20, 20), anchor: Anchor.center);

  late final CircleHitbox hitbox;
  final Paint _paint = Paint()
    ..color = GameConstants.neonYellow
    ..style = PaintingStyle.stroke
    ..strokeWidth = 3
    ..maskFilter = const MaskFilter.blur(BlurStyle.solid, 3);

  double _time = 0;

  @override
  Future<void> onLoad() async {
    hitbox = CircleHitbox();
    add(hitbox);
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (gameRef.isGameOver) return;
    
    _time += dt;
    angle = _time * 2; // Rotate for animation

    position.y += gameRef.scrollSpeed * dt;

    if (position.y > gameRef.size.y + size.y) {
      removeFromParent();
    }
  }

  @override
  void render(Canvas canvas) {
    canvas.drawCircle(Offset(size.x / 2, size.y / 2), size.x / 2, _paint);
    // Draw an inner glowing dot
    canvas.drawCircle(Offset(size.x / 2, size.y / 2), size.x / 4, Paint()..color = Colors.white);
  }

  @override
  void onCollisionStart(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollisionStart(intersectionPoints, other);
    if (other is Player) {
      gameRef.coins++;
      gameRef.coinsNotifier.value = gameRef.coins;
      if (gameRef.hapticsEnabled) {
        HapticFeedback.lightImpact();
      }
      removeFromParent();
    }
  }
}
