import 'package:flutter/material.dart';

/// Industrial color palette for SiteBuddy application.
/// 
/// Provides a comprehensive color system designed for industrial engineering
/// applications with high contrast and accessibility considerations.
abstract class AppColors {
  // ==========================================================================
  // Primary Industrial Palette
  // ==========================================================================

  /// Deep Charcoal - Primary background color
  /// Hex: #121212
  static const Color deepCharcoal = Color(0xFF121212);

  /// Safety Orange - Primary accent color for CTAs and warnings
  /// Hex: #FF8C00
  static const Color safetyOrange = Color(0xFFFF8C00);

  /// Safety Amber - Action/safety vest color for CTAs
  /// Hex: #D97706
  static const Color safetyAmber = Color(0xFFD97706);

  /// Cyber Blue - Secondary accent for interactive elements
  /// Hex: #00E5FF
  static const Color cyberBlue = Color(0xFF00E5FF);

  /// Technical Blue - Light mode primary branding
  /// Hex: #005FB8
  static const Color technicalBlue = Color(0xFF005FB8);

  /// Technical Blue Dark - Dark mode primary branding (low blue-light)
  /// Hex: #38BDF8
  static const Color technicalBlueDark = Color(0xFF38BDF8);

  // ==========================================================================
  // Extended Palette
  // ==========================================================================

  /// Charcoal variants for depth hierarchy
  static const Color charcoal900 = Color(0xFF0D0D0D);
  static const Color charcoal800 = Color(0xFF1A1A1A);
  static const Color charcoal700 = Color(0xFF262626);
  static const Color charcoal600 = Color(0xFF333333);
  static const Color charcoal500 = Color(0xFF404040);

  /// Orange variants for states and gradients
  static const Color orangeLight = Color(0xFFFFAB40);
  static const Color orangeDark = Color(0xFFE67300);
  static const Color orangeAccent = Color(0xFFFF6D00);

  /// Blue variants for information and links
  static const Color blueLight = Color(0xFF6EFFFF);
  static const Color blueDark = Color(0xFF00B2CC);
  static const Color blueAccent = Color(0xFF00B8D4);

  // ==========================================================================
  // Semantic Colors
  // ==========================================================================

  /// Success - Green for completed actions
  static const Color success = Color(0xFF4CAF50);
  static const Color successLight = Color(0xFF81C784);
  static const Color successDark = Color(0xFF388E3C);

  /// Warning - Amber for caution states
  static const Color warning = Color(0xFFFFC107);
  static const Color warningLight = Color(0xFFFFD54F);
  static const Color warningDark = Color(0xFFFFA000);

  /// Error - Red for errors and critical alerts
  static const Color error = Color(0xFFF44336);
  static const Color errorLight = Color(0xFFE57373);
  static const Color errorDark = Color(0xFFD32F2F);

  /// Info - Light blue for informational states
  static const Color info = Color(0xFF2196F3);
  static const Color infoLight = Color(0xFF64B5F6);
  static const Color infoDark = Color(0xFF1976D2);

  // ==========================================================================
  // Surface Colors
  // ==========================================================================

  /// Card and surface backgrounds
  static const Color surface = Color(0xFF1E1E1E);
  static const Color surfaceLight = Color(0xFF2C2C2C);
  static const Color surfaceDark = Color(0xFF151515);

  /// Elevated surfaces with shadows
  static const Color elevatedSurface = Color(0xFF2D2D2D);
  static const Color elevatedSurfaceLight = Color(0xFF383838);

  /// Modal and dialog backgrounds
  static const Color modalBackground = Color(0xFF252525);

  /// Light mode surface background
  /// Hex: #F0F4F8
  static const Color surfaceLightBg = Color(0xFFF0F4F8);

  /// Dark mode base background
  /// Hex: #0A0E14
  static const Color darkBase = Color(0xFF0A0E14);

  // ==========================================================================
  // Text Colors
  // ==========================================================================

  /// Deep Navy - Light mode primary headings for maximum contrast
  /// Hex: #001B2E
  static const Color deepNavy = Color(0xFF001B2E);

  /// Primary text on dark backgrounds
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textPrimaryDark = Color(0xFFE0E0E0);

  /// Secondary text with reduced emphasis
  static const Color textSecondary = Color(0xFFB0B0B0);
  static const Color textSecondaryDark = Color(0xFF9E9E9E);

  /// Tertiary text for hints and placeholders
  static const Color textHint = Color(0xFF757575);
  static const Color textDisabled = Color(0xFF616161);

  /// Text on accent colors
  static const Color textOnPrimary = Color(0xFF121212);
  static const Color textOnAccent = Color(0xFF000000);

  // ==========================================================================
  // Border Colors
  // ==========================================================================

  /// Standard borders
  static const Color border = Color(0xFF404040);
  static const Color borderLight = Color(0xFF505050);
  static const Color borderDark = Color(0xFF2A2A2A);

  /// Focused borders for inputs
  static const Color borderFocused = cyberBlue;
  static const Color borderError = error;

  /// Card border - Light mode
  /// Hex: #D1D5DB
  static const Color cardBorderLight = Color(0xFFD1D5DB);

  /// Card border - Dark mode
  /// Hex: #30363D
  static const Color cardBorderDark = Color(0xFF30363D);

  // ==========================================================================
  // Industrial Status Colors
  // ==========================================================================

  /// Structural integrity indicators
  static const Color structuralOk = Color(0xFF00E676);
  static const Color structuralWarning = Color(0xFFFFAB00);
  static const Color structuralCritical = Color(0xFFFF1744);

  /// Load factor indicators
  static const Color loadFactorLow = Color(0xFF69F0AE);
  static const Color loadFactorMedium = Color(0xFFFFD740);
  static const Color loadFactorHigh = Color(0xFFFF5252);

  // ==========================================================================
  // Gradient Presets
  // ==========================================================================

  /// Primary gradient for headers and accents
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [safetyOrange, orangeLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// Secondary gradient for cards
  static const LinearGradient secondaryGradient = LinearGradient(
    colors: [cyberBlue, blueLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// Dark gradient for depth effects
  static const LinearGradient darkGradient = LinearGradient(
    colors: [charcoal800, charcoal900],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  // ==========================================================================
  // Material Color Swatch
  // ==========================================================================

  /// Primary material color swatch
  static const MaterialColor primarySwatch = MaterialColor(
    0xFFFF8C00,
    <int, Color>{
      50: Color(0xFFFFF3E0),
      100: Color(0xFFFFE0B2),
      200: Color(0xFFFFCC80),
      300: Color(0xFFFFB74D),
      400: Color(0xFFFFA726),
      500: Color(0xFFFF8C00),
      600: Color(0xFFE67300),
      700: Color(0xFFFF6D00),
      800: Color(0xFFE65100),
      900: Color(0xFFBF360C),
    },
  );

  /// Secondary material color swatch
  static const MaterialColor secondarySwatch = MaterialColor(
    0xFF00E5FF,
    <int, Color>{
      50: Color(0xFFE0F7FA),
      100: Color(0xFFB2EBF2),
      200: Color(0xFF80DEEA),
      300: Color(0xFF4DD0E1),
      400: Color(0xFF26C6DA),
      500: Color(0xFF00E5FF),
      600: Color(0xFF00B2CC),
      700: Color(0xFF0097A7),
      800: Color(0xFF00838F),
      900: Color(0xFF006064),
    },
  );
}
