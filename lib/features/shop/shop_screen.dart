import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/storage/game_data_provider.dart';
import '../../core/storage/shop_provider.dart';

class ShopScreen extends ConsumerWidget {
  const ShopScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gameData = ref.watch(gameDataProvider);
    final shopState = ref.watch(shopProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('SHOP'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          Row(
            children: [
              const Icon(Icons.monetization_on, color: Colors.yellow),
              const SizedBox(width: 8),
              Text(
                '${gameData.totalCoins}',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(width: 16),
            ],
          )
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: availableSkins.length,
        itemBuilder: (context, index) {
          final skin = availableSkins[index];
          final isOwned = shopState.ownedSkins.contains(skin.id);
          final isSelected = shopState.selectedSkinId == skin.id;

          return Card(
            color: isSelected ? Colors.white24 : Colors.white10,
            shape: RoundedRectangleBorder(
              side: BorderSide(
                color: isSelected ? Theme.of(context).primaryColor : Colors.transparent,
                width: 2,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              title: Text(
                skin.name,
                style: Theme.of(context).textTheme.displayMedium?.copyWith(fontSize: 24),
              ),
              trailing: isOwned
                  ? ElevatedButton(
                      onPressed: isSelected
                          ? null
                          : () {
                              ref.read(shopProvider.notifier).selectSkin(skin.id);
                            },
                      child: Text(isSelected ? 'EQUIPPED' : 'EQUIP'),
                    )
                  : ElevatedButton(
                      onPressed: gameData.totalCoins >= skin.price
                          ? () {
                              ref.read(gameDataProvider.notifier).spendCoins(skin.price);
                              ref.read(shopProvider.notifier).buySkin(skin.id);
                            }
                          : null,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.monetization_on, color: Colors.yellow, size: 20),
                          const SizedBox(width: 4),
                          Text('${skin.price}'),
                        ],
                      ),
                    ),
            ),
          );
        },
      ),
    );
  }
}
