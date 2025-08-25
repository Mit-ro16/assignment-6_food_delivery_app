import 'package:flutter_riverpod/flutter_riverpod.dart';


class CartItem {
  final String name;
  final double price;
  int quantity;

  CartItem({required this.name, required this.price, this.quantity = 1});

  double get total => price * quantity;
}


class CartNotifier extends StateNotifier<List<CartItem>> {
  CartNotifier() : super([]);

  void addItem(CartItem item) {
    final index = state.indexWhere((e) => e.name == item.name);
    if (index == -1) {
      state = [...state, item];
    } else {
      state[index].quantity++;
      state = [...state];
    }
  }

  void increaseQty(CartItem item) {
    final index = state.indexOf(item);
    state[index].quantity++;
    state = [...state];
  }

  void decreaseQty(CartItem item) {
    final index = state.indexOf(item);
    if (state[index].quantity > 1) {
      state[index].quantity--;
    } else {
      state = state.where((e) => e != item).toList();
    }
    state = [...state];
  }

  double get total => state.fold(0, (sum, item) => sum + item.total);

  double get deliveryFee => 1;
  double get tax => 1;
  double get grandTotal => total + deliveryFee + tax;
}


final cartProvider = StateNotifierProvider<CartNotifier, List<CartItem>>((ref) {
  return CartNotifier();
});
