import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'storage_service.dart';

final shopProvider = StateNotifierProvider<ShopNotifier, ShopState>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return ShopNotifier(prefs);
});

class Skin {
  final String id;
  final String name;
  final int price;

  const Skin(this.id, this.name, this.price);
}

const List<Skin> availableSkins = [
  Skin('default', 'Neon Blue', 0),
  Skin('purple', 'Cyber Purple', 100),
  Skin('gold', 'Solar Gold', 500),
  Skin('crimson', 'Crimson', 1000),
];

class ShopState {
  final List<String> ownedSkins;
  final String selectedSkinId;

  ShopState({required this.ownedSkins, required this.selectedSkinId});

  ShopState copyWith({List<String>? ownedSkins, String? selectedSkinId}) {
    return ShopState(
      ownedSkins: ownedSkins ?? this.ownedSkins,
      selectedSkinId: selectedSkinId ?? this.selectedSkinId,
    );
  }
}

class ShopNotifier extends StateNotifier<ShopState> {
  final SharedPreferences _prefs;

  static const _ownedSkinsKey = 'owned_skins';
  static const _selectedSkinKey = 'selected_skin';

  ShopNotifier(this._prefs) : super(ShopState(
    ownedSkins: _prefs.getStringList(_ownedSkinsKey) ?? ['default'],
    selectedSkinId: _prefs.getString(_selectedSkinKey) ?? 'default',
  ));

  void buySkin(String skinId) {
    if (!state.ownedSkins.contains(skinId)) {
      final updatedList = [...state.ownedSkins, skinId];
      _prefs.setStringList(_ownedSkinsKey, updatedList);
      state = state.copyWith(ownedSkins: updatedList);
    }
  }

  void selectSkin(String skinId) {
    if (state.ownedSkins.contains(skinId)) {
      _prefs.setString(_selectedSkinKey, skinId);
      state = state.copyWith(selectedSkinId: skinId);
    }
  }
}
