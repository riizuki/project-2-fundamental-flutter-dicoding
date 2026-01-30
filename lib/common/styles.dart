import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

final Color primaryColor = Color(0xFF62B6B7);
final Color secondaryColor = Color(0xFFF57D5F);

final TextTheme myTextTheme = TextTheme(
  headlineSmall: GoogleFonts.poppins(
    fontSize: 23,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.15,
  ),
  headlineMedium: GoogleFonts.poppins(
    fontSize: 29,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.25,
  ),
  headlineLarge: GoogleFonts.poppins(fontSize: 34, fontWeight: FontWeight.w400),
  titleLarge: GoogleFonts.poppins(
    fontSize: 19,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.15,
  ),
  bodyLarge: GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.5,
  ),
  bodyMedium: GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.25,
  ),
  labelLarge: GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    letterSpacing: 1.25,
  ),
  bodySmall: GoogleFonts.poppins(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.4,
  ),
  labelSmall: GoogleFonts.poppins(
    fontSize: 10,
    fontWeight: FontWeight.w400,
    letterSpacing: 1.5,
  ),
);

ThemeData lightTheme = ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: primaryColor,
    primary: primaryColor,
    onPrimary: Colors.white,
    secondary: secondaryColor,
    onSecondary: Colors.white,
    surface: Colors.white,
    onSurface: Colors.black,
    brightness: Brightness.light,
  ),
  scaffoldBackgroundColor: Colors.white,
  textTheme: myTextTheme.copyWith(
    titleLarge: myTextTheme.titleLarge?.copyWith(color: Colors.black),
    bodyMedium: myTextTheme.bodyMedium?.copyWith(color: Colors.black),
    bodyLarge: myTextTheme.bodyLarge?.copyWith(color: Colors.black),
  ),
  appBarTheme: AppBarTheme(
    elevation: 0,
    backgroundColor: primaryColor,
    foregroundColor: Colors.white,
    titleTextStyle: myTextTheme.titleLarge?.copyWith(color: Colors.white),
    iconTheme: const IconThemeData(color: Colors.white),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: secondaryColor,
      foregroundColor: Colors.white,
      textStyle: const TextStyle(),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(8)),
      ),
    ),
  ),
  useMaterial3: true,
);

ThemeData darkTheme = ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: primaryColor,
    primary: primaryColor,
    onPrimary: Colors.black,
    secondary: secondaryColor,
    onSecondary: Colors.black,
    surface: Colors.black,
    onSurface: Colors.white,
    brightness: Brightness.dark,
  ),
  scaffoldBackgroundColor: Colors.black,
  textTheme: myTextTheme.copyWith(
    titleLarge: myTextTheme.titleLarge?.copyWith(color: Colors.white),
    bodyMedium: myTextTheme.bodyMedium?.copyWith(color: Colors.white),
    bodyLarge: myTextTheme.bodyLarge?.copyWith(color: Colors.white),
  ),
  appBarTheme: AppBarTheme(
    elevation: 0,
    backgroundColor: const Color(0xFF333333),
    foregroundColor: Colors.white,
    titleTextStyle: myTextTheme.titleLarge?.copyWith(color: Colors.white),
    iconTheme: IconThemeData(color: secondaryColor),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: secondaryColor,
      foregroundColor: Colors.black,
      textStyle: const TextStyle(),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(8)),
      ),
    ),
  ),
  useMaterial3: true,
);
