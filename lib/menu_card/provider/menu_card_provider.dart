import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/food_item_model.dart';

class MenuNotifier extends StateNotifier<List<FoodItemModel>> {
  MenuNotifier()
    : super([
        FoodItemModel(
          image: 'assets/images/tuna_fish.png',
          name: 'Tuna Fish',
          price: 150,
        ),
        FoodItemModel(image: 'assets/burger.png', name: 'Burger', price: 120),
        FoodItemModel(image: 'assets/pizza.png', name: 'Pizza', price: 200),
      ]);

  void toggleSelection(int index) {
    final item = state[index];
    final updatedItem = item.copyWith(
      quantity: item.quantity == 0 ? 1 : item.quantity,
    );
    state = [
      for (int i = 0; i < state.length; i++)
        if (i == index) updatedItem else state[i],
    ];
  }

  void increaseQuantity(int index) {
    final item = state[index];
    final updatedItem = item.copyWith(quantity: item.quantity + 1);
    state = [
      for (int i = 0; i < state.length; i++)
        if (i == index) updatedItem else state[i],
    ];
  }

  void decreaseQuantity(int index) {
    final item = state[index];
    if (item.quantity > 0) {
      final updatedItem = item.copyWith(quantity: item.quantity - 1);
      state = [
        for (int i = 0; i < state.length; i++)
          if (i == index) updatedItem else state[i],
      ];
    }
  }

  double get totalPrice {
    return state.fold(0.0, (sum, item) => sum + (item.quantity * item.price));
  }
}

final menuProvider = StateNotifierProvider<MenuNotifier, List<FoodItemModel>>((
  ref,
) {
  return MenuNotifier();
});

final selectedCardsProvider = StateProvider<List<int>>((ref) => []);
