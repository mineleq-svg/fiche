import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    primaryColor: const Color(0xFF1E88E5),
    colorScheme: const ColorScheme.light(
      primary: Color(0xFF1E88E5),
      secondary: Color(0xFF4CAF50),
      background: Color(0xFFF5F5F5),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1E88E5),
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    useMaterial3: true,
  );

  static ThemeData darkTheme = ThemeData(
    primaryColor: const Color(0xFF1565C0),
    colorScheme: const ColorScheme.dark(
      primary: Color(0xFF1565C0),
      secondary: Color(0xFF388E3C),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1565C0),
      elevation: 0,
    ),
    useMaterial3: true,
  );
}