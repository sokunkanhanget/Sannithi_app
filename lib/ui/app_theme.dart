import 'package:flutter/material.dart';

class AppTheme {
  static const Color primary = Colors.blueAccent;
  static const Color background = Colors.white;
  static const Color border = Colors.black;
  static const double radius = 5;

  static ThemeData get theme {
    return ThemeData(
      fontFamily: 'Roboto',
      scaffoldBackgroundColor: background,
      appBarTheme: AppBarTheme(
        backgroundColor: const Color(0xFF000080),
        foregroundColor: Colors.white,
        scrolledUnderElevation: 0,
        titleTextStyle: TextStyle(
          fontFamily: 'Roboto',
          fontSize: 28,
          fontWeight: FontWeight.w500,
          color: Colors.white,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius),
          ),
        ),
      ),
    );
  }
}
