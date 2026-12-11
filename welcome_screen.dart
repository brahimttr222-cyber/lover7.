import 'package:flutter/material.dart';

class NeonColors {
  static const background = Color(0xFF050507);
  static const surface = Color(0xFF111116);
  static const purple = Color(0xFFB026FF);
  static const pink = Color(0xFFFF2E93);
  static const white = Colors.white;
  static const gradient = LinearGradient(
    colors: [purple, pink],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

ThemeData buildNeonTheme() {
  final scheme = const ColorScheme.dark(
    primary: NeonColors.pink,
    secondary: NeonColors.purple,
    surface: NeonColors.surface,
    onSurface: NeonColors.white,
  );
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: NeonColors.background,
    appBarTheme: const AppBarTheme(
      backgroundColor: NeonColors.background,
      elevation: 0,
      centerTitle: true,
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: NeonColors.surface,
      indicatorColor: NeonColors.purple.withOpacity(0.35),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: NeonColors.surface,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: NeonColors.purple, width: 1.5),
      ),
    ),
  );
}
