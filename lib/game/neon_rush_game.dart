import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:flame/components.dart';
import 'player/player.dart';
import '../core/constants/constants.dart';
import 'systems/obstacle_manager.dart';
import 'systems/collectible_manager.dart';

class NeonRushGame extends FlameGame with PanDetector, HasCollisionDetection {
  late Player player;
  final Color skinColor;
  final bool hapticsEnabled;
  final bool soundEnabled;

  NeonRushGame({
    required this.skinColor,
    required this.hapticsEnabled,
    required this.soundEnabled,
  });

  // Game State
  double scrollSpeed = GameConstants.baseScrollSpeed;
  double score = 0;
  int coins = 0;
  bool isGameOver = false;

  // We expose a notifier so Flutter UI can react to score/coins/health changes
  final ValueNotifier<int> scoreNotifier = ValueNotifier(0);
  final ValueNotifier<int> coinsNotifier = ValueNotifier(0);

  // Callbacks for UI overlay
  VoidCallback? onGameOver;

  @override
  Color backgroundColor() => const Color(0xFF0D0D1A);

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // Set fixed resolution or camera logic here if needed
    // We'll use default camera which is centered on 0,0 by default? No, Flame 1.x puts origin at top-left.
    // Let's set a fixed resolution camera to ensure consistency across devices.
    camera.viewfinder.position = Vector2.zero();
    camera.viewfinder.anchor = Anchor.topLeft;

    player = Player();
    // Center player horizontally, place near bottom
    player.position = Vector2(size.x / 2, size.y * 0.8);
    world.add(player);

    world.add(ObstacleManager());
    world.add(CollectibleManager());
  }

  @override
  void update(double dt) {
    if (isGameOver) return;
    super.update(dt);
    
    // Increase score based on time survived
    score += dt * 10; // 10 points per second
    scoreNotifier.value = score.toInt();

    // Slowly increase speed
    scrollSpeed += dt * 2;
  }

  @override
  void onPanUpdate(DragUpdateInfo info) {
    if (isGameOver) return;
    // Move player horizontally
    player.move(info.delta.global.x);
  }

  void gameOver() {
    if (isGameOver) return;
    isGameOver = true;
    if (hapticsEnabled) {
      HapticFeedback.heavyImpact();
    }
    onGameOver?.call();
  }

  void resetGame() {
    isGameOver = false;
    score = 0;
    coins = 0;
    scoreNotifier.value = 0;
    coinsNotifier.value = 0;
    scrollSpeed = GameConstants.baseScrollSpeed;
    
    // reset player position
    player.position = Vector2(size.x / 2, size.y * 0.8);
    
    // remove obstacles (to be implemented)
  }
}
