import 'package:flutter/material.dart';

class AppStyles {
  AppStyles._();

  static const Color primaryColor = Color(0xFF2962FF);
  static const Color secondaryColor = Color(0xFF00BFA5);
  static const Color backgroundColor = Color(0xFFF7F9FC);
  static const Color deepGreyStart = Color(0xFF151515);
  static const Color deepGreyEnd = Color(0xFF1F1F1F);

  static ThemeData theme() {
    final ColorScheme colorScheme = ColorScheme.fromSeed(
      seedColor: primaryColor,
      brightness: Brightness.light,
    );

    return ThemeData(
      colorScheme: colorScheme,
      scaffoldBackgroundColor: backgroundColor,
      useMaterial3: true,
      appBarTheme: const AppBarTheme(centerTitle: true),
      textTheme: const TextTheme(
        headlineSmall: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        bodyMedium: TextStyle(fontSize: 14),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }

  static const TextStyle launcherItemText = TextStyle(
    fontSize: 34,
    fontWeight: FontWeight.w600,
    color: Colors.white,
    height: 1.25,
  );

  static const TextStyle weatherTempText = TextStyle(
    fontSize: 42,
    fontWeight: FontWeight.w700,
    color: Colors.white,
    height: 1.1,
    letterSpacing: -0.5,
  );
}
