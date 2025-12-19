// lib/models/food_item.dart
class FoodItem {
  final String id;
  final String name;
  final String category;
  final double price;
  final String imageUrl;
  final String description;

  FoodItem({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.imageUrl,
    required this.description,
  });
}