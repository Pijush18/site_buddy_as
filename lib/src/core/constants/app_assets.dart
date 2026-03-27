/// Asset paths for SiteBuddy application.
///
/// Centralizes all asset references for easy maintenance
/// and better code organization.
abstract class AppAssets {
  // ==========================================================================
  // Asset Paths
  // ==========================================================================

  /// Base assets directory
  static const String _basePath = 'assets';

  /// Images directory
  static const String _imagesPath = '$_basePath/images';

  /// Icons directory
  static const String _iconsPath = '$_basePath/icons';

  /// Animations directory
  static const String _animationsPath = '$_basePath/animations';

  /// Fonts directory
  static const String _fontsPath = '$_basePath/fonts';

  // ==========================================================================
  // Image Assets
  // ==========================================================================

  /// Logo images
  static const String logoPrimary = '$_imagesPath/logo/logo_primary.png';
  static const String logoSecondary = '$_imagesPath/logo/logo_secondary.png';
  static const String logoDark = '$_imagesPath/logo/logo_dark.png';
  static const String logoLight = '$_imagesPath/logo/logo_light.png';
  static const String logoIcon = '$_imagesPath/logo/logo_icon.png';

  /// Onboarding images
  static const String onboarding1 = '$_imagesPath/onboarding/onboarding_1.png';
  static const String onboarding2 = '$_imagesPath/onboarding/onboarding_2.png';
  static const String onboarding3 = '$_imagesPath/onboarding/onboarding_3.png';

  /// Placeholder images
  static const String placeholderProject = '$_imagesPath/placeholders/project_placeholder.png';
  static const String placeholderUser = '$_imagesPath/placeholders/user_placeholder.png';
  static const String placeholderImage = '$_imagesPath/placeholders/image_placeholder.png';
  static const String emptyState = '$_imagesPath/placeholders/empty_state.png';
  static const String noData = '$_imagesPath/placeholders/no_data.png';

  /// Background images
  static const String backgroundPattern = '$_imagesPath/backgrounds/pattern.png';
  static const String backgroundGradient = '$_imagesPath/backgrounds/gradient.png';

  /// Illustration images
  static const String illustrationRCC = '$_imagesPath/illustrations/rcc.png';
  static const String illustrationSteel = '$_imagesPath/illustrations/steel.png';
  static const String illustrationSurvey = '$_imagesPath/illustrations/survey.png';
  static const String illustrationAnalytics = '$_imagesPath/illustrations/analytics.png';

  /// Logo splash screen
  static const String splashLogo = '$_imagesPath/splash/logo.png';

  // ==========================================================================
  // Icon Assets (SVG preferred for scalability)
  // ==========================================================================

  /// Navigation icons
  static const String iconHome = '$_iconsPath/navigation/home.svg';
  static const String iconRCC = '$_iconsPath/navigation/rcc.svg';
  static const String iconSteel = '$_iconsPath/navigation/steel.svg';
  static const String iconSurvey = '$_iconsPath/navigation/survey.svg';
  static const String iconManagement = '$_iconsPath/navigation/management.svg';
  static const String iconAnalytics = '$_iconsPath/navigation/analytics.svg';

  /// Action icons
  static const String iconCalculate = '$_iconsPath/actions/calculate.svg';
  static const String iconSave = '$_iconsPath/actions/save.svg';
  static const String iconShare = '$_iconsPath/actions/share.svg';
  static const String iconExport = '$_iconsPath/actions/export.svg';
  static const String iconImport = '$_iconsPath/actions/import.svg';
  static const String iconPrint = '$_iconsPath/actions/print.svg';
  static const String iconDelete = '$_iconsPath/actions/delete.svg';
  static const String iconEdit = '$_iconsPath/actions/edit.svg';
  static const String iconAdd = '$_iconsPath/actions/add.svg';
  static const String iconSearch = '$_iconsPath/actions/search.svg';
  static const String iconFilter = '$_iconsPath/actions/filter.svg';
  static const String iconSort = '$_iconsPath/actions/sort.svg';
  static const String iconRefresh = '$_iconsPath/actions/refresh.svg';
  static const String iconSettings = '$_iconsPath/actions/settings.svg';
  static const String iconClose = '$_iconsPath/actions/close.svg';
  static const String iconBack = '$_iconsPath/actions/back.svg';

