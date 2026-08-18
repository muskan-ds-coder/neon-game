import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/storage/storage_service.dart';

final tutorialProvider = StateNotifierProvider<TutorialNotifier, bool>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return TutorialNotifier(prefs);
});

class TutorialNotifier extends StateNotifier<bool> {
  final SharedPreferences _prefs;
  static const _key = 'tutorial_seen';

  TutorialNotifier(this._prefs) : super(_prefs.getBool(_key) ?? false);

  void markSeen() {
    _prefs.setBool(_key, true);
    state = true;
  }
}

class TutorialScreen extends ConsumerWidget {
  final VoidCallback onComplete;

  const TutorialScreen({super.key, required this.onComplete});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: Colors.black87,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'HOW TO PLAY',
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 32),
                ),
                const SizedBox(height: 40),
                const Icon(Icons.touch_app, size: 64, color: Colors.white),
                const SizedBox(height: 16),
                Text(
                  'Drag left and right to move your ship.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 32),
                const Icon(Icons.warning, size: 64, color: Colors.red),
                const SizedBox(height: 16),
                Text(
                  'Avoid the magenta laser obstacles.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 32),
                const Icon(Icons.monetization_on, size: 64, color: Colors.yellow),
                const SizedBox(height: 16),
                Text(
                  'Collect coins and power-ups!',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 60),
                ElevatedButton(
                  onPressed: () {
                    ref.read(tutorialProvider.notifier).markSeen();
                    onComplete();
                  },
                  child: const Text('GOT IT!'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
