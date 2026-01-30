import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';

import 'package:restaurant_submission/common/styles.dart';
import 'package:restaurant_submission/data/api/api_service.dart';
import 'package:restaurant_submission/data/db/database_helper.dart';
import 'package:restaurant_submission/data/services/reminder_service.dart';

import 'package:restaurant_submission/provider/restaurant_provider.dart';
import 'package:restaurant_submission/provider/favorite_provider.dart';
import 'package:restaurant_submission/provider/theme_provider.dart';
import 'package:restaurant_submission/provider/reminder_provider.dart';
import 'package:restaurant_submission/provider/restaurant_detail_provider.dart';
import 'package:restaurant_submission/provider/navigation_provider.dart';

import 'package:restaurant_submission/ui/home_page.dart';
import 'package:restaurant_submission/ui/restaurant_detail_page.dart';
import 'package:restaurant_submission/ui/restaurant_list_page.dart';
import 'package:restaurant_submission/ui/search_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await ReminderService().init();

  final themeProvider = ThemeProvider();
  await themeProvider.init();

  runApp(MyApp(themeProvider: themeProvider));
}

class MyApp extends StatelessWidget {
  final ThemeProvider themeProvider;

  const MyApp({super.key, required this.themeProvider});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) =>
              RestaurantProvider(apiService: ApiService(client: http.Client())),
        ),
        ChangeNotifierProvider(
          create: (_) => FavoriteProvider(databaseHelper: DatabaseHelper()),
        ),
        ChangeNotifierProvider(create: (_) => ReminderProvider()),
        ChangeNotifierProvider(
          create: (_) =>
              RestaurantDetailProvider(databaseHelper: DatabaseHelper()),
        ),
        ChangeNotifierProvider(create: (_) => NavigationProvider()),
        ChangeNotifierProvider<ThemeProvider>.value(value: themeProvider),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, _) {
          return MaterialApp(
            title: 'Restaurant App',
            debugShowCheckedModeBanner: false,

            theme: lightTheme,
            darkTheme: darkTheme,
            themeMode: themeProvider.themeMode,

            initialRoute: HomePage.routeName,
            routes: {
              HomePage.routeName: (_) => const HomePage(),
              RestaurantListPage.routeName: (_) => const RestaurantListPage(),
              SearchPage.routeName: (_) => const SearchPage(),
            },
            onGenerateRoute: (settings) {
              if (settings.name == RestaurantDetailPage.routeName) {
                final id = settings.arguments as String;
                return MaterialPageRoute(
                  builder: (_) => RestaurantDetailPage(restaurantId: id),
                );
              }
              return null;
            },
          );
        },
      ),
    );
  }
}
