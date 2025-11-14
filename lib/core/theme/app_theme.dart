import 'package:flutter/material.dart';
import 'package:portfolio/core/theme/app_colors.dart';
import 'package:portfolio/core/theme/text_theme.dart';

class AppTheme {
  static ThemeData lightTheme = commonTheme.copyWith(
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.backgroundLight,
    textTheme: Typography.blackMountainView
        .merge(appTextTheme)
        .apply(bodyColor: AppColors.textPrimaryLight, displayColor: AppColors.textPrimaryLight),
    bottomSheetTheme:
        commonTheme.bottomSheetTheme.copyWith(backgroundColor: AppColors.cardBackgroundLight),
    appBarTheme: commonTheme.appBarTheme
        .copyWith(
          backgroundColor: AppColors.cardBackgroundLight, 
          foregroundColor: AppColors.textPrimaryLight,
          elevation: 0,
        ),
    inputDecorationTheme: commonTheme.inputDecorationTheme
        .copyWith(fillColor: const Color(0xFFF1F1F1)),
    colorScheme: lightColorScheme,
    canvasColor: AppColors.cardBackgroundLight,
    cardColor: AppColors.cardBackgroundLight,
    tabBarTheme: const TabBarTheme(
      unselectedLabelColor: AppColors.textSecondaryLight,
      labelColor: AppColors.textPrimaryLight,
      indicatorSize: TabBarIndicatorSize.label,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.all(18),
      ),
    ),
  );

  static ThemeData darkTheme = commonTheme.copyWith(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.scaffoldBackground,
    textTheme: Typography.blackMountainView
        .merge(appTextTheme)
        .apply(bodyColor: AppColors.textPrimaryDark, displayColor: AppColors.textPrimaryDark),
    bottomSheetTheme: commonTheme.bottomSheetTheme
        .copyWith(backgroundColor: AppColors.mediumGray),
    appBarTheme: commonTheme.appBarTheme.copyWith(
        backgroundColor: AppColors.backgroundDark,
        foregroundColor: AppColors.textPrimaryDark,
        elevation: 0,
    ),
    inputDecorationTheme: commonTheme.inputDecorationTheme.copyWith(
      fillColor: AppColors.lightGray.withOpacity(.10),
    ),
    colorScheme: darkColorScheme,
    dividerColor: const Color(0xFFF0F3F6).withOpacity(.1),
    canvasColor: AppColors.cardBackgroundDark,
    cardColor: AppColors.cardBackgroundDark,
    tabBarTheme: const TabBarTheme(
      unselectedLabelColor: AppColors.textSecondaryDark,
      labelColor: AppColors.textPrimaryDark,
      indicatorSize: TabBarIndicatorSize.label,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.all(18),
      ),
    ),
  );
}

final commonTheme = ThemeData(
  useMaterial3: false,
  appBarTheme: const AppBarTheme(elevation: 0),
  bottomSheetTheme: const BottomSheetThemeData(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide.none,
    ),
    contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 14),
    filled: true,
    hintStyle: const TextStyle(color: AppColors.textGray),
  ),
  textSelectionTheme: const TextSelectionThemeData(
    cursorColor: AppColors.primary,
  ),
);

const lightColorScheme = ColorScheme.light(
  primary: AppColors.primary,
  secondary: AppColors.primaryLight,
  surface: AppColors.cardBackgroundLight,
  background: AppColors.backgroundLight,
  onPrimary: Colors.white,
  onSecondary: Colors.white,
  onSurface: AppColors.textPrimaryLight,
  onBackground: AppColors.textPrimaryLight,
);

const darkColorScheme = ColorScheme.dark(
  primary: AppColors.primary,
  secondary: AppColors.primaryLight,
  surface: AppColors.cardBackgroundDark,
  background: AppColors.scaffoldBackground,
  onPrimary: Colors.white,
  onSecondary: Colors.white,
  onSurface: AppColors.textPrimaryDark,
  onBackground: AppColors.textPrimaryDark,
);
