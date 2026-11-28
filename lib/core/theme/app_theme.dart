import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';
import 'app_theme_extension.dart';

class AppTheme {
  static const double roundness = AppColors.roundness;

  // LIGHT THEME
  static final ThemeData light = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,

    fontFamily: GoogleFonts.inter().fontFamily,

    colorScheme: const ColorScheme.light(
      // Primary
      primary: AppColors.lightPrimary,
      onPrimary: AppColors.lightOnPrimary,
      primaryContainer: AppColors.lightPrimaryContainer,
      onPrimaryContainer: AppColors.lightOnPrimaryContainer,

      // Secondary
      secondary: AppColors.lightSecondary,
      onSecondary: AppColors.lightOnSecondary,
      secondaryContainer: AppColors.lightSecondaryContainer,
      onSecondaryContainer: AppColors.lightOnSecondaryContainer,

      // Tertiary
      tertiary: AppColors.lightTertiary,
      onTertiary: AppColors.lightOnTertiary,
      tertiaryContainer: AppColors.lightTertiaryContainer,
      onTertiaryContainer: AppColors.lightOnTertiaryContainer,

      // Error
      error: AppColors.lightError,
      onError: AppColors.lightOnError,
      errorContainer: AppColors.lightErrorContainer,
      onErrorContainer: AppColors.lightOnErrorContainer,

      // Surface
      surface: AppColors.lightSurface,
      onSurface: AppColors.lightOnSurface,
      onSurfaceVariant: AppColors.lightOnSurfaceVariant,

      // Outline
      outline: AppColors.lightOutline,
      outlineVariant: AppColors.lightOutlineVariant,

      // Shadows
      shadow: Color(0xFF152B4B),
      scrim: AppColors.lightOnBackground,

      // Inverse
      inverseSurface: Color(0xFF253650),
      onInverseSurface: Color(0xFFF4F7FC),
      inversePrimary: Color(0xFFA7C8FF),
    ),

    scaffoldBackgroundColor: AppColors.lightBackground,

