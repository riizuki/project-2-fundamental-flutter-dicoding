import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:restaurant_submission/provider/navigation_provider.dart';
import 'package:restaurant_submission/ui/restaurant_list_page.dart';
import 'package:restaurant_submission/ui/favorite_page.dart';
import 'package:restaurant_submission/ui/settings_page.dart';

class HomePage extends StatelessWidget {
  static const routeName = '/';

  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<NavigationProvider>(
      builder: (context, navigationProvider, _) {
        return Scaffold(
          body: IndexedStack(
            index: navigationProvider.selectedIndex,
            children: [
              // ✅ GUNAKAN CLASS YANG ADA
              RestaurantListPage(),

              const FavoritePage(),
              const SettingsPage(),
            ],
          ),
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: navigationProvider.selectedIndex,
            onTap: navigationProvider.setSelectedIndex,
            items: const [
              BottomNavigationBarItem(
                key: Key('home_tab_button'),
                icon: Icon(Icons.restaurant),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                key: Key('favorite_tab_button'),
                icon: Icon(Icons.favorite),
                label: 'Favorites',
              ),
              BottomNavigationBarItem(
                key: Key('settings_tab_button'),
                icon: Icon(Icons.settings),
                label: 'Settings',
              ),
            ],
          ),
        );
      },
    );
  }
}