  /// Document icons
  static const String iconPDF = '$_iconsPath/documents/pdf.svg';
  static const String iconExcel = '$_iconsPath/documents/excel.svg';
  static const String iconCSV = '$_iconsPath/documents/csv.svg';
  static const String iconImage = '$_iconsPath/documents/image.svg';
  static const String iconFile = '$_iconsPath/documents/file.svg';
  static const String iconFolder = '$_iconsPath/documents/folder.svg';

  /// UI icons
  static const String iconUser = '$_iconsPath/ui/user.svg';
  static const String iconUsers = '$_iconsPath/ui/users.svg';
  static const String iconNotification = '$_iconsPath/ui/notification.svg';
  static const String iconInfo = '$_iconsPath/ui/info.svg';
  static const String iconWarning = '$_iconsPath/ui/warning.svg';
  static const String iconError = '$_iconsPath/ui/error.svg';
  static const String iconSuccess = '$_iconsPath/ui/success.svg';
  static const String iconHelp = '$_iconsPath/ui/help.svg';
  static const String iconMenu = '$_iconsPath/ui/menu.svg';

  /// Engineering icons
  static const String iconBeam = '$_iconsPath/engineering/beam.svg';
  static const String iconColumn = '$_iconsPath/engineering/column.svg';
  static const String iconSlab = '$_iconsPath/engineering/slab.svg';
  static const String iconFoundation = '$_iconsPath/engineering/foundation.svg';
  static const String iconSteelSection = '$_iconsPath/engineering/steel_section.svg';
  static const String iconMeasurement = '$_iconsPath/engineering/measurement.svg';
  static const String iconBlueprint = '$_iconsPath/engineering/blueprint.svg';
  static const String iconCalculator = '$_iconsPath/engineering/calculator.svg';

  // ==========================================================================
  // Animation Assets (Lottie)
  // ==========================================================================

  /// Loading animations
  static const String animLoading = '$_animationsPath/loading.json';
  static const String animCalculating = '$_animationsPath/calculating.json';

  /// Success animations
  static const String animSuccess = '$_animationsPath/success.json';
  static const String animError = '$_animationsPath/error.json';

  /// Onboarding animations
  static const String animOnboarding1 = '$_animationsPath/onboarding_1.json';
  static const String animOnboarding2 = '$_animationsPath/onboarding_2.json';
  static const String animOnboarding3 = '$_animationsPath/onboarding_3.json';

  /// Empty state animations
  static const String animEmpty = '$_animationsPath/empty.json';
  static const String animNoResults = '$_animationsPath/no_results.json';

  // ==========================================================================
  // Font Assets
  // ==========================================================================

  /// Font families
  static const String fontFamilyRoboto = 'Roboto';
  static const String fontFamilyOpenSans = 'OpenSans';
  static const String fontFamilyMontserrat = 'Montserrat';
  static const String fontFamilyJetBrainsMono = 'JetBrainsMono';

  /// Font weights
  static const String fontWeightLight = 'Light';
  static const String fontWeightRegular = 'Regular';
  static const String fontWeightMedium = 'Medium';
  static const String fontWeightSemiBold = 'SemiBold';
  static const String fontWeightBold = 'Bold';

  // ==========================================================================
  // Asset Bundle Configuration
  // ==========================================================================

  /// List of all asset paths for registration in pubspec.yaml
  static const List<String> allAssets = [
    // Add all SVG icon paths here
    '$_iconsPath/navigation/*.svg',
    '$_iconsPath/actions/*.svg',
    '$_iconsPath/documents/*.svg',
    '$_iconsPath/ui/*.svg',
    '$_iconsPath/engineering/*.svg',
    // Add all image paths here
    '$_imagesPath/logo/*.png',
    '$_imagesPath/onboarding/*.png',
    '$_imagesPath/placeholders/*.png',
    '$_imagesPath/backgrounds/*.png',
    '$_imagesPath/illustrations/*.png',
    '$_imagesPath/splash/*.png',
    // Add all Lottie animation paths here
    '$_animationsPath/*.json',
  ];
}
