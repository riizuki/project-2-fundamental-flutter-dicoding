import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:restaurant_submission/data/api/api_service.dart';
import 'package:restaurant_submission/data/model/restaurant.dart';
import 'package:restaurant_submission/data/model/restaurant_list_result.dart';
import 'package:restaurant_submission/provider/restaurant_provider.dart';
import 'package:restaurant_submission/provider/result_state.dart';

import 'restaurant_provider_test.mocks.dart';

@GenerateMocks([ApiService])
void main() {
  late RestaurantProvider restaurantProvider;
  late MockApiService mockApiService;

  setUp(() {
    mockApiService = MockApiService();
    restaurantProvider = RestaurantProvider(apiService: mockApiService);
  });

  test('Initial state should be NoData', () {
    expect(restaurantProvider.listState, ResultState.noData);
  });

  test('Fetch restaurants success returns list of restaurants', () async {
    // Arrange
    final mockResult = RestaurantListResult(
      error: false,
      message: 'success',
      count: 1,
      restaurants: [
        Restaurant(
          id: 'rqdv5juczeskfw1e867',
          name: 'Melting Pot',
          description: 'Lorem ipsum dolor sit amet...',
          pictureId: '14',
          city: 'Medan',
          rating: 4.2,
        ),
      ],
    );
    when(mockApiService.getRestaurants()).thenAnswer((_) async => mockResult);

    // Act
    await restaurantProvider.fetchRestaurants();

    // Assert
    expect(restaurantProvider.listState, ResultState.hasData);
    expect(
      restaurantProvider.restaurantListResult.restaurants.isNotEmpty,
      true,
    );
    expect(
      restaurantProvider.restaurantListResult.restaurants[0].name,
      'Melting Pot',
    );
  });

  test('Fetch restaurants failure returns specific error message', () async {
    // Arrange
    final errorMessage = 'Failed to load restaurants: Exception: Network error';
    when(mockApiService.getRestaurants()).thenThrow(Exception('Network error'));

    // Act
    await restaurantProvider.fetchRestaurants();

    // Assert
    expect(restaurantProvider.listState, ResultState.error);
    expect(restaurantProvider.listMessage, errorMessage);
  });
}
