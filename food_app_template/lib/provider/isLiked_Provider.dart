import 'package:flutter/material.dart';

class LikedItemsProvider extends ChangeNotifier {
  final Set<int> _likedIndexes = {};

  bool isLiked(int index) => _likedIndexes.contains(index);

  void toggleLike(int index) {
    if (_likedIndexes.contains(index)) {
      _likedIndexes.remove(index);
    } else {
      _likedIndexes.add(index);
    }
    notifyListeners();
  }
}