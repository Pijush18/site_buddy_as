import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app_colors.dart';
import 'app_spacing.dart';
import 'app_text_theme.dart';

/// Application theme configuration for SiteBuddy.
/// 
/// Provides complete light and dark theme configurations
/// with industrial engineering aesthetics.
abstract class AppThemeData {
  // ==========================================================================
  // Light Theme
  // ==========================================================================

  /// Light theme configuration
  static ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    
    // Color scheme
    colorScheme: const ColorScheme.light(
      primary: AppColors.safetyAmber,
      onPrimary: Colors.white,
      primaryContainer: Color(0xFFFEF3C7),
      onPrimaryContainer: AppColors.deepNavy,
      secondary: AppColors.technicalBlue,
      onSecondary: Colors.white,
      secondaryContainer: Color(0xFFDBEAFE),
      onSecondaryContainer: AppColors.deepNavy,
      tertiary: AppColors.success,
      onTertiary: Colors.white,
      error: AppColors.error,
      onError: Colors.white,
      surface: Colors.white,
      onSurface: AppColors.deepNavy,
      surfaceContainerHighest: AppColors.surfaceLightBg,
      outline: AppColors.cardBorderLight,
      outlineVariant: AppColors.cardBorderLight,
    ),

    // Typography
    textTheme: AppTextTheme.textTheme,

    // AppBar theme
    appBarTheme: const AppBarTheme(
      elevation: 0,
      scrolledUnderElevation: 2,
      backgroundColor: AppColors.deepCharcoal,
      foregroundColor: AppColors.textPrimary,
      surfaceTintColor: Colors.transparent,
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      titleTextStyle: AppTextTheme.appBarTitle,
      centerTitle: false,
    ),

