import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import 'package:flutter/material.dart';
import 'dart:math';

import '../../core/constants/constants.dart';
import '../neon_rush_game.dart';
import '../player/player.dart';

class LaserObstacle extends PositionComponent with HasGameRef<NeonRushGame>, CollisionCallbacks {
  final double width;
  LaserObstacle({required this.width}) : super(size: Vector2(width, 20), anchor: Anchor.center);

  late final RectangleHitbox hitbox;
  final Paint _paint = Paint()
    ..color = GameConstants.neonMagenta
    ..style = PaintingStyle.fill
    ..maskFilter = const MaskFilter.blur(BlurStyle.solid, 4);

  @override
  Future<void> onLoad() async {
    hitbox = RectangleHitbox();
    add(hitbox);
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (gameRef.isGameOver) return;
    
    // Move obstacle down based on scroll speed
    position.y += gameRef.scrollSpeed * dt;

    // Remove if it goes off screen
    if (position.y > gameRef.size.y + size.y) {
      removeFromParent();
    }
  }

  @override
  void render(Canvas canvas) {
    final rect = Rect.fromLTWH(0, 0, size.x, size.y);
    canvas.drawRect(rect, _paint);
  }

  @override
  void onCollisionStart(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollisionStart(intersectionPoints, other);
    if (other is Player) {
      gameRef.gameOver();
    }
  }
}
