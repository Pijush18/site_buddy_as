/// API constants for SiteBuddy application.
///
/// Centralizes all API configuration including endpoints,
/// timeouts, headers, and retry policies.
abstract class ApiConstants {
  // ==========================================================================
  // Base URLs
  // ==========================================================================

  /// Development base URL
  static const String devBaseUrl = 'https://dev-api.sitebuddy.example.com';

  /// Staging base URL
  static const String stagingBaseUrl = 'https://staging-api.sitebuddy.example.com';

  /// Production base URL
  static const String prodBaseUrl = 'https://api.sitebuddy.example.com';

  /// Sandbox base URL for testing
  static const String sandboxBaseUrl = 'https://sandbox-api.sitebuddy.example.com';

  // ==========================================================================
  // API Versioning
  // ==========================================================================

  /// Current API version
  static const String apiVersion = 'v1';

  /// Full API base URL with version
  static String get baseUrl => '$prodBaseUrl/$apiVersion';

  // ==========================================================================
  // Endpoints
  // ==========================================================================

  /// Auth endpoints
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String logout = '/auth/logout';
  static const String refreshToken = '/auth/refresh';
  static const String forgotPassword = '/auth/forgot-password';
  static const String resetPassword = '/auth/reset-password';
  static const String verifyEmail = '/auth/verify-email';

  /// User endpoints
  static const String userProfile = '/users/profile';
  static const String userSettings = '/users/settings';
  static const String userPreferences = '/users/preferences';
  static const String changePassword = '/users/change-password';

  /// Project endpoints
  static const String projects = '/projects';
  static const String projectById = '/projects/{id}';
  static const String projectMembers = '/projects/{id}/members';
  static const String projectExport = '/projects/{id}/export';

  /// RCC Design endpoints
  static const String rccDesigns = '/rcc-designs';
  static const String rccDesignById = '/rcc-designs/{id}';
  static const String rccBeamDesign = '/rcc-designs/beam';
  static const String rccColumnDesign = '/rcc-designs/column';
  static const String rccSlabDesign = '/rcc-designs/slab';
  static const String rccFoundationDesign = '/rcc-designs/foundation';
  static const String rccShearDesign = '/rcc-designs/shear';
  static const String rccFlexuralDesign = '/rcc-designs/flexural';

  /// Steel Design endpoints
  static const String steelDesigns = '/steel-designs';
  static const String steelDesignById = '/steel-designs/{id}';
  static const String steelConnectionDesign = '/steel-designs/connection';
  static const String steelSectionProperties = '/steel-designs/sections';
  static const String steelMemberDesign = '/steel-designs/member';

  /// Survey endpoints
  static const String surveys = '/surveys';
  static const String surveyById = '/surveys/{id}';
  static const String surveyPoints = '/surveys/{id}/points';
  static const String surveyMeasurements = '/surveys/{id}/measurements';
  static const String surveyExport = '/surveys/{id}/export';

  /// Calculation endpoints
  static const String calculations = '/calculations';
  static const String calculationById = '/calculations/{id}';
  static const String quickCalculate = '/calculations/quick';

  /// Report endpoints
  static const String reports = '/reports';
  static const String reportById = '/reports/{id}';
  static const String generateReport = '/reports/generate';
  static const String downloadReport = '/reports/{id}/download';

  /// Analytics endpoints
  static const String analyticsOverview = '/analytics/overview';
  static const String analyticsProjects = '/analytics/projects';
  static const String analyticsUsage = '/analytics/usage';
  static const String analyticsPerformance = '/analytics/performance';

  /// File upload endpoints
  static const String uploadFile = '/upload';
  static const String uploadImage = '/upload/image';
  static const String uploadDocument = '/upload/document';

  /// Notification endpoints
  static const String notifications = '/notifications';
  static const String markNotificationRead = '/notifications/{id}/read';
  static const String markAllNotificationsRead = '/notifications/read-all';

  // ==========================================================================
  // Timeout Configuration
  // ==========================================================================

  /// Connection timeout in seconds
  static const int connectionTimeout = 30;

  /// Receive timeout in seconds
  static const int receiveTimeout = 30;

  /// Send timeout in seconds
  static const int sendTimeout = 30;

  /// Download timeout in seconds (for large files)
  static const int downloadTimeout = 120;

