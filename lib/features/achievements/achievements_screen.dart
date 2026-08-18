import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/storage/achievements_provider.dart';

class AchievementsScreen extends ConsumerWidget {
  const AchievementsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final achievementsState = ref.watch(achievementsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('ACHIEVEMENTS'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: allAchievements.length,
        itemBuilder: (context, index) {
          final achievement = allAchievements[index];
          final isUnlocked = achievementsState.unlockedIds.contains(achievement.id);

          return Card(
            color: isUnlocked ? Colors.white24 : Colors.white10,
            shape: RoundedRectangleBorder(
              side: BorderSide(
                color: isUnlocked ? Theme.of(context).primaryColor : Colors.transparent,
                width: 1,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: Icon(
                isUnlocked ? Icons.star : Icons.lock,
                color: isUnlocked ? Colors.yellow : Colors.grey,
                size: 32,
              ),
              title: Text(
                achievement.title,
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  fontSize: 20,
                  color: isUnlocked ? Colors.white : Colors.grey,
                ),
              ),
              subtitle: Text(
                achievement.description,
                style: TextStyle(
                  color: isUnlocked ? Colors.white70 : Colors.grey.shade700,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
