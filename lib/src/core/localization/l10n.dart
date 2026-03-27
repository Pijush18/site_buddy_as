import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Application localization configuration.
///
/// This file configures Flutter's ARB-based localization system.
/// Generated files will be created in the .dart_tool directory after running:
/// flutter gen-l10n
///
/// Usage in code:
/// ```dart
/// import 'package:site_buddy_as/core/localization/l10n.dart';
/// // or
/// import 'l10n.dart';
///
/// // Access translations
/// final localizedString = L10n.of(context)!;
/// Text(localizedString.appTitle)
/// ```
abstract class L10n {
  /// Get the localized string for the given key from the context.
  static L10n? of(BuildContext context) {
    return Localizations.of<L10n>(context, L10n);
  }

  /// Load the localization delegate with supported locales.
  static const LocalizationsDelegate<L10n> delegate = _L10nDelegate();

  /// List of supported locales.
  static const List<Locale> supportedLocales = [
    Locale('en'), // English
    Locale('hi'), // Hindi
  ];

  // ==========================================================================
  // App Strings - Access generated strings via generated class
  // ==========================================================================

  /// Application title
  String get appTitle;

  /// Navigation labels
  String get home;
  String get rccDesign;
  String get steelDesign;
  String get siteSurvey;
  String get management;
  String get analytics;

  /// Dashboard
  String get dashboard;
  String get smartAssistant;
  String get recentProjects;
  String get quickActions;
  String get calculations;

  /// Common actions
  String get calculate;
  String get save;
  String get cancel;
  String get delete;
  String get edit;
  String get share;
  String get export;
  String get import;
  String get submit;
  String get next;
  String get previous;
  String get done;
  String get continueText;
  String get skip;
  String get finish;
  String get back;
  String get close;
  String get clear;
  String get reset;
  String get retry;

  /// Settings & Profile
  String get settings;
  String get profile;
  String get search;
  String get searchHint;
  String get language;
  String get theme;
  String get darkMode;
  String get lightMode;
  String get systemDefault;
  String get notifications;
  String get about;
  String get version;
  String get privacyPolicy;
  String get termsOfService;
  String get logout;
  String get login;
  String get register;

  /// Auth fields
  String get email;
  String get password;
  String get confirmPassword;
  String get forgotPassword;
  String get rememberMe;
  String get dontHaveAccount;
  String get alreadyHaveAccount;

  /// Common fields
  String get projectName;
  String get description;
  String get date;
  String get status;
  String get createdAt;
  String get updatedAt;
  String get actions;

  /// Units
  String get units;
  String get length;
  String get width;
  String get height;
  String get depth;
  String get thickness;
  String get area;
  String get volume;
  String get weight;
  String get load;
  String get moment;
  String get stress;
  String get strain;
  String get deflection;
  String get angle;
  String get diameter;
  String get radius;
  String get perimeter;

  /// Unit names
  String get meter;
  String get centimeter;
  String get millimeter;
  String get kilometer;
  String get foot;
  String get inch;
  String get kilogram;
  String get newton;
  String get kilonewton;
  String get pascal;
  String get megapascal;

  /// RCC Design
  String get structuralAnalysis;
  String get beamDesign;
  String get columnDesign;
  String get slabDesign;
  String get foundationDesign;
  String get shearDesign;
  String get flexuralDesign;
  String get designResults;
  String get reinforcementDetails;
  String get drawingTitle;
  String get scale;

  /// Projects
  String get projects;
  String get newProject;
  String get projectDetails;
  String get projectSettings;
  String get members;
  String get reports;
  String get generateReport;
  String get print;
  String get pdf;
  String get excel;
  String get csv;

  /// Common messages
  String get loading;
  String get error;
  String get noResults;
  String get confirmDelete;
  String get yes;
  String get no;
  String get ok;
  String get noDataAvailable;
  String get requiredField;
  String get invalidInput;
  String get connectionError;
  String get unknownError;

  /// File operations
  String get selectFile;
  String get takePhoto;
  String get chooseFromGallery;
}

/// Internal delegate implementation.
class _L10nDelegate extends LocalizationsDelegate<L10n> {
  const _L10nDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'hi'].contains(locale.languageCode);
  }

  @override
  Future<L10n> load(Locale locale) {
    return SynchronousFuture<L10n>(_L10nLookup.find(locale));
  }

  @override
  bool shouldReload(_L10nDelegate old) => false;
}

