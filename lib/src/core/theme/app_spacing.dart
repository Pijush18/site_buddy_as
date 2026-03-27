import 'package:flutter/material.dart';

/// Geometric spacing system for SiteBuddy application.
/// 
/// Uses a consistent 4px base unit with geometric progression
/// for industrial-grade visual hierarchy and alignment.
abstract class AppSpacing {
  // ==========================================================================
  // Base Unit (4px geometric progression)
  // ==========================================================================

  /// Extra small spacing - 4px
  /// Use for tight inline spacing, icon gaps
  static const double xs = 4.0;

  /// Small spacing - 8px
  /// Use for compact element spacing, small gaps
  static const double s = 8.0;

  /// Medium spacing - 16px
  /// Use for standard padding, card content gaps
  static const double m = 16.0;

  /// Large spacing - 24px
  /// Use for section gaps, card margins
  static const double l = 32.0;

  /// Extra large spacing - 32px
  /// Use for major section separations, page margins
  static const double xl = 48.0;

  // ==========================================================================
  // Extended Scale
  // ==========================================================================

  /// Extra extra small - 2px
  /// Use for hairline gaps, minimal separators
  static const double xxs = 2.0;

  /// Extra extra large - 64px
  /// Use for hero sections, major page breaks
  static const double xxl = 64.0;

  /// Massive spacing - 96px
  /// Use for splash screens, onboarding layouts
  static const double huge = 96.0;

  // ==========================================================================
  // Screen Margins
  // ==========================================================================

  /// Mobile screen horizontal padding
  static const double screenPaddingMobile = 16.0;

  /// Tablet screen horizontal padding
  static const double screenPaddingTablet = 24.0;

  /// Desktop screen horizontal padding
  static const double screenPaddingDesktop = 32.0;

  /// Screen vertical padding
  static const double screenPaddingVertical = 16.0;

  // ==========================================================================
  // Card Spacing
  // ==========================================================================

  /// Card internal padding
  static const double cardPadding = 16.0;

  /// Card margin between cards
  static const double cardMargin = 12.0;

  /// Card border radius
  static const double cardRadius = 8.0;

  /// Card elevation shadow blur radius
  static const double cardElevation = 4.0;

  // ==========================================================================
  // Button Spacing
  // ==========================================================================

  /// Button horizontal padding
  static const double buttonPaddingHorizontal = 24.0;

  /// Button vertical padding
  static const double buttonPaddingVertical = 12.0;

  /// Button minimum width
  static const double buttonMinWidth = 120.0;

  /// Button height (large)
  static const double buttonHeightLg = 48.0;

  /// Button height (medium)
  static const double buttonHeightMd = 40.0;

  /// Button height (small)
  static const double buttonHeightSm = 32.0;

  /// Space between buttons in button groups
  static const double buttonGroupSpacing = 8.0;

  // ==========================================================================
  // Input Field Spacing
  // ==========================================================================

  /// Text field height
  static const double inputHeight = 56.0;

  /// Text field border radius
  static const double inputRadius = 8.0;

  /// Internal input padding
  static const double inputPadding = 16.0;

  /// Space between form fields
  static const double formFieldSpacing = 16.0;

  /// Space between form sections
  static const double formSectionSpacing = 24.0;

  // ==========================================================================
  // List & Grid Spacing
  // ==========================================================================

  /// List item vertical padding
  static const double listItemPadding = 12.0;

  /// List item horizontal padding
  static const double listItemPaddingHorizontal = 16.0;

  /// Grid cross-axis spacing (gap between columns)
  static const double gridCrossAxisSpacing = 16.0;

  /// Grid main-axis spacing (gap between rows)
  static const double gridMainAxisSpacing = 16.0;

  /// Space between list items
  static const double listItemSpacing = 8.0;

  // ==========================================================================
  // Navigation Spacing
  // ==========================================================================

  /// Bottom navigation bar height
  static const double bottomNavHeight = 80.0;

  /// App bar height (standard)
  static const double appBarHeight = 56.0;

  /// App bar height (extended)
  static const double appBarHeightExtended = 64.0;

  /// Tab bar height
  static const double tabBarHeight = 48.0;

  /// Drawer width
  static const double drawerWidth = 280.0;

  /// Navigation rail width
  static const double navRailWidth = 72.0;

