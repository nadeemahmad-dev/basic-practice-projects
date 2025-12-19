// lib/providers/food_provider.dart
import 'package:flutter/material.dart';
import '../models/food_item.dart';

class FoodProvider with ChangeNotifier {
  String _selectedCategory = 'Rice';
  final List<FoodItem> _foodItems = [
    FoodItem(
      id: '1',
      name: 'Vegetable Fried Rice',
      category: 'Rice',
      price: 8.99,
      imageUrl: 'https://example.com/rice1.jpg',
      description: 'Delicious fried rice with mixed vegetables',
    ),
    FoodItem(
      id: '2',
      name: 'Egg Fried Rice',
      category: 'Rice',
      price: 9.99,
      imageUrl: 'https://example.com/rice2.jpg',
      description: 'Classic egg fried rice with spring onions',
    ),
    FoodItem(
      id: '3',
      name: 'Egg Fried Rice',
      category: 'Rice',
      price: 9.99,
      imageUrl: 'https://example.com/rice2.jpg',
      description: 'Classic egg fried rice with spring onions',
    ),
    FoodItem(
      id: '4',
      name: 'Egg Fried Rice',
      category: 'Rice',
      price: 9.99,
      imageUrl: 'https://example.com/rice2.jpg',
      description: 'Classic egg fried rice with spring onions',
    ),
    FoodItem(
      id: '5',
      name: 'Egg Fried Rice',
      category: 'Rice',
      price: 9.99,
      imageUrl: 'https://example.com/rice2.jpg',
      description: 'Classic egg fried rice with spring onions',
    ),
    FoodItem(
      id: '3',
      name: 'Cheeseburger',
      category: 'Burgers',
      price: 6.99,
      imageUrl: 'https://example.com/burger1.jpg',
      description: 'Juicy beef patty with melted cheese',
    ),
    FoodItem(
      id: '4',
      name: 'Margherita Pizza',
      category: 'Pizza',
      price: 12.99,
      imageUrl: 'https://example.com/pizza1.jpg',
      description: 'Classic pizza with tomato and mozzarella',
    ),
    // Add more items...
  ];

  String get selectedCategory => _selectedCategory;

  List<FoodItem> get foodItems => _foodItems
      .where((item) => item.category == _selectedCategory)
      .toList();

  List<String> get categories => ['Rice', 'Burgers', 'Pizza', 'Mutton'];

  void selectCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }
}