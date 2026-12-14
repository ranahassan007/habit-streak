import 'package:flutter/material.dart';

class HabitColors {
  static const teal = Color(0xFF115E59);
  static const amber = Color(0xFFFBBF24);
  static const mist = Color(0xFFECFDF5);
  static const ink = Color(0xFF134E4A);
  static const muted = Color(0xFF5F8A84);
}

ThemeData buildHabitTheme() {
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: HabitColors.teal,
      brightness: Brightness.light,
      primary: HabitColors.teal,
      onPrimary: const Color(0xFFF0FDFA),
      secondary: HabitColors.amber,
      surface: HabitColors.mist,
    ),
    scaffoldBackgroundColor: HabitColors.mist,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      foregroundColor: HabitColors.teal,
      elevation: 0,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: HabitColors.teal,
        foregroundColor: const Color(0xFFF0FDFA),
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
      ),
    ),
  );
}