  // ==========================================================================
  // Retry Policy
  // ==========================================================================

  /// Maximum number of retry attempts
  static const int maxRetries = 3;

  /// Base delay between retries in milliseconds
  static const int retryBaseDelay = 1000;

  /// Maximum delay between retries in milliseconds
  static const int retryMaxDelay = 5000;

  /// Exponential backoff multiplier
  static const double retryBackoffMultiplier = 2.0;

  // ==========================================================================
  // Pagination
  // ==========================================================================

  /// Default page size
  static const int defaultPageSize = 20;

  /// Maximum page size
  static const int maxPageSize = 100;

  /// Page size options
  static const List<int> pageSizeOptions = [10, 20, 50, 100];

  // ==========================================================================
  // Headers
  // ==========================================================================

  /// Default content type
  static const String contentTypeJson = 'application/json';

  /// Multipart form data content type
  static const String contentTypeMultipart = 'multipart/form-data';

  /// XML content type
  static const String contentTypeXml = 'application/xml';

  /// Default accept header
  static const String acceptJson = 'application/json';

  /// Authorization header key
  static const String authorizationHeader = 'Authorization';

  /// Bearer token prefix
  static const String bearerPrefix = 'Bearer';

  /// Content type header key
  static const String contentTypeHeader = 'Content-Type';

  /// Accept header key
  static const String acceptHeader = 'Accept';

  /// Language header key
  static const String languageHeader = 'Accept-Language';

  /// API key header (if used)
  static const String apiKeyHeader = 'X-API-Key';

  /// Device ID header
  static const String deviceIdHeader = 'X-Device-ID';

  /// App version header
  static const String appVersionHeader = 'X-App-Version';

  /// Platform header
  static const String platformHeader = 'X-Platform';

  /// Custom request ID header
  static const String requestIdHeader = 'X-Request-ID';

  // ==========================================================================
  // Cache Configuration
  // ==========================================================================

  /// Cache duration for API responses in minutes
  static const int cacheDurationMinutes = 5;

  /// Maximum cache size in MB
  static const int maxCacheSizeMB = 50;

  /// Force refresh threshold in hours
  static const int forceRefreshThresholdHours = 24;

  // ==========================================================================
  // File Upload Limits
  // ==========================================================================

  /// Maximum file upload size in MB
  static const int maxFileSizeMB = 50;

  /// Maximum image upload size in MB
  static const int maxImageSizeMB = 10;

  /// Allowed image extensions
  static const List<String> allowedImageExtensions = ['jpg', 'jpeg', 'png', 'gif', 'webp'];

  /// Allowed document extensions
  static const List<String> allowedDocumentExtensions = ['pdf', 'doc', 'docx', 'xls', 'xlsx'];

  /// Allowed video extensions
  static const List<String> allowedVideoExtensions = ['mp4', 'mov', 'avi'];

  // ==========================================================================
  // Environment Detection
  // ==========================================================================

  /// Check if running in development mode
  static bool get isDevelopment => _environment == 'development';

  /// Check if running in staging mode
  static bool get isStaging => _environment == 'staging';

  /// Check if running in production mode
  static bool get isProduction => _environment == 'production';

  /// Check if running in sandbox mode
  static bool get isSandbox => _environment == 'sandbox';

  /// Current environment (should be set via environment variable or build config)
  static const String _environment = String.fromEnvironment(
    'ENVIRONMENT',
    defaultValue: 'development',
  );

  /// Get base URL based on environment
  static String getEnvironmentBaseUrl() {
    switch (_environment) {
      case 'production':
        return prodBaseUrl;
      case 'staging':
        return stagingBaseUrl;
      case 'sandbox':
        return sandboxBaseUrl;
      default:
        return devBaseUrl;
    }
  }

  // ==========================================================================
  // WebSocket Configuration
  // ==========================================================================

  /// WebSocket URL for real-time updates
  static String get webSocketUrl {
    final base = getEnvironmentBaseUrl();
    return base.replaceFirst('https://', 'wss://').replaceFirst('http://', 'ws://');
  }

  /// WebSocket reconnect interval in seconds
  static const int webSocketReconnectInterval = 5;

  /// WebSocket ping interval in seconds
  static const int webSocketPingInterval = 30;

  /// WebSocket maximum reconnection attempts
  static const int webSocketMaxReconnectAttempts = 5;
}
