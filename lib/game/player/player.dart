import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import 'package:flutter/material.dart';

import '../../core/constants/constants.dart';
import '../neon_rush_game.dart';

class Player extends PositionComponent with HasGameRef<NeonRushGame>, CollisionCallbacks {
  Player() : super(size: Vector2(40, 60), anchor: Anchor.center);

  late final RectangleHitbox hitbox;
  late final Paint _paint;

  @override
  Future<void> onLoad() async {
    hitbox = RectangleHitbox();
    add(hitbox);
    
    _paint = Paint()
      ..color = gameRef.skinColor
      ..style = PaintingStyle.fill
      ..maskFilter = const MaskFilter.blur(BlurStyle.solid, 5);
  }

  @override
  void render(Canvas canvas) {
    // Draw a futuristic ship shape (triangle/dart)
    final path = Path()
      ..moveTo(size.x / 2, 0)
      ..lineTo(size.x, size.y)
      ..lineTo(size.x / 2, size.y * 0.8)
      ..lineTo(0, size.y)
      ..close();

    canvas.drawPath(path, _paint);
  }

  void move(double deltaX) {
    position.x += deltaX;

    // Clamp to screen bounds
    final halfWidth = size.x / 2;
    if (position.x < halfWidth) {
      position.x = halfWidth;
    } else if (position.x > gameRef.size.x - halfWidth) {
      position.x = gameRef.size.x - halfWidth;
    }
  }

  @override
  void onCollisionStart(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollisionStart(intersectionPoints, other);
    // Handle collisions later
  }
}
