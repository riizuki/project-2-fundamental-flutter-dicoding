import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:provider/provider.dart';

import 'package:restaurant_submission/data/api/api_service.dart';
import 'package:restaurant_submission/data/model/restaurant.dart';
import 'package:restaurant_submission/data/model/restaurant_list_result.dart';
import 'package:restaurant_submission/provider/restaurant_provider.dart';
import 'package:restaurant_submission/provider/theme_provider.dart';
import 'package:restaurant_submission/ui/restaurant_list_page.dart';

import 'widget_test.mocks.dart';

@GenerateMocks([ApiService])
void main() {
  late MockApiService mockApiService;

  setUp(() {
    mockApiService = MockApiService();
  });

  testWidgets('RestaurantListPage displays a list of restaurants', (
    WidgetTester tester,
  ) async {
    // Arrange
    final mockRestaurants = [
      Restaurant(
        id: '1',
        name: 'Restaurant A',
        description: 'Desc A',
        pictureId: 'pic1',
        city: 'City A',
        rating: 4.5,
      ),
      Restaurant(
        id: '2',
        name: 'Restaurant B',
        description: 'Desc B',
        pictureId: 'pic2',
        city: 'City B',
        rating: 4.0,
      ),
    ];

    final mockResult = RestaurantListResult(
      error: false,
      message: 'success',
      count: mockRestaurants.length,
      restaurants: mockRestaurants,
    );

    when(mockApiService.getRestaurants()).thenAnswer((_) async => mockResult);

    // Act
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(
            create: (_) =>
                RestaurantProvider(apiService: mockApiService)
                  ..fetchRestaurants(), // ⬅️ WAJIB
          ),
          ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ],
        child: const MaterialApp(home: RestaurantListPage()),
      ),
    );

    await tester.pumpAndSettle();

    // Assert
    expect(find.byType(RestaurantListPage), findsOneWidget);
    expect(find.text('Restaurant A'), findsOneWidget);
    expect(find.text('Restaurant B'), findsOneWidget);
  });
}
