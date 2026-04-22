import 'package:flutter/material.dart';

class AppColors {
  // Primary colors
  static const Color primary = Color(0xFF4CAF50);
  static const Color secondary = Color(0xFF2E7D32);

  // Background colors
  static const Color background = Color(0xFFF5F5F5);
  static const Color surface = Colors.white;

  // Text colors
  static const Color textPrimary = Colors.black;
  static const Color textSecondary = Colors.grey;

  // Status colors
  static const Color success = Colors.green;
  static const Color error = Colors.red;
  static const Color warning = Colors.orange;

  // 🌙 Dark Mode Colors
  static const Color darkBackground = Color(0xFF121212);
  static const Color darkSurface = Color(0xFF1E1E1E);

  static const Color primaryDark = Color(0xFF4CAF50);
  static const Color secondaryDark = Color(0xFF81C784);

  static const Color textPrimaryDark = Colors.white;
  static const Color textSecondaryDark = Color(0xFFB0B0B0);

  static const Color errorDark = Colors.redAccent;
}

class ThemeColor {
  static final lightTheme = ThemeData(
    primaryColor: AppColors.primary,
    brightness: Brightness.light,
  );

  static final darkTheme = ThemeData(
    primaryColor: AppColors.primaryDark,
    brightness: Brightness.dark,
  );
}