/// Simple localization lookup implementation.
/// This is a placeholder - actual implementation will be generated by flutter gen-l10n.
abstract class _L10nLookup {
  static L10n find(Locale locale) {
    switch (locale.languageCode) {
      case 'hi':
        return _L10nHi();
      case 'en':
      default:
        return _L10nEn();
    }
  }
}

/// English localization implementation.
class _L10nEn implements L10n {
  @override String get appTitle => 'SiteBuddy';
  @override String get home => 'Home';
  @override String get rccDesign => 'RCC Design';
  @override String get steelDesign => 'Steel Design';
  @override String get siteSurvey => 'Survey';
  @override String get management => 'Management';
  @override String get analytics => 'Analytics';
  @override String get dashboard => 'Dashboard';
  @override String get smartAssistant => 'Smart Assistant';
  @override String get recentProjects => 'Recent Projects';
  @override String get quickActions => 'Quick Actions';
  @override String get calculations => 'Calculations';
  @override String get calculate => 'Calculate';
  @override String get save => 'Save';
  @override String get cancel => 'Cancel';
  @override String get delete => 'Delete';
  @override String get edit => 'Edit';
  @override String get share => 'Share';
  @override String get export => 'Export';
  @override String get import => 'Import';
  @override String get settings => 'Settings';
  @override String get profile => 'Profile';
  @override String get search => 'Search';
  @override String get searchHint => 'Search projects, calculations...';
  @override String get loading => 'Loading...';
  @override String get error => 'Error';
  @override String get retry => 'Retry';
  @override String get noResults => 'No results found';
  @override String get confirmDelete => 'Are you sure you want to delete this item?';
  @override String get yes => 'Yes';
  @override String get no => 'No';
  @override String get ok => 'OK';
  @override String get submit => 'Submit';
  @override String get next => 'Next';
  @override String get previous => 'Previous';
  @override String get done => 'Done';
  @override String get continueText => 'Continue';
  @override String get skip => 'Skip';
  @override String get finish => 'Finish';
  @override String get back => 'Back';
  @override String get close => 'Close';
  @override String get clear => 'Clear';
  @override String get reset => 'Reset';
  @override String get selectFile => 'Select File';
  @override String get takePhoto => 'Take Photo';
  @override String get chooseFromGallery => 'Choose from Gallery';
  @override String get projectName => 'Project Name';
  @override String get description => 'Description';
  @override String get date => 'Date';
  @override String get status => 'Status';
  @override String get createdAt => 'Created at';
  @override String get updatedAt => 'Updated at';
  @override String get actions => 'Actions';
  @override String get noDataAvailable => 'No data available';
  @override String get requiredField => 'This field is required';
  @override String get invalidInput => 'Invalid input';
  @override String get connectionError => 'Connection error. Please check your internet.';
  @override String get unknownError => 'An unknown error occurred';
  @override String get language => 'Language';
  @override String get theme => 'Theme';
  @override String get darkMode => 'Dark Mode';
  @override String get lightMode => 'Light Mode';
  @override String get systemDefault => 'System Default';
  @override String get notifications => 'Notifications';
  @override String get about => 'About';
  @override String get version => 'Version';
  @override String get privacyPolicy => 'Privacy Policy';
  @override String get termsOfService => 'Terms of Service';
  @override String get logout => 'Logout';
  @override String get login => 'Login';
  @override String get register => 'Register';
  @override String get email => 'Email';
  @override String get password => 'Password';
  @override String get confirmPassword => 'Confirm Password';
  @override String get forgotPassword => 'Forgot Password?';
  @override String get rememberMe => 'Remember Me';
  @override String get dontHaveAccount => "Don't have an account?";
  @override String get alreadyHaveAccount => 'Already have an account?';
  @override String get structuralAnalysis => 'Structural Analysis';
  @override String get beamDesign => 'Beam Design';
  @override String get columnDesign => 'Column Design';
  @override String get slabDesign => 'Slab Design';
  @override String get foundationDesign => 'Foundation Design';
  @override String get shearDesign => 'Shear Design';
  @override String get flexuralDesign => 'Flexural Design';
  @override String get designResults => 'Design Results';
  @override String get reinforcementDetails => 'Reinforcement Details';
  @override String get drawingTitle => 'Drawing Title';
  @override String get scale => 'Scale';
  @override String get units => 'Units';
  @override String get length => 'Length';
  @override String get width => 'Width';
  @override String get height => 'Height';
  @override String get depth => 'Depth';
  @override String get thickness => 'Thickness';
  @override String get area => 'Area';
  @override String get volume => 'Volume';
  @override String get weight => 'Weight';
  @override String get load => 'Load';
  @override String get moment => 'Moment';
  @override String get stress => 'Stress';
  @override String get strain => 'Strain';
  @override String get deflection => 'Deflection';
  @override String get angle => 'Angle';
  @override String get diameter => 'Diameter';
  @override String get radius => 'Radius';
  @override String get perimeter => 'Perimeter';
  @override String get meter => 'Meter';
  @override String get centimeter => 'Centimeter';
  @override String get millimeter => 'Millimeter';
  @override String get kilometer => 'Kilometer';
  @override String get foot => 'Foot';
  @override String get inch => 'Inch';
  @override String get kilogram => 'Kilogram';
  @override String get newton => 'Newton';
  @override String get kilonewton => 'Kilonewton';
  @override String get pascal => 'Pascal';
  @override String get megapascal => 'Megapascal';
  @override String get projects => 'Projects';
  @override String get newProject => 'New Project';
  @override String get projectDetails => 'Project Details';
  @override String get projectSettings => 'Project Settings';
  @override String get members => 'Members';
  @override String get reports => 'Reports';
  @override String get generateReport => 'Generate Report';
  @override String get print => 'Print';
  @override String get pdf => 'PDF';
  @override String get excel => 'Excel';
  @override String get csv => 'CSV';
}

