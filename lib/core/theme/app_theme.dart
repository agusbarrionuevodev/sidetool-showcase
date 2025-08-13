import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  static const Color primaryColor = Color(0xFFE53E3E);
  static const Color secondaryColor = Color(0xFF00B4D8);
  static const Color backgroundColor = Color(0xFFFAFAFA);
  static const Color surfaceColor = Color(0xFFFFFFFF);
  static const Color cardColor = Color(0xFFFFFFFF);
  static const Color primaryTextColor = Color(0xFF1A1A1A);
  static const Color secondaryTextColor = Color(0xFF757575);
  static const Color errorColor = Color(0xFFE53E3E);
  static const Color borderColor = Color(0xFFE0E0E0);
  static const Color shadowColor = Color(0x1A000000);

  static const Color accentRed = Color(0xFFE53E3E);
  static const Color lightRed = Color(0xFFFFE6E6);

  static const double spacing4 = 4.0;
  static const double spacing8 = 8.0;
  static const double spacing12 = 12.0;
  static const double spacing16 = 16.0;
  static const double spacing20 = 20.0;
  static const double spacing24 = 24.0;
  static const double spacing32 = 32.0;

  static const double radius8 = 8.0;
  static const double radius12 = 12.0;
  static const double radius16 = 16.0;

  static const double elevation2 = 2.0;

  static const TextTheme textTheme = TextTheme(
    headlineSmall: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: primaryTextColor),
    titleMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: primaryTextColor),
    titleSmall: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: secondaryTextColor),
    bodyLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.normal, color: primaryTextColor),
    bodyMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.normal, color: primaryTextColor),
    bodySmall: TextStyle(fontSize: 12, fontWeight: FontWeight.normal, color: secondaryTextColor),
  );

  static ButtonStyle primaryButtonStyle = ElevatedButton.styleFrom(
    backgroundColor: primaryColor,
    foregroundColor: Colors.white,
    elevation: elevation2,
    padding: const EdgeInsets.symmetric(horizontal: spacing24, vertical: spacing12),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius8)),
    shadowColor: primaryColor.withValues(alpha: 0.3),
  );

  static ButtonStyle textButtonStyle = TextButton.styleFrom(
    foregroundColor: primaryColor,
    padding: const EdgeInsets.symmetric(horizontal: spacing16, vertical: spacing8),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius8)),
  );

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: const ColorScheme.light(
        primary: primaryColor,
        secondary: secondaryColor,
        surface: surfaceColor,
        error: errorColor,
        onPrimary: Colors.white,
        onSecondary: Colors.black,
        onSurface: primaryTextColor,
        onError: Colors.white,
      ),
      textTheme: textTheme,
      appBarTheme: const AppBarTheme(
        backgroundColor: Color.fromARGB(255, 239, 122, 122),
        foregroundColor: primaryTextColor,
        elevation: 1,
        centerTitle: true,
        titleTextStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: primaryTextColor),
      ),
      cardTheme: CardThemeData(
        color: cardColor,
        elevation: elevation2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius12)),
        margin: const EdgeInsets.symmetric(horizontal: spacing16, vertical: spacing8),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(style: primaryButtonStyle),
      textButtonTheme: TextButtonThemeData(style: textButtonStyle),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius8),
          borderSide: const BorderSide(color: borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius8),
          borderSide: const BorderSide(color: borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius8),
          borderSide: const BorderSide(color: primaryColor, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius8),
          borderSide: const BorderSide(color: errorColor),
        ),
        filled: true,
        fillColor: backgroundColor,
        contentPadding: const EdgeInsets.symmetric(horizontal: spacing16, vertical: spacing12),
      ),
      dividerTheme: const DividerThemeData(color: borderColor, thickness: 1, space: 1),
      iconTheme: const IconThemeData(color: secondaryTextColor, size: 24),
      chipTheme: ChipThemeData(
        backgroundColor: backgroundColor,
        selectedColor: lightRed,
        labelStyle: textTheme.bodyMedium,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius16)),
        side: const BorderSide(color: accentRed, width: 1),
      ),
      scaffoldBackgroundColor: backgroundColor,
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: const ColorScheme.dark(
        primary: primaryColor,
        secondary: secondaryColor,
        surface: Color(0xFF1E1E1E),
        error: errorColor,
        onPrimary: Colors.white,
        onSecondary: Colors.black,
        onSurface: Colors.white,
        onError: Colors.white,
      ),
      textTheme: textTheme.apply(bodyColor: Colors.white, displayColor: Colors.white),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF1E1E1E),
        foregroundColor: Colors.white,
        elevation: 1,
        centerTitle: true,
        titleTextStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Colors.white),
      ),
      cardTheme: CardThemeData(
        color: const Color(0xFF1E1E1E),
        elevation: elevation2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius12)),
        margin: const EdgeInsets.symmetric(horizontal: spacing16, vertical: spacing8),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(style: primaryButtonStyle),
      textButtonTheme: TextButtonThemeData(style: textButtonStyle),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius8),
          borderSide: const BorderSide(color: Color(0xFF424242)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius8),
          borderSide: const BorderSide(color: Color(0xFF424242)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius8),
          borderSide: const BorderSide(color: primaryColor, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius8),
          borderSide: const BorderSide(color: errorColor),
        ),
        filled: true,
        fillColor: const Color(0xFF1E1E1E),
        contentPadding: const EdgeInsets.symmetric(horizontal: spacing16, vertical: spacing12),
      ),
      dividerTheme: const DividerThemeData(color: Color(0xFF424242), thickness: 1, space: 1),
      iconTheme: const IconThemeData(color: Colors.white70, size: 24),
      chipTheme: ChipThemeData(
        backgroundColor: const Color(0xFF1E1E1E),
        selectedColor: const Color(0xFF2A1A1A),
        labelStyle: textTheme.bodyMedium?.copyWith(color: Colors.white),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius16)),
        side: const BorderSide(color: accentRed, width: 1),
      ),
      scaffoldBackgroundColor: const Color(0xFF121212),
    );
  }
} 