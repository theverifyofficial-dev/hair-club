import 'package:flutter/material.dart';
import 'package:hair_club/Utilites/App_Color.dart';

class AppTheme {

  /// =========================
  /// DARK THEME
  /// =========================

  static ThemeData darkTheme =
  ThemeData(

    brightness: Brightness.dark,

    fontFamily: 'Poppins',

    scaffoldBackgroundColor:
    AppColors.darkBackground,

    primaryColor:
    AppColors.primary,

    cardColor:
    AppColors.darkCard,

    dividerColor:
    Colors.white12,

    colorScheme:
    const ColorScheme.dark(

      primary:
      AppColors.primary,

      secondary:
      AppColors.primary,
    ),

    appBarTheme:
    const AppBarTheme(

      backgroundColor:
      Colors.transparent,

      elevation: 0,

      centerTitle: false,

      iconTheme: IconThemeData(
        color: Colors.white,
      ),

      titleTextStyle: TextStyle(

        color: Colors.white,

        fontSize: 22,

        fontWeight: FontWeight.bold,
      ),
    ),

    bottomNavigationBarTheme:
    const BottomNavigationBarThemeData(

      backgroundColor:
      AppColors.darkSecondary,

      selectedItemColor:
      AppColors.primary,

      unselectedItemColor:
      AppColors.grey,

      type:
      BottomNavigationBarType.fixed,
    ),

    inputDecorationTheme:
    InputDecorationTheme(

      filled: true,

      fillColor:
      AppColors.darkCard,

      hintStyle:
      const TextStyle(
        color: AppColors.grey,
      ),

      border: OutlineInputBorder(

        borderRadius:
        BorderRadius.circular(16),

        borderSide:
        BorderSide.none,
      ),
    ),

    textTheme:
    const TextTheme(

      bodyLarge: TextStyle(
        color: Colors.white,
      ),

      bodyMedium: TextStyle(
        color: Colors.white,
      ),

      titleLarge: TextStyle(
        color: Colors.white,
      ),
    ),
  );

  /// =========================
  /// LIGHT THEME
  /// =========================

  static ThemeData lightTheme =
  ThemeData(

    brightness: Brightness.light,

    fontFamily: 'Poppins',

    scaffoldBackgroundColor:
    AppColors.lightBackground,

    primaryColor:
    AppColors.primary,

    cardColor:
    AppColors.lightCard,

    dividerColor:
    Colors.black12,

    colorScheme:
    const ColorScheme.light(

      primary:
      AppColors.primary,

      secondary:
      AppColors.primary,
    ),

    appBarTheme:
    const AppBarTheme(

      backgroundColor:
      Colors.white,

      elevation: 0,

      centerTitle: false,

      iconTheme: IconThemeData(
        color: Colors.black,
      ),

      titleTextStyle: TextStyle(

        color: Colors.black,

        fontSize: 22,

        fontWeight: FontWeight.bold,
      ),
    ),

    bottomNavigationBarTheme:
    const BottomNavigationBarThemeData(

      backgroundColor:
      Colors.white,

      selectedItemColor:
      AppColors.primary,

      unselectedItemColor:
      AppColors.grey,

      type:
      BottomNavigationBarType.fixed,
    ),

    inputDecorationTheme:
    InputDecorationTheme(

      filled: true,

      fillColor:
      AppColors.lightSecondary,

      hintStyle:
      const TextStyle(
        color: AppColors.grey,
      ),

      border: OutlineInputBorder(

        borderRadius:
        BorderRadius.circular(16),

        borderSide:
        BorderSide.none,
      ),
    ),

    textTheme:
    const TextTheme(

      bodyLarge: TextStyle(
        color: Colors.black,
      ),

      bodyMedium: TextStyle(
        color: Colors.black,
      ),

      titleLarge: TextStyle(
        color: Colors.black,
      ),
    ),
  );
}