/// Hindi localization implementation.
class _L10nHi implements L10n {
  @override String get appTitle => 'साइटबडी';
  @override String get home => 'होम';
  @override String get rccDesign => 'आरसीसी डिज़ाइन';
  @override String get steelDesign => 'स्टील डिज़ाइन';
  @override String get siteSurvey => 'सर्वेक्षण';
  @override String get management => 'प्रबंधन';
  @override String get analytics => 'विश्लेषण';
  @override String get dashboard => 'डैशबोर्ड';
  @override String get smartAssistant => 'स्मार्ट सहायक';
  @override String get recentProjects => 'हाल की परियोजनाएं';
  @override String get quickActions => 'त्वरित कार्य';
  @override String get calculations => 'गणनाएं';
  @override String get calculate => 'गणना करें';
  @override String get save => 'सहेजें';
  @override String get cancel => 'रद्द करें';
  @override String get delete => 'हटाएं';
  @override String get edit => 'संपादित करें';
  @override String get share => 'साझा करें';
  @override String get export => 'निर्यात करें';
  @override String get import => 'आयात करें';
  @override String get settings => 'सेटिंग्स';
  @override String get profile => 'प्रोफ़ाइल';
  @override String get search => 'खोजें';
  @override String get searchHint => 'परियोजनाएं, गणनाएं खोजें...';
  @override String get loading => 'लोड हो रहा है...';
  @override String get error => 'त्रुटि';
  @override String get retry => 'पुनः प्रयास करें';
  @override String get noResults => 'कोई परिणाम नहीं मिला';
  @override String get confirmDelete => 'क्या आप वाकई इस आइटम को हटाना चाहते हैं?';
  @override String get yes => 'हां';
  @override String get no => 'नहीं';
  @override String get ok => 'ठीक है';
  @override String get submit => 'जमा करें';
  @override String get next => 'अगला';
  @override String get previous => 'पिछला';
  @override String get done => 'पूर्ण';
  @override String get continueText => 'जारी रखें';
  @override String get skip => 'छोड़ें';
  @override String get finish => 'समाप्त';
  @override String get back => 'वापस';
  @override String get close => 'बंद करें';
  @override String get clear => 'साफ़ करें';
  @override String get reset => 'रीसेट करें';
  @override String get selectFile => 'फ़ाइल चुनें';
  @override String get takePhoto => 'फ़ोटो लें';
  @override String get chooseFromGallery => 'गैलरी से चुनें';
  @override String get projectName => 'परियोजना का नाम';
  @override String get description => 'विवरण';
  @override String get date => 'तारीख';
  @override String get status => 'स्थिति';
  @override String get createdAt => 'निर्माण तिथि';
  @override String get updatedAt => 'अपडेट तिथि';
  @override String get actions => 'कार्रवाई';
  @override String get noDataAvailable => 'कोई डेटा उपलब्ध नहीं';
  @override String get requiredField => 'यह फ़ील्ड आवश्यक है';
  @override String get invalidInput => 'अमान्य इनपुट';
  @override String get connectionError => 'कनेक्शन त्रुटि। कृपया अपना इंटरनेट जांचें।';
  @override String get unknownError => 'एक अज्ञात त्रुटि हुई';
  @override String get language => 'भाषा';
  @override String get theme => 'थीम';
  @override String get darkMode => 'डार्क मोड';
  @override String get lightMode => 'लाइट मोड';
  @override String get systemDefault => 'सिस्टम डिफ़ॉल्ट';
  @override String get notifications => 'सूचनाएं';
  @override String get about => 'के बारे में';
  @override String get version => 'संस्करण';
  @override String get privacyPolicy => 'गोपनीयता नीति';
  @override String get termsOfService => 'सेवा की शर्तें';
  @override String get logout => 'लॉगआउट';
  @override String get login => 'लॉगिन';
  @override String get register => 'पंजीकरण';
  @override String get email => 'ईमेल';
  @override String get password => 'पासवर्ड';
  @override String get confirmPassword => 'पासवर्ड की पुष्टि करें';
  @override String get forgotPassword => 'पासवर्ड भूल गए?';
  @override String get rememberMe => 'मुझे याद रखें';
  @override String get dontHaveAccount => 'खाता नहीं है?';
  @override String get alreadyHaveAccount => 'पहले से खाता है?';
  @override String get structuralAnalysis => 'संरचनात्मक विश्लेषण';
  @override String get beamDesign => 'बीम डिज़ाइन';
  @override String get columnDesign => 'कॉलम डिज़ाइन';
  @override String get slabDesign => 'स्लैब डिज़ाइन';
  @override String get foundationDesign => 'फाउंडेशन डिज़ाइन';
  @override String get shearDesign => 'शियर डिज़ाइन';
  @override String get flexuralDesign => 'फ्लेक्सुरल डिज़ाइन';
  @override String get designResults => 'डिज़ाइन परिणाम';
  @override String get reinforcementDetails => 'रीइन्फोर्समेंट विवरण';
  @override String get drawingTitle => 'ड्राइंग शीर्षक';
  @override String get scale => 'पैमाना';
  @override String get units => 'इकाइयां';
  @override String get length => 'लंबाई';
  @override String get width => 'चौड़ाई';
  @override String get height => 'ऊंचाई';
  @override String get depth => 'गहराई';
  @override String get thickness => 'मोटाई';
  @override String get area => 'क्षेत्रफल';
  @override String get volume => 'आयतन';
  @override String get weight => 'वजन';
  @override String get load => 'लोड';
  @override String get moment => 'मोमेंट';
  @override String get stress => 'तनाव';
  @override String get strain => 'स्ट्रेन';
  @override String get deflection => 'डिफ्लेक्शन';
  @override String get angle => 'कोण';
  @override String get diameter => 'व्यास';
  @override String get radius => 'त्रिज्या';
  @override String get perimeter => 'परिमाप';
  @override String get meter => 'मीटर';
  @override String get centimeter => 'सेंटीमीटर';
  @override String get millimeter => 'मिलीमीटर';
  @override String get kilometer => 'किलोमीटर';
  @override String get foot => 'फुट';
  @override String get inch => 'इंच';
  @override String get kilogram => 'किलोग्राम';
  @override String get newton => 'न्यूटन';
  @override String get kilonewton => 'किलोन्यूटन';
  @override String get pascal => 'पास्कल';
  @override String get megapascal => 'मेगापास्कल';
  @override String get projects => 'परियोजनाएं';
  @override String get newProject => 'नई परियोजना';
  @override String get projectDetails => 'परियोजना विवरण';
  @override String get projectSettings => 'परियोजना सेटिंग्स';
  @override String get members => 'सदस्य';
  @override String get reports => 'रिपोर्ट';
  @override String get generateReport => 'रिपोर्ट बनाएं';
  @override String get print => 'प्रिंट';
  @override String get pdf => 'पीडीएफ';
  @override String get excel => 'एक्सेल';
  @override String get csv => 'सीएसवी';
}
