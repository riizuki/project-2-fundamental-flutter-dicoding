import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:restaurant_submission/data/model/restaurant_list_result.dart';
import 'package:restaurant_submission/data/model/restaurant_detail_result.dart';
import 'package:restaurant_submission/data/model/restaurant_search_result.dart';

class ApiService {
  static const String _baseUrl = 'https://restaurant-api.dicoding.dev';

  Future<RestaurantListResult> getRestaurants(http.Client client) async {
    final response = await client.get(Uri.parse("$_baseUrl/list"));
    if (response.statusCode == 200) {
      return RestaurantListResult.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load restaurant list');
    }
  }

  Future<RestaurantDetailResult> getRestaurantDetail(
    String id,
    http.Client client,
  ) async {
    final response = await client.get(Uri.parse("$_baseUrl/detail/$id"));
    if (response.statusCode == 200) {
      return RestaurantDetailResult.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load restaurant detail');
    }
  }

  Future<RestaurantSearchResult> searchRestaurants(
    String query,
    http.Client client,
  ) async {
    final response = await client.get(Uri.parse("$_baseUrl/search?q=$query"));
    if (response.statusCode == 200) {
      return RestaurantSearchResult.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to search restaurants');
    }
  }

  Future<bool> postReview({
    required String id,
    required String name,
    required String review,
    required http.Client client,
  }) async {
    final response = await client.post(
      Uri.parse("$_baseUrl/review"),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(<String, String>{
        'id': id,
        'name': name,
        'review': review,
      }),
    );
    if (response.statusCode == 201) {
      return true;
    } else {
      throw Exception('Failed to post review');
    }
  }
}
