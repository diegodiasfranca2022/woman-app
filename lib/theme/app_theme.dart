import 'package:flutter/material.dart';

class AppTheme {
  static const blush = Color(0xFFF6DDE5);
  static const antiqueRose = Color(0xFFC78398);
  static const wine = Color(0xFF702D49);
  static const roseGold = Color(0xFFC6A06A);

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFFF9FB),
        colorScheme: ColorScheme.fromSeed(
          seedColor: wine,
          primary: wine,
          secondary: antiqueRose,
          surface: Colors.white,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFFFF9FB),
          foregroundColor: wine,
          centerTitle: true,
          elevation: 0,
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
        ),
      );
}
