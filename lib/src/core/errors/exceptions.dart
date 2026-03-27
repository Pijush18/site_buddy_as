/// Custom exceptions for SiteBuddy application.
///
/// Provides domain-specific exceptions for better error handling
/// and debugging across the application.
library;

/// Base exception class for all application exceptions
class AppException implements Exception {
  /// Exception message
  final String message;

  /// Optional error code for programmatic handling
  final String? errorCode;

  /// Optional original exception that caused this
  final Object? originalError;

  /// Stack trace for debugging
  final StackTrace? stackTrace;

  /// Timestamp when exception occurred
  final DateTime timestamp;

  AppException({
    required this.message,
    this.errorCode,
    this.originalError,
    this.stackTrace,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();

  @override
  String toString() => 'AppException: $message (code: $errorCode)';

  /// Convert exception to map for logging
  Map<String, dynamic> toJson() => {
    'type': runtimeType.toString(),
    'message': message,
    'errorCode': errorCode,
    'timestamp': timestamp.toIso8601String(),
  };
}

// ==========================================================================
// Network Exceptions
// ==========================================================================

/// Exception thrown when there's a network connectivity issue
class NetworkException extends AppException {
  final String? connectionStatus;
  final bool isTimeout;

  NetworkException({
    required super.message,
    super.errorCode = 'NETWORK_ERROR',
    super.originalError,
    super.stackTrace,
    this.connectionStatus,
    this.isTimeout = false,
  });
}

/// Exception thrown when API request fails
class ApiException extends AppException {
  final int? statusCode;
  final String? responseBody;
  final String? endpoint;
  final String? httpMethod;

  ApiException({
    required super.message,
    super.errorCode = 'API_ERROR',
    super.originalError,
    super.stackTrace,
    this.statusCode,
    this.responseBody,
    this.endpoint,
    this.httpMethod,
  });

  bool get isUnauthorized => statusCode == 401;
  bool get isForbidden => statusCode == 403;
  bool get isNotFound => statusCode == 404;
  bool get isServerError => statusCode != null && statusCode! >= 500;
}

/// Exception thrown when request times out
class TimeoutException extends AppException {
  final Duration? timeoutDuration;

  TimeoutException({
    required super.message,
    super.errorCode = 'TIMEOUT',
    super.originalError,
    super.stackTrace,
    this.timeoutDuration,
  });
}

/// Exception thrown when there's no internet connection
class NoInternetException extends AppException {
  NoInternetException({
    super.message = 'No internet connection. Please check your network settings.',
    super.errorCode = 'NO_INTERNET',
    super.originalError,
    super.stackTrace,
  });
}

// ==========================================================================
// Validation Exceptions
// ==========================================================================

/// Exception thrown when input validation fails
class ValidationException extends AppException {
  final Map<String, String> fieldErrors;

  ValidationException({
    required super.message,
    super.errorCode = 'VALIDATION_ERROR',
    super.originalError,
    super.stackTrace,
    this.fieldErrors = const {},
  });

  String? getError(String fieldName) => fieldErrors[fieldName];
  bool hasFieldError(String fieldName) => fieldErrors.containsKey(fieldName);
}

/// Exception thrown when a required field is missing
class RequiredFieldException extends AppException {
  final String fieldName;

  RequiredFieldException({
    required this.fieldName,
    super.message = 'Required field is missing',
    super.errorCode = 'REQUIRED_FIELD',
    super.originalError,
    super.stackTrace,
  });
}

/// Exception thrown when input format is invalid
class InvalidFormatException extends AppException {
  final String? expectedFormat;
  final String? actualValue;
  final String? fieldName;

  InvalidFormatException({
    required super.message,
    super.errorCode = 'INVALID_FORMAT',
    super.originalError,
    super.stackTrace,
    this.expectedFormat,
    this.actualValue,
    this.fieldName,
  });
}

// ==========================================================================
// Authentication Exceptions
// ==========================================================================

/// Exception thrown when authentication fails
class AuthenticationException extends AppException {
  final String? reason;

  AuthenticationException({
    required super.message,
    super.errorCode = 'AUTH_FAILED',
    super.originalError,
    super.stackTrace,
    this.reason,
  });
}

/// Exception thrown when session expires
class SessionExpiredException extends AppException {
  SessionExpiredException({
    super.message = 'Your session has expired. Please login again.',
    super.errorCode = 'SESSION_EXPIRED',
    super.originalError,
    super.stackTrace,
  });
}

/// Exception thrown when user doesn't have permission
class PermissionDeniedException extends AppException {
  final String? requiredPermission;

  PermissionDeniedException({
    required super.message,
    super.errorCode = 'PERMISSION_DENIED',
    super.originalError,
    super.stackTrace,
    this.requiredPermission,
  });
}

// ==========================================================================
// Database Exceptions
// ==========================================================================

/// Exception thrown when database operation fails
class DatabaseException extends AppException {
  final String? operation;
  final String? tableName;

  DatabaseException({
    required super.message,
    super.errorCode = 'DATABASE_ERROR',
    super.originalError,
    super.stackTrace,
    this.operation,
    this.tableName,
  });
}

/// Exception thrown when record is not found
class NotFoundException extends AppException {
  final String? resourceType;
  final String? resourceId;

  NotFoundException({
    required super.message,
    super.errorCode = 'NOT_FOUND',
    super.originalError,
    super.stackTrace,
    this.resourceType,
    this.resourceId,
  });
}

/// Exception thrown when there's a duplicate record
class DuplicateRecordException extends AppException {
  final String? duplicateField;
  final String? duplicateValue;

  DuplicateRecordException({
    required super.message,
    super.errorCode = 'DUPLICATE_RECORD',
    super.originalError,
    super.stackTrace,
    this.duplicateField,
    this.duplicateValue,
  });
}

// ==========================================================================
// Calculation Exceptions
// ==========================================================================

/// Exception thrown when calculation fails
class CalculationException extends AppException {
  final String? calculationType;
  final Map<String, dynamic>? inputs;

  CalculationException({
    required super.message,
    super.errorCode = 'CALCULATION_ERROR',
    super.originalError,
    super.stackTrace,
    this.calculationType,
    this.inputs,
  });
}

/// Exception thrown when design fails
class DesignException extends AppException {
  final String? designCode;
  final String? failedCheck;

  DesignException({
    required super.message,
    super.errorCode = 'DESIGN_ERROR',
    super.originalError,
    super.stackTrace,
    this.designCode,
    this.failedCheck,
  });
}

/// Exception thrown when input values are out of acceptable range
class OutOfRangeException extends AppException {
  final String? parameterName;
  final double? minValue;
  final double? maxValue;
  final double? actualValue;

  OutOfRangeException({
    required super.message,
    super.errorCode = 'OUT_OF_RANGE',
    super.originalError,
    super.stackTrace,
    this.parameterName,
    this.minValue,
    this.maxValue,
    this.actualValue,
  });
}

// ==========================================================================
// File Exceptions
// ==========================================================================

/// Exception thrown when file operation fails
class FileException extends AppException {
  final String? filePath;
  final String? operation;

  FileException({
    required super.message,
    super.errorCode = 'FILE_ERROR',
    super.originalError,
    super.stackTrace,
    this.filePath,
    this.operation,
  });
}

/// Exception thrown when file size exceeds limit
class FileSizeExceededException extends FileException {
  final int maxSizeBytes;
  final int actualSizeBytes;

  FileSizeExceededException({
    required super.message,
    super.errorCode = 'FILE_SIZE_EXCEEDED',
    super.originalError,
    super.stackTrace,
    super.filePath,
    this.maxSizeBytes = 52428800,
    this.actualSizeBytes = 0,
  });
}

/// Exception thrown when file type is not supported
class UnsupportedFileTypeException extends FileException {
  final List<String> supportedTypes;
  final String? actualExtension;

  UnsupportedFileTypeException({
    required super.message,
    super.errorCode = 'UNSUPPORTED_FILE_TYPE',
    super.originalError,
    super.stackTrace,
    super.filePath,
    this.supportedTypes = const [],
    this.actualExtension,
  });
}

// ==========================================================================
// Cache Exceptions
// ==========================================================================

/// Exception thrown when cache operation fails
class CacheException extends AppException {
  CacheException({
    required super.message,
    super.errorCode = 'CACHE_ERROR',
    super.originalError,
    super.stackTrace,
  });
}

/// Exception thrown when cache entry expires
class CacheExpiredException extends CacheException {
  final String? cacheKey;

  CacheExpiredException({
    super.message = 'Cache entry has expired',
    super.errorCode = 'CACHE_EXPIRED',
    super.originalError,
    super.stackTrace,
    this.cacheKey,
  });
}

// ==========================================================================
// Unknown Exceptions
// ==========================================================================

/// Exception thrown for unknown/unexpected errors
class UnknownException extends AppException {
  UnknownException({
    super.message = 'An unknown error occurred',
    super.errorCode = 'UNKNOWN',
    super.originalError,
    super.stackTrace,
  });
}
