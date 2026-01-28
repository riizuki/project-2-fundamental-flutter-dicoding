import 'package:restaurant_submission/data/model/restaurant.dart';

class RestaurantListResult {
  final bool error;
  final String message;
  final int count;
  final List<Restaurant> restaurants;

  RestaurantListResult({
    required this.error,
    required this.message,
    required this.count,
    required this.restaurants,
  });

  factory RestaurantListResult.fromJson(Map<String, dynamic> json) {
    return RestaurantListResult(
      error: json['error'],
      message: json['message'],
      count: json['count'],
      restaurants: List<Restaurant>.from(
        (json['restaurants'] as List).map((x) => Restaurant.fromJson(x)),
      ),
    );
  }
}
