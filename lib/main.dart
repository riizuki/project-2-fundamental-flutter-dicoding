import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:restaurant_submission/common/styles.dart';
import 'package:restaurant_submission/data/api/api_service.dart';
import 'package:restaurant_submission/provider/restaurant_provider.dart';
import 'package:restaurant_submission/ui/restaurant_detail_page.dart';
import 'package:restaurant_submission/ui/restaurant_list_page.dart';
import 'package:restaurant_submission/ui/search_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => RestaurantProvider(apiService: ApiService()),
      child: MaterialApp(
        title: 'Restaurant App',
        theme: lightTheme,
        darkTheme: darkTheme,
        initialRoute: RestaurantListPage.routeName,
        routes: {
          RestaurantListPage.routeName: (context) => const RestaurantListPage(),
          SearchPage.routeName: (context) => const SearchPage(),
        },
        onGenerateRoute: (settings) {
          if (settings.name == RestaurantDetailPage.routeName) {
            final id = settings.arguments as String;
            return MaterialPageRoute(
              builder: (context) => RestaurantDetailPage(restaurantId: id),
            );
          }
          return null;
        },
      ),
    );
  }
}
