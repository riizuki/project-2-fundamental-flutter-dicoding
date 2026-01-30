import 'package:flutter/material.dart';
import 'package:restaurant_submission/data/api/api_service.dart';
import 'package:restaurant_submission/data/model/restaurant_list_result.dart';
import 'package:restaurant_submission/data/model/restaurant_detail_result.dart';
import 'package:restaurant_submission/data/model/restaurant_search_result.dart';
import 'package:restaurant_submission/provider/result_state.dart';
import 'package:restaurant_submission/data/model/restaurant_detail.dart';
import 'package:restaurant_submission/data/model/menus.dart';

class RestaurantProvider extends ChangeNotifier {
  final ApiService apiService;

  RestaurantProvider({required this.apiService}) {
    _listState = ResultState.noData;
    _listMessage = 'No data to display.';
    _restaurantListResult = RestaurantListResult(
      error: false,
      message: '',
      count: 0,
      restaurants: [],
    );

    _searchState = ResultState.noData;
    _searchResult = RestaurantSearchResult(
      error: false,
      founded: 0,
      restaurants: [],
    );
    _searchMessage = 'Enter a query to find restaurants';

    _detailState = ResultState.noData;
    _restaurantDetailResult = RestaurantDetailResult(
      error: false,
      message: '',
      restaurant: RestaurantDetail(
        id: '',
        name: '',
        description: '',
        city: '',
        address: '',
        pictureId: '',
        categories: [],
        menus: Menus(foods: [], drinks: []),
        rating: 0.0,
        customerReviews: [],
      ),
    );
    _detailMessage = '';
  }

  late RestaurantListResult _restaurantListResult;
  late ResultState _listState;
  String _listMessage = '';

  RestaurantListResult get restaurantListResult => _restaurantListResult;
  ResultState get listState => _listState;
  String get listMessage => _listMessage;

  Future<void> fetchRestaurants() async {
    try {
      _listState = ResultState.loading;
      notifyListeners();

      final restaurants = await apiService.getRestaurants();

      if (restaurants.restaurants.isEmpty) {
        _listState = ResultState.noData;
        _listMessage = 'No restaurants found';
      } else {
        _listState = ResultState.hasData;
        _restaurantListResult = restaurants;
      }
    } catch (e) {
      _listState = ResultState.error;
      _listMessage = 'Failed to load restaurants: $e';
    } finally {
      notifyListeners();
    }
  }

  late RestaurantDetailResult _restaurantDetailResult;
  late ResultState _detailState;
  String _detailMessage = '';

  RestaurantDetailResult get restaurantDetailResult => _restaurantDetailResult;
  ResultState get detailState => _detailState;
  String get detailMessage => _detailMessage;

  Future<dynamic> fetchRestaurantDetail(String id) async {
    try {
      _detailState = ResultState.loading;
      notifyListeners();
      final detail = await apiService.getRestaurantDetail(id);
      _restaurantDetailResult = detail;
      _detailState = ResultState.hasData;
    } catch (e) {
      _detailState = ResultState.error;
      _detailMessage =
          'Failed to load restaurant details. Check your connection.';
    } finally {
      notifyListeners();
    }
  }

  late RestaurantSearchResult _searchResult;
  late ResultState _searchState;
  String _searchMessage = '';

  RestaurantSearchResult get searchResult => _searchResult;
  ResultState get searchState => _searchState;
  String get searchMessage => _searchMessage;

  Future<dynamic> searchRestaurants(String query) async {
    if (query.isEmpty) {
      _searchState = ResultState.noData;
      _searchMessage = 'Please enter a search query.';
      notifyListeners();
      return;
    }

    try {
      _searchState = ResultState.loading;
      notifyListeners();
      final result = await apiService.searchRestaurants(query);
      if (result.restaurants.isEmpty) {
        _searchState = ResultState.noData;
        _searchMessage = 'No restaurants found for "$query"';
      } else {
        _searchState = ResultState.hasData;
        _searchResult = result;
      }
    } catch (e) {
      _searchState = ResultState.error;
      _searchMessage = 'Failed to search restaurants. Check your connection.';
    } finally {
      notifyListeners();
    }
  }

  Future<bool> postReview({
    required String id,
    required String name,
    required String review,
  }) async {
    try {
      final success = await apiService.postReview(
        id: id,
        name: name,
        review: review,
      );
      if (success) {
        fetchRestaurantDetail(id);
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }
}