    // Bottom Navigation Bar theme
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      selectedItemColor: AppColors.safetyAmber,
      unselectedItemColor: AppColors.charcoal500,
      selectedLabelStyle: AppTextTheme.bottomNavLabel,
      unselectedLabelStyle: AppTextTheme.bottomNavLabel,
      elevation: 8,
      showSelectedLabels: true,
      showUnselectedLabels: true,
    ),

    // Navigation Bar theme (Material 3)
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: Colors.white,
      indicatorColor: AppColors.safetyAmber.withValues(alpha: 0.2),
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      height: AppSpacing.bottomNavHeight,
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppTextTheme.bottomNavLabel.copyWith(
            color: AppColors.safetyAmber,
          );
        }
        return AppTextTheme.bottomNavLabel.copyWith(
          color: AppColors.charcoal500,
        );
      }),
      iconTheme: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return const IconThemeData(
            color: AppColors.safetyAmber,
            size: AppSpacing.iconMd,
          );
        }
        return const IconThemeData(
          color: AppColors.charcoal500,
          size: AppSpacing.iconMd,
        );
      }),
    ),

    // Card theme
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        side: const BorderSide(color: AppColors.cardBorderLight, width: 1),
      ),
      margin: const EdgeInsets.all(AppSpacing.cardMargin),
      clipBehavior: Clip.antiAlias,
    ),

    // Elevated Button theme
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.safetyAmber,
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.buttonPaddingHorizontal,
          vertical: AppSpacing.buttonPaddingVertical,
        ),
        minimumSize: const Size(AppSpacing.buttonMinWidth, AppSpacing.buttonHeightMd),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        ),
        textStyle: AppTextTheme.labelLarge,
      ),
    ),

    // Filled Button theme
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.safetyAmber,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.buttonPaddingHorizontal,
          vertical: AppSpacing.buttonPaddingVertical,
        ),
        minimumSize: const Size(AppSpacing.buttonMinWidth, AppSpacing.buttonHeightMd),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        ),
        textStyle: AppTextTheme.labelLarge,
      ),
    ),

    // Outlined Button theme
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.safetyAmber,
        side: const BorderSide(color: AppColors.safetyAmber, width: 1.5),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.buttonPaddingHorizontal,
          vertical: AppSpacing.buttonPaddingVertical,
        ),
        minimumSize: const Size(AppSpacing.buttonMinWidth, AppSpacing.buttonHeightMd),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        ),
        textStyle: AppTextTheme.labelLarge,
      ),
    ),

    // Text Button theme
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.safetyAmber,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.buttonPaddingHorizontal,
          vertical: AppSpacing.buttonPaddingVertical,
        ),
        textStyle: AppTextTheme.labelLarge,
      ),
    ),

    // Input Decoration theme
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surfaceLight,
      contentPadding: const EdgeInsets.all(AppSpacing.inputPadding),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSpacing.inputRadius),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSpacing.inputRadius),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSpacing.inputRadius),
        borderSide: const BorderSide(color: AppColors.cyberBlue, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSpacing.inputRadius),
        borderSide: const BorderSide(color: AppColors.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSpacing.inputRadius),
        borderSide: const BorderSide(color: AppColors.error, width: 2),
      ),
      labelStyle: AppTextTheme.bodyMedium,
      hintStyle: AppTextTheme.hintText,
      errorStyle: AppTextTheme.errorText,
    ),

    // Floating Action Button theme
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.safetyAmber,
      foregroundColor: Colors.white,
      elevation: 4,
      shape: CircleBorder(),
    ),

    // Chip theme
    chipTheme: ChipThemeData(
      backgroundColor: AppColors.surfaceLight,
      selectedColor: AppColors.safetyAmber,
      secondarySelectedColor: AppColors.technicalBlue,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s, vertical: AppSpacing.xs),
      labelStyle: AppTextTheme.labelMedium,
      secondaryLabelStyle: AppTextTheme.labelMedium,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusCircular),
      ),
    ),

    // Divider theme
    dividerTheme: const DividerThemeData(
      color: AppColors.border,
      thickness: AppSpacing.dividerThickness,
      space: AppSpacing.m,
      indent: AppSpacing.dividerIndent,
      endIndent: AppSpacing.dividerIndent,
    ),

    // Dialog theme
    dialogTheme: DialogThemeData(
      backgroundColor: AppColors.modalBackground,
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      ),
      titleTextStyle: AppTextTheme.titleLarge,
      contentTextStyle: AppTextTheme.bodyMedium,
    ),

    // Bottom Sheet theme
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: AppColors.modalBackground,
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSpacing.radiusXl),
        ),
      ),
      showDragHandle: true,
      dragHandleColor: AppColors.border,
    ),

    // Snackbar theme
    snackBarTheme: SnackBarThemeData(
      backgroundColor: AppColors.deepNavy,
      contentTextStyle: AppTextTheme.bodyMedium.copyWith(color: Colors.white),
      actionTextColor: AppColors.safetyAmber,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      ),
    ),

    // Tab Bar theme
    tabBarTheme: const TabBarThemeData(
      labelColor: AppColors.safetyAmber,
      unselectedLabelColor: AppColors.textSecondary,
      indicatorColor: AppColors.safetyAmber,
      labelStyle: AppTextTheme.tabLabel,
      unselectedLabelStyle: AppTextTheme.tabLabel,
    ),

    // Icon theme
    iconTheme: const IconThemeData(
      color: AppColors.textPrimary,
      size: AppSpacing.iconMd,
    ),

    // Primary Icon theme
    primaryIconTheme: const IconThemeData(
      color: AppColors.safetyAmber,
      size: AppSpacing.iconMd,
    ),

    // List Tile theme
    listTileTheme: const ListTileThemeData(
      contentPadding: EdgeInsets.symmetric(
        horizontal: AppSpacing.listItemPaddingHorizontal,
        vertical: AppSpacing.listItemPadding,
      ),
      titleTextStyle: AppTextTheme.titleMedium,
      subtitleTextStyle: AppTextTheme.bodySmall,
      iconColor: AppColors.textSecondary,
    ),

    // Switch theme
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.safetyAmber;
        }
        return AppColors.textSecondary;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.safetyAmber.withValues(alpha: 0.5);
        }
        return AppColors.border;
      }),
    ),

    // Checkbox theme
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.safetyAmber;
        }
        return Colors.transparent;
      }),
      checkColor: WidgetStateProperty.all(Colors.white),
      side: const BorderSide(color: AppColors.border, width: 2),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
      ),
    ),

    // Radio theme
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.safetyAmber;
        }
        return AppColors.textSecondary;
      }),
    ),

    // Progress Indicator theme
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: AppColors.safetyAmber,
      linearTrackColor: AppColors.surfaceLight,
      circularTrackColor: AppColors.surfaceLight,
    ),

    // Slider theme
    sliderTheme: SliderThemeData(
      activeTrackColor: AppColors.safetyAmber,
      inactiveTrackColor: AppColors.surfaceLight,
      thumbColor: AppColors.safetyAmber,
      overlayColor: AppColors.safetyAmber.withValues(alpha: 0.2),
    ),

    // Tooltip theme
    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(
        color: AppColors.surfaceLightBg,
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
      ),
      textStyle: AppTextTheme.bodySmall.copyWith(color: AppColors.deepNavy),
    ),
  );

  // ==========================================================================
  // Dark Theme
  // ==========================================================================

  /// Dark theme configuration (industrial-grade, low blue-light)
  static ThemeData get darkTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,

    // Color scheme
    colorScheme: const ColorScheme.dark(
      primary: AppColors.safetyAmber,
      onPrimary: Colors.white,
      primaryContainer: Color(0xFF92400E),
      onPrimaryContainer: Colors.white,
      secondary: AppColors.technicalBlueDark,
      onSecondary: AppColors.darkBase,
      secondaryContainer: Color(0xFF164B73),
      onSecondaryContainer: AppColors.technicalBlueDark,
      tertiary: AppColors.success,
      onTertiary: Colors.white,
      error: AppColors.error,
      onError: Colors.white,
      surface: AppColors.darkBase,
      onSurface: Colors.white,
      surfaceContainerHighest: Color(0xFF151921),
      outline: AppColors.cardBorderDark,
      outlineVariant: AppColors.cardBorderDark,
    ),

    // Typography
    textTheme: AppTextTheme.textTheme,

    // AppBar theme
    appBarTheme: const AppBarTheme(
      elevation: 0,
      scrolledUnderElevation: 2,
      backgroundColor: AppColors.darkBase,
      foregroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      titleTextStyle: AppTextTheme.appBarTitle,
      centerTitle: false,
    ),

    // Bottom Navigation Bar theme
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      type: BottomNavigationBarType.fixed,
      backgroundColor: Color(0xFF111820),
      selectedItemColor: AppColors.safetyAmber,
      unselectedItemColor: AppColors.textSecondary,
      selectedLabelStyle: AppTextTheme.bottomNavLabel,
      unselectedLabelStyle: AppTextTheme.bottomNavLabel,
      elevation: 8,
      showSelectedLabels: true,
      showUnselectedLabels: true,
    ),

    // Navigation Bar theme (Material 3)
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: const Color(0xFF111820),
      indicatorColor: AppColors.safetyAmber.withValues(alpha: 0.2),
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      height: AppSpacing.bottomNavHeight,
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppTextTheme.bottomNavLabel.copyWith(
            color: AppColors.safetyAmber,
          );
        }
        return AppTextTheme.bottomNavLabel;
      }),
      iconTheme: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return const IconThemeData(
            color: AppColors.safetyAmber,
            size: AppSpacing.iconMd,
          );
        }
        return const IconThemeData(
          color: AppColors.textSecondary,
          size: AppSpacing.iconMd,
        );
      }),
    ),

    // Card theme
    cardTheme: CardThemeData(
      color: const Color(0xFF111820),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        side: const BorderSide(color: AppColors.cardBorderDark, width: 1),
      ),
      margin: const EdgeInsets.all(AppSpacing.cardMargin),
      clipBehavior: Clip.antiAlias,
    ),

    // Elevated Button theme
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.safetyAmber,
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.buttonPaddingHorizontal,
          vertical: AppSpacing.buttonPaddingVertical,
        ),
        minimumSize: const Size(AppSpacing.buttonMinWidth, AppSpacing.buttonHeightMd),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        ),
        textStyle: AppTextTheme.labelLarge,
      ),
    ),

    // Filled Button theme
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.safetyAmber,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.buttonPaddingHorizontal,
          vertical: AppSpacing.buttonPaddingVertical,
        ),
        minimumSize: const Size(AppSpacing.buttonMinWidth, AppSpacing.buttonHeightMd),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        ),
        textStyle: AppTextTheme.labelLarge,
      ),
    ),

    // Outlined Button theme
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.safetyAmber,
        side: const BorderSide(color: AppColors.safetyAmber, width: 1.5),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.buttonPaddingHorizontal,
          vertical: AppSpacing.buttonPaddingVertical,
        ),
        minimumSize: const Size(AppSpacing.buttonMinWidth, AppSpacing.buttonHeightMd),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        ),
        textStyle: AppTextTheme.labelLarge,
      ),
    ),

    // Text Button theme
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.safetyAmber,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.buttonPaddingHorizontal,
          vertical: AppSpacing.buttonPaddingVertical,
        ),
        textStyle: AppTextTheme.labelLarge,
      ),
    ),

    // Input Decoration theme
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surfaceLight,
      contentPadding: const EdgeInsets.all(AppSpacing.inputPadding),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSpacing.inputRadius),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSpacing.inputRadius),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSpacing.inputRadius),
        borderSide: const BorderSide(color: AppColors.cyberBlue, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSpacing.inputRadius),
        borderSide: const BorderSide(color: AppColors.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSpacing.inputRadius),
        borderSide: const BorderSide(color: AppColors.error, width: 2),
      ),
      labelStyle: AppTextTheme.bodyMedium,
      hintStyle: AppTextTheme.hintText,
      errorStyle: AppTextTheme.errorText,
    ),

    // Floating Action Button theme
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.safetyAmber,
      foregroundColor: Colors.white,
      elevation: 4,
      shape: CircleBorder(),
    ),

    // Chip theme
    chipTheme: ChipThemeData(
      backgroundColor: AppColors.surfaceLight,
      selectedColor: AppColors.safetyAmber,
      secondarySelectedColor: AppColors.technicalBlue,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s, vertical: AppSpacing.xs),
      labelStyle: AppTextTheme.labelMedium,
      secondaryLabelStyle: AppTextTheme.labelMedium,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusCircular),
      ),
    ),

    // Divider theme
    dividerTheme: const DividerThemeData(
      color: AppColors.border,
      thickness: AppSpacing.dividerThickness,
      space: AppSpacing.m,
      indent: AppSpacing.dividerIndent,
      endIndent: AppSpacing.dividerIndent,
    ),

    // Dialog theme
    dialogTheme: DialogThemeData(
      backgroundColor: AppColors.modalBackground,
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      ),
      titleTextStyle: AppTextTheme.titleLarge,
      contentTextStyle: AppTextTheme.bodyMedium,
    ),

    // Bottom Sheet theme
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: AppColors.modalBackground,
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSpacing.radiusXl),
        ),
      ),
      showDragHandle: true,
      dragHandleColor: AppColors.border,
    ),

    // Snackbar theme
    snackBarTheme: SnackBarThemeData(
      backgroundColor: AppColors.deepNavy,
      contentTextStyle: AppTextTheme.bodyMedium.copyWith(color: Colors.white),
      actionTextColor: AppColors.safetyAmber,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      ),
    ),

    // Tab Bar theme
    tabBarTheme: const TabBarThemeData(
      labelColor: AppColors.safetyAmber,
      unselectedLabelColor: AppColors.textSecondary,
      indicatorColor: AppColors.safetyAmber,
      labelStyle: AppTextTheme.tabLabel,
      unselectedLabelStyle: AppTextTheme.tabLabel,
    ),

    // Icon theme
    iconTheme: const IconThemeData(
      color: AppColors.textPrimary,
      size: AppSpacing.iconMd,
    ),

    // Primary Icon theme
    primaryIconTheme: const IconThemeData(
      color: AppColors.safetyAmber,
      size: AppSpacing.iconMd,
    ),

    // List Tile theme
    listTileTheme: const ListTileThemeData(
      contentPadding: EdgeInsets.symmetric(
        horizontal: AppSpacing.listItemPaddingHorizontal,
        vertical: AppSpacing.listItemPadding,
      ),
      titleTextStyle: AppTextTheme.titleMedium,
      subtitleTextStyle: AppTextTheme.bodySmall,
      iconColor: AppColors.textSecondary,
    ),

    // Switch theme
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.safetyAmber;
        }
        return AppColors.textSecondary;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.safetyAmber.withValues(alpha: 0.5);
        }
        return AppColors.border;
      }),
    ),

    // Checkbox theme
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.safetyAmber;
        }
        return Colors.transparent;
      }),
      checkColor: WidgetStateProperty.all(Colors.white),
      side: const BorderSide(color: AppColors.border, width: 2),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
      ),
    ),

    // Radio theme
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.safetyAmber;
        }
        return AppColors.textSecondary;
      }),
    ),

    // Progress Indicator theme
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: AppColors.safetyAmber,
      linearTrackColor: AppColors.surfaceLight,
      circularTrackColor: AppColors.surfaceLight,
    ),

    // Slider theme
    sliderTheme: SliderThemeData(
      activeTrackColor: AppColors.safetyAmber,
      inactiveTrackColor: AppColors.surfaceLight,
      thumbColor: AppColors.safetyAmber,
      overlayColor: AppColors.safetyAmber.withValues(alpha: 0.2),
    ),

    // Tooltip theme
    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(
        color: const Color(0xFF1F2937),
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
      ),
      textStyle: AppTextTheme.bodySmall.copyWith(color: Colors.white),
    ),
  );
}
