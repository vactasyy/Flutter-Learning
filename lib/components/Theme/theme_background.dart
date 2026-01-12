import 'package:flutter/material.dart';

class AppTheme {
  // 🎨 Color Palette (sesuai permintaan & UI gambar)
  static const Color primaryColor = Color(0xFF3F51B5); // Indigo
  static const Color accentColor = Color(0xFF03DAC6); // Teal
  static const Color backgroundColor = Color(0xFF121212); // Dark bg
  static const Color surfaceColor = Color(0xFF1F2933); // Panel / Card
  static const Color inputFillColor = Color(0xFF24303C); // Input field
  static const Color primaryTextColor = Color(0xFFFFFFFF);
  static const Color secondaryTextColor = Color(0xFFB0B0B0);
  static const Color dividerColor = Color(0xFF2E2E2E);

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,

    // Scaffold
    scaffoldBackgroundColor: backgroundColor,

    // 🎯 Color Scheme
    colorScheme: const ColorScheme.dark(
      primary: primaryColor,
      secondary: accentColor,
      background: backgroundColor,
      surface: surfaceColor,
      onPrimary: Colors.white,
      onSecondary: Colors.black,
      onBackground: primaryTextColor,
      onSurface: primaryTextColor,
      error: Colors.redAccent,
    ),

    // 📝 Text Theme (hierarchy jelas seperti desain)
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: primaryTextColor,
      ),
      headlineMedium: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: primaryTextColor,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        color: primaryTextColor,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        color: secondaryTextColor,
      ),
      labelSmall: TextStyle(
        fontSize: 12,
        color: secondaryTextColor,
        letterSpacing: 1.2,
      ),
    ),

    // ✏️ Input Fields (SESUAI UI GAMBAR)
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: inputFillColor,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 14,
      ),
      hintStyle: const TextStyle(color: secondaryTextColor),
      labelStyle: const TextStyle(color: secondaryTextColor),
      prefixIconColor: secondaryTextColor,
      suffixIconColor: secondaryTextColor,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.transparent),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: primaryColor, width: 1.5),
      ),
    ),

    // 🔘 Primary Button (Login / Sign Up)
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        minimumSize: const Size(double.infinity, 48),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),

    // 🔳 Social / Secondary Buttons
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: primaryTextColor,
        side: const BorderSide(color: dividerColor),
        minimumSize: const Size(double.infinity, 48),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),

    // ➖ Divider
    dividerTheme: const DividerThemeData(
      color: dividerColor,
      thickness: 0.6,
    ),

    // 🔗 TextButton (Forgot password / links)
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: accentColor,
        textStyle: const TextStyle(fontSize: 13),
      ),
    ),

    // 🧭 AppBar
    appBarTheme: const AppBarTheme(
      backgroundColor: backgroundColor,
      elevation: 0,
      centerTitle: true,
      iconTheme: IconThemeData(color: Colors.white),
      titleTextStyle: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    ),
  );
}
