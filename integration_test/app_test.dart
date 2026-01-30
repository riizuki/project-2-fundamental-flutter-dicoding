import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'package:restaurant_submission/main.dart';
import 'package:restaurant_submission/provider/theme_provider.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Restaurant App Integration Tests', () {
    testWidgets('Navigate between tabs and verify UI elements', (
      WidgetTester tester,
    ) async {
      final themeProvider = ThemeProvider();
      await themeProvider.init();
      await tester.pumpWidget(MyApp(themeProvider: themeProvider));
      await tester.pumpAndSettle();

      // Verify app title
      expect(find.text('Restaurant App'), findsOneWidget);

      // Verify initial tab is Home
      expect(find.text('Home'), findsOneWidget);

      // Navigate to Favorite tab
      await tester.tap(find.byKey(const Key('favorite_tab_button')));
      await tester.pumpAndSettle();

      // Verify Favorite page is displayed
      expect(find.text('Favorit Restoran'), findsOneWidget);

      // Navigate to Settings tab
      await tester.tap(find.byKey(const Key('settings_tab_button')));
      await tester.pumpAndSettle();

      // Verify Settings page is displayed
      expect(find.text('Pengaturan'), findsOneWidget);

      // Navigate back to Home tab
      await tester.tap(find.byKey(const Key('home_tab_button')));
      await tester.pumpAndSettle();

      // Verify we're back on home
      expect(find.text('Restaurant App'), findsOneWidget);
    });

    testWidgets('Theme toggle works in settings', (WidgetTester tester) async {
      final themeProvider = ThemeProvider();
      await themeProvider.init();
      await tester.pumpWidget(MyApp(themeProvider: themeProvider));
      await tester.pumpAndSettle();

      // Get initial AppBar background color from the HomePage's AppBar
      final initialAppBarColor = Theme.of(
        tester.element(find.byKey(const Key('restaurant_list_app_bar'))),
      ).appBarTheme.backgroundColor;

      // Navigate to Settings
      await tester.tap(find.byKey(const Key('settings_tab_button')));
      await tester.pumpAndSettle();

      // Get AppBar background color from the SettingsPage's AppBar (should be initial)
      final settingsAppBarColor = Theme.of(
        tester.element(find.byKey(const Key('settings_app_bar'))),
      ).appBarTheme.backgroundColor;
      expect(
        initialAppBarColor,
        settingsAppBarColor,
      ); // Ensure settings app bar has the current theme color

      // Find and tap the theme toggle
      final themeSwitch = find.byType(Switch).first;
      await tester.tap(themeSwitch);
      await tester.pumpAndSettle();

      // Get new AppBar background color from the SettingsPage's AppBar
      final newAppBarColor = Theme.of(
        tester.element(find.byKey(const Key('settings_app_bar'))),
      ).appBarTheme.backgroundColor;

      // Verify theme color has changed
      expect(initialAppBarColor, isNot(newAppBarColor));

      // Toggle back to original theme (optional, for state consistency)
      await tester.tap(themeSwitch);
      await tester.pumpAndSettle();

      // Verify AppBar background color is back to initial (or different from new)
      final toggledBackAppBarColor = Theme.of(
        tester.element(find.byKey(const Key('settings_app_bar'))),
      ).appBarTheme.backgroundColor;
      expect(toggledBackAppBarColor, initialAppBarColor);

      // Navigate back to Home
      await tester.tap(find.byKey(const Key('home_tab_button')));
      await tester.pumpAndSettle();
      expect(find.text('Restaurant App'), findsOneWidget);
    });

    testWidgets('Reminder toggle is present in settings', (
      WidgetTester tester,
    ) async {
      final themeProvider = ThemeProvider();
      await themeProvider.init();
      await tester.pumpWidget(MyApp(themeProvider: themeProvider));
      await tester.pumpAndSettle();

      // Navigate to Settings
      await tester.tap(find.byKey(const Key('settings_tab_button')));
      await tester.pumpAndSettle();

      // Verify reminder section is present
      expect(find.text('Daily Reminder'), findsOneWidget);
      expect(find.text('Reminder Makan Siang'), findsOneWidget);
      expect(find.text('Notifikasi setiap jam 11:00 AM'), findsOneWidget);

      // Verify switch exists for reminder
      final switches = find.byType(Switch);
      expect(switches, findsWidgets);

      // Navigate back to Home
      await tester.tap(find.byKey(const Key('home_tab_button')));
      await tester.pumpAndSettle();
      expect(find.text('Restaurant App'), findsOneWidget);
    });
  });
}
