import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/storage/settings_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final settingsNotifier = ref.read(settingsProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('SETTINGS'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SwitchListTile(
            title: const Text('Sound Effects'),
            value: settings.soundEnabled,
            onChanged: (value) => settingsNotifier.toggleSound(),
            activeThumbColor: Theme.of(context).primaryColor,
          ),
          SwitchListTile(
            title: const Text('Music'),
            value: settings.musicEnabled,
            onChanged: (value) => settingsNotifier.toggleMusic(),
            activeThumbColor: Theme.of(context).primaryColor,
          ),
          SwitchListTile(
            title: const Text('Vibration / Haptics'),
            value: settings.hapticsEnabled,
            onChanged: (value) => settingsNotifier.toggleHaptics(),
            activeThumbColor: Theme.of(context).primaryColor,
          ),
          const Divider(height: 40, color: Colors.white24),
          ListTile(
            title: const Text('Privacy Policy'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // Placeholder for privacy policy URL launch
            },
          ),
          ListTile(
            title: const Text('Terms of Service'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // Placeholder for terms of service URL launch
            },
          ),
        ],
      ),
    );
  }
}