    // BottomNavigation
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Color(0xFFFFFFFF),
      selectedItemColor: Color(0xFF2878F0),
      unselectedItemColor: Color(0xFF71829E),
      selectedLabelStyle: TextStyle(fontWeight: FontWeight.w600),
      unselectedLabelStyle: TextStyle(fontWeight: FontWeight.w400),
      type: BottomNavigationBarType.fixed,
      elevation: 0,
    ),

    // NavigationBar
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.lightSurface,
      indicatorColor: AppColors.lightPrimaryContainer,

      iconTheme: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return const IconThemeData(color: AppColors.lightPrimary);
        }

        return const IconThemeData(color: AppColors.lightOnSurfaceVariant);
      }),

      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return const TextStyle(
            color: AppColors.lightPrimary,
            fontWeight: FontWeight.w600,
          );
        }

        return const TextStyle(color: AppColors.lightOnSurfaceVariant);
      }),

      elevation: 0,
    ),

    extensions: const [
      AppThemeExtension(
        background: AppColors.lightBackground,
        onBackground: AppColors.lightOnBackground,
        surfaceVariant: AppColors.lightSurfaceVariant,
        onSurfaceVariant: AppColors.lightOnSurfaceVariant,

        surfaceDisabled: Color.fromRGBO(20, 35, 63, 0.12),
        onSurfaceDisabled: Color.fromRGBO(20, 35, 63, 0.38),
        backdrop: Color.fromRGBO(20, 35, 63, 0.35),

        elevation0: Colors.transparent,
        elevation1: Color(0xFFFFFFFF),
        elevation2: Color(0xFFF8FAFE),
        elevation3: Color(0xFFF2F6FD),
        elevation4: Color(0xFFEDF3FC),
        elevation5: Color(0xFFE8F0FC),
      ),
    ],

    dividerColor: AppColors.lightOutlineVariant,

    // Inputs
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.lightSurface,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(roundness),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(roundness),
        borderSide: const BorderSide(color: AppColors.lightOutlineVariant),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(roundness),
        borderSide: const BorderSide(color: AppColors.lightPrimary, width: 1.5),
      ),
    ),

    // Buttons
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(roundness),
        ),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(roundness),
        ),
      ),
    ),

    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(roundness),
        ),
      ),
    ),
  );

  // DARK THEME
  static final ThemeData dark = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,

    fontFamily: GoogleFonts.inter().fontFamily,

    colorScheme: const ColorScheme.dark(
      // Primary
      primary: AppColors.darkPrimary,
      onPrimary: AppColors.darkOnPrimary,
      primaryContainer: AppColors.darkPrimaryContainer,
      onPrimaryContainer: AppColors.darkOnPrimaryContainer,

      // Secondary
      secondary: AppColors.darkSecondary,
      onSecondary: AppColors.darkOnSecondary,
      secondaryContainer: AppColors.darkSecondaryContainer,
      onSecondaryContainer: AppColors.darkOnSecondaryContainer,

      // Tertiary
      tertiary: AppColors.darkTertiary,
      onTertiary: AppColors.darkOnTertiary,
      tertiaryContainer: AppColors.darkTertiaryContainer,
      onTertiaryContainer: AppColors.darkOnTertiaryContainer,

      // Error
      error: AppColors.darkError,
      onError: AppColors.darkOnError,
      errorContainer: AppColors.darkErrorContainer,
      onErrorContainer: AppColors.darkOnErrorContainer,

      // Surface
      surface: AppColors.darkSurface,
      onSurface: AppColors.darkOnSurface,
      onSurfaceVariant: AppColors.darkOnSurfaceVariant,

      // Outline
      outline: AppColors.darkOutline,
      outlineVariant: AppColors.darkOutlineVariant,

      // Shadows
      shadow: Colors.black,
      scrim: Colors.black,

      // Inverse
      inverseSurface: AppColors.darkOnBackground,
      onInverseSurface: Color(0xFF24334A),
      inversePrimary: Color(0xFF2878F0),
    ),

    scaffoldBackgroundColor: AppColors.darkBackground,

    // BottomNatigation
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Color(0xFF172235),
      selectedItemColor: Color(0xFF78AAFF),
      unselectedItemColor: Color(0xFFB0BED3),
      selectedLabelStyle: TextStyle(fontWeight: FontWeight.w600),
      unselectedLabelStyle: TextStyle(fontWeight: FontWeight.w400),
      type: BottomNavigationBarType.fixed,
      elevation: 0,
    ),

    // NavigationBar
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.darkSurface,
      indicatorColor: AppColors.darkPrimaryContainer,

      iconTheme: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return const IconThemeData(color: AppColors.darkPrimary);
        }

        return const IconThemeData(color: AppColors.darkOnSurfaceVariant);
      }),

      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return const TextStyle(
            color: AppColors.darkPrimary,
            fontWeight: FontWeight.w600,
          );
        }

        return const TextStyle(color: AppColors.darkOnSurfaceVariant);
      }),

      elevation: 0,
    ),

    extensions: const [
      AppThemeExtension(
        background: AppColors.darkBackground,
        onBackground: AppColors.darkOnBackground,
        surfaceVariant: AppColors.darkSurfaceVariant,
        onSurfaceVariant: AppColors.darkOnSurfaceVariant,

        surfaceDisabled: Color.fromRGBO(232, 238, 248, 0.12),
        onSurfaceDisabled: Color.fromRGBO(232, 238, 248, 0.38),
        backdrop: Color.fromRGBO(0, 0, 0, 0.60),

        elevation0: Colors.transparent,
        elevation1: Color(0xFF1B293D),
        elevation2: Color(0xFF1F2E44),
        elevation3: Color(0xFF24344C),
        elevation4: Color(0xFF273850),
        elevation5: Color(0xFF2B3C56),
      ),
    ],

    dividerColor: AppColors.darkOutlineVariant,

    // Inputs
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.darkSurface,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(roundness),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(roundness),
        borderSide: const BorderSide(color: AppColors.darkOutlineVariant),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(roundness),
        borderSide: const BorderSide(color: AppColors.darkPrimary, width: 1.5),
      ),
    ),

    // Buttons
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(roundness),
        ),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(roundness),
        ),
      ),
    ),

    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(roundness),
        ),
      ),
    ),
  );
}
