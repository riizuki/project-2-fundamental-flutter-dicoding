import 'package:restaurant_submission/data/model/restaurant.dart';

class RestaurantSearchResult {
  final bool error;
  final int founded;
  final List<Restaurant> restaurants;

  RestaurantSearchResult({
    required this.error,
    required this.founded,
    required this.restaurants,
  });

  factory RestaurantSearchResult.fromJson(Map<String, dynamic> json) {
    return RestaurantSearchResult(
      error: json['error'],
      founded: json['founded'],
      restaurants: List<Restaurant>.from(
        (json['restaurants'] as List).map((x) => Restaurant.fromJson(x)),
      ),
    );
  }
}
