import 'package:flutter/material.dart';

class AppColors {
  static const ink = Color(0xFF17231F);
  static const muted = Color(0xFF7B8982);
  static const green = Color(0xFF21865B);
  static const greenDark = Color(0xFF176B48);
  static const mint = Color(0xFFE7F4EC);
  static const canvas = Color(0xFFF7F9F6);
  static const card = Color(0xFFFFFFFF);
  static const border = Color(0xFFE7ECE8);
  static const orange = Color(0xFFF3A45B);
}

class AppTheme {
  static final ValueNotifier<Color> accent = ValueNotifier<Color>(AppColors.green);
  static void setAccent(Color color) => accent.value = color;
  static ThemeData get light {
    final base = ThemeData(
      useMaterial3: true,
      fontFamily: 'sans-serif',
      scaffoldBackgroundColor: AppColors.canvas,
      colorScheme: ColorScheme.fromSeed(
        seedColor: accent.value,
        brightness: Brightness.light,
        surface: AppColors.card,
      ),
    );
    return base.copyWith(
      textTheme: base.textTheme.apply(bodyColor: AppColors.ink, displayColor: AppColors.ink),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.canvas,
        foregroundColor: AppColors.ink,
        elevation: 0,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.card,
        hintStyle: const TextStyle(color: AppColors.muted),
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 17),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.green, width: 1.5),
        ),
      ),
    );
  }
}
