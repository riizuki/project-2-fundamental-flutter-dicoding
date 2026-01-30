import 'package:flutter/material.dart';
import 'package:restaurant_submission/data/db/database_helper.dart';
import 'package:restaurant_submission/data/model/restaurant.dart';

class FavoriteProvider extends ChangeNotifier {
  final DatabaseHelper databaseHelper;
  FavoriteProvider({required this.databaseHelper});

  List<Restaurant> _favorites = [];
  String? _currentDetailId;
  bool _isFavorited = false;

  List<Restaurant> get favorites => _favorites;
  bool get isFavorited => _isFavorited;

  Future<void> getFavorites() async {
    try {
      _favorites = await databaseHelper.getFavorites();
      notifyListeners();
    } catch (e) {
      _favorites = [];
      notifyListeners();
    }
  }

  Future<void> setCurrentDetail(String restaurantId) async {
    _currentDetailId = restaurantId;
    _isFavorited = await databaseHelper.isFavorite(restaurantId);
    notifyListeners();
  }

  Future<void> addFavorite(dynamic restaurant) async {
    try {
      final restaurantData = _convertToRestaurant(restaurant);
      await databaseHelper.insertFavorite(restaurantData);

      if (!_favorites.any((r) => r.id == restaurantData.id)) {
        _favorites.add(restaurantData);
      }

      _isFavorited = true;
      notifyListeners();
    } catch (e) {
      rethrow;
    }
  }

  Future<void> removeFavorite(String id) async {
    try {
      await databaseHelper.removeFavorite(id);
      _favorites.removeWhere((restaurant) => restaurant.id == id);
      if (_currentDetailId == id) {
        _isFavorited = false;
      }
      notifyListeners();
    } catch (e) {
      rethrow;
    }
  }

  Future<bool> isFavorite(String id) async {
    return await databaseHelper.isFavorite(id);
  }

  Restaurant _convertToRestaurant(dynamic data) {
    if (data is Restaurant) {
      return data;
    }

    return Restaurant(
      id: data.id,
      name: data.name,
      description: data.description,
      pictureId: data.pictureId,
      city: data.city,
      rating: data.rating,
    );
  }
}
