import 'package:flutter/material.dart';
import 'package:restaurant_submission/data/db/database_helper.dart';

class RestaurantDetailProvider extends ChangeNotifier {
  final DatabaseHelper databaseHelper;
  bool _isFavorite = false;
  RestaurantDetailProvider({required this.databaseHelper});
  bool get isFavorite => _isFavorite;
  Future<void> checkFavorite(String id) async {
    _isFavorite = await databaseHelper.isFavorite(id);
    notifyListeners();
  }

  Future<void> toggleFavorite(String id) async {
    if (_isFavorite) {
      await databaseHelper.removeFavorite(id);
      _isFavorite = false;
    } else {
      _isFavorite = true;
    }
    notifyListeners();
  }
}
