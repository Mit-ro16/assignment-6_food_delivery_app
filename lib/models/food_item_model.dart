class FoodItemModel {
  final String name;
  final double price;
  final String image;
  int quantity;

  FoodItemModel({
    required this.image,
    required this.name,
    required this.price,
    this.quantity = 0,
  });

  FoodItemModel copyWith({int? quantity}) {
    return FoodItemModel(
      image: image,
      name: name,
      price: price,
      quantity: quantity ?? this.quantity,
    );
  }
}