  /// Navigation rail expanded width
  static const double navRailExpandedWidth = 256.0;

  // ==========================================================================
  // Icon Sizes
  // ==========================================================================

  /// Extra small icon - 16px
  static const double iconXs = 16.0;

  /// Small icon - 20px
  static const double iconSm = 20.0;

  /// Medium icon - 24px (default)
  static const double iconMd = 24.0;

  /// Large icon - 32px
  static const double iconLg = 32.0;

  /// Extra large icon - 48px
  static const double iconXl = 48.0;

  /// Hero icon - 64px
  static const double iconXxl = 64.0;

  // ==========================================================================
  // Divider & Border
  // ==========================================================================

  /// Thin border width
  static const double borderWidthThin = 1.0;

  /// Medium border width
  static const double borderWidthMedium = 2.0;

  /// Thick border width
  static const double borderWidthThick = 3.0;

  /// Divider thickness
  static const double dividerThickness = 1.0;

  /// Divider indent (start/end spacing)
  static const double dividerIndent = 16.0;

  // ==========================================================================
  // Border Radius
  // ==========================================================================

  /// Small radius - 4px
  static const double radiusSm = 4.0;

  /// Medium radius - 8px
  static const double radiusMd = 8.0;

  /// Large radius - 12px
  static const double radiusLg = 12.0;

  /// Extra large radius - 16px
  static const double radiusXl = 16.0;

  /// Circular radius (pills)
  static const double radiusCircular = 999.0;

  // ==========================================================================
  // EdgeInsets Helpers
  // ==========================================================================

  /// All sides padding - xs
  static const EdgeInsets paddingXs = EdgeInsets.all(xs);

  /// All sides padding - s
  static const EdgeInsets paddingS = EdgeInsets.all(s);

  /// All sides padding - m
  static const EdgeInsets paddingM = EdgeInsets.all(m);

  /// All sides padding - l
  static const EdgeInsets paddingL = EdgeInsets.all(l);

  /// All sides padding - xl
  static const EdgeInsets paddingXl = EdgeInsets.all(xl);

  /// Horizontal padding - s
  static const EdgeInsets paddingHorizontalS = EdgeInsets.symmetric(horizontal: s);

  /// Horizontal padding - m
  static const EdgeInsets paddingHorizontalM = EdgeInsets.symmetric(horizontal: m);

  /// Horizontal padding - l
  static const EdgeInsets paddingHorizontalL = EdgeInsets.symmetric(horizontal: l);

  /// Vertical padding - s
  static const EdgeInsets paddingVerticalS = EdgeInsets.symmetric(vertical: s);

  /// Vertical padding - m
  static const EdgeInsets paddingVerticalM = EdgeInsets.symmetric(vertical: m);

  /// Vertical padding - l
  static const EdgeInsets paddingVerticalL = EdgeInsets.symmetric(vertical: l);

  // ==========================================================================
  // SizedBox Helpers
  // ==========================================================================

  /// Extra small vertical gap
  static const SizedBox gapXs = SizedBox(height: xs, width: xs);

  /// Small vertical gap
  static const SizedBox gapS = SizedBox(height: s, width: s);

  /// Medium vertical gap
  static const SizedBox gapM = SizedBox(height: m, width: m);

  /// Large vertical gap
  static const SizedBox gapL = SizedBox(height: l, width: l);

  /// Extra large vertical gap
  static const SizedBox gapXl = SizedBox(height: xl, width: xl);

  /// Horizontal spacer
  static const SizedBox horizontalSpaceXs = SizedBox(width: xs);
  static const SizedBox horizontalSpaceS = SizedBox(width: s);
  static const SizedBox horizontalSpaceM = SizedBox(width: m);
  static const SizedBox horizontalSpaceL = SizedBox(width: l);
  static const SizedBox horizontalSpaceXl = SizedBox(width: xl);

  /// Vertical spacer
  static const SizedBox verticalSpaceXs = SizedBox(height: xs);
  static const SizedBox verticalSpaceS = SizedBox(height: s);
  static const SizedBox verticalSpaceM = SizedBox(height: m);
  static const SizedBox verticalSpaceL = SizedBox(height: l);
  static const SizedBox verticalSpaceXl = SizedBox(height: xl);
}
