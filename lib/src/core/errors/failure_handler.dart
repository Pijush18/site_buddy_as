import 'package:flutter/foundation.dart';
import 'exceptions.dart';

/// Result type for operations that can fail.
///
/// Uses the Either pattern (conceptually similar to Rust's Result type)
/// to handle success and failure cases in a type-safe manner.
sealed class Result<T> {
  const Result();

  /// Check if result is successful
  bool get isSuccess => this is Success<T>;

  /// Check if result is failure
  bool get isFailure => this is Failure<T>;

  /// Get value if success, throws if failure
  T get value => switch (this) {
    Success(value: final v) => v,
    Failure() => throw StateError('Cannot get value from Failure'),
  };

  /// Get value or null if failure
  T? get valueOrNull => switch (this) {
    Success(value: final v) => v,
    Failure() => null,
  };

  /// Get failure or null if success
  AppFailure? get failureOrNull => switch (this) {
    Success() => null,
    Failure(failure: final f) => f,
  };

  /// Map success value to another type
  Result<R> map<R>(R Function(T value) mapper) => switch (this) {
    Success(value: final v) => Success(mapper(v)),
    Failure(failure: final f) => Failure(f),
  };

  /// Map failure to another failure type
  Result<T> mapFailure(AppFailure Function(AppFailure failure) mapper) => switch (this) {
    Success(value: final v) => Success(v),
    Failure(failure: final f) => Failure(mapper(f)),
  };

  /// Fold result to single value
  R fold<R>({
    required R Function(T value) onSuccess,
    required R Function(AppFailure failure) onFailure,
  }) =>
    switch (this) {
      Success(value: final v) => onSuccess(v),
      Failure(failure: final f) => onFailure(f),
    };

  /// Get value or fallback
  T getOrElse(T fallback) => switch (this) {
    Success(value: final v) => v,
    Failure() => fallback,
  };

  /// Get value or compute fallback
  T getOrCompute(T Function() fallback) => switch (this) {
    Success(value: final v) => v,
    Failure() => fallback(),
  };
}

/// Success result containing the value
class Success<T> extends Result<T> {
  @override
  final T value;
  const Success(this.value);
}

/// Failure result containing the failure
class Failure<T> extends Result<T> {
  final AppFailure failure;
  const Failure(this.failure);
}

/// Application failure class for domain-level error representation.
///
/// This is the domain-level abstraction over exceptions,
/// suitable for displaying to users and handling in UI.
class AppFailure {
  /// Human-readable error message
  final String message;

  /// Error code for programmatic handling
  final String code;

  /// Error type for categorization
  final FailureType type;

  /// Optional field-specific errors
  final Map<String, String>? fieldErrors;

  /// Original exception if any
  final AppException? exception;

  /// Timestamp when failure occurred
  final DateTime timestamp;

  const AppFailure({
    required this.message,
    required this.code,
    required this.type,
    this.fieldErrors,
    this.exception,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? const _DefaultTimestamp();

  /// Create failure from exception
  factory AppFailure.fromException(AppException exception) {
    return switch (exception) {
      NetworkException() => AppFailure(
        message: exception.message,
        code: exception.errorCode ?? 'NETWORK_ERROR',
        type: FailureType.network,
        exception: exception,
      ),
      ApiException() => AppFailure(
        message: exception.message,
        code: exception.errorCode ?? 'API_ERROR',
        type: FailureType.server,
        exception: exception,
      ),
      TimeoutException() => AppFailure(
        message: exception.message,
        code: exception.errorCode ?? 'TIMEOUT',
        type: FailureType.network,
        exception: exception,
      ),
      NoInternetException() => AppFailure(
        message: exception.message,
        code: exception.errorCode ?? 'NO_INTERNET',
        type: FailureType.network,
        exception: exception,
      ),
      ValidationException(:final fieldErrors) => AppFailure(
        message: exception.message,
        code: exception.errorCode ?? 'VALIDATION_ERROR',
        type: FailureType.validation,
        fieldErrors: fieldErrors,
        exception: exception,
      ),
      RequiredFieldException(:final fieldName) => AppFailure(
        message: '${exception.message}: $fieldName',
        code: exception.errorCode ?? 'REQUIRED_FIELD',
        type: FailureType.validation,
        fieldErrors: {fieldName: exception.message},
        exception: exception,
      ),
      InvalidFormatException(:final fieldName) => AppFailure(
        message: exception.message,
        code: exception.errorCode ?? 'INVALID_FORMAT',
        type: FailureType.validation,
        fieldErrors: fieldName != null ? {fieldName: exception.message} : null,
        exception: exception,
      ),
      AuthenticationException() => AppFailure(
        message: exception.message,
        code: exception.errorCode ?? 'AUTH_FAILED',
        type: FailureType.auth,
        exception: exception,
      ),
      SessionExpiredException() => AppFailure(
        message: exception.message,
        code: exception.errorCode ?? 'SESSION_EXPIRED',
        type: FailureType.auth,
        exception: exception,
      ),
      PermissionDeniedException() => AppFailure(
        message: exception.message,
        code: exception.errorCode ?? 'PERMISSION_DENIED',
        type: FailureType.permission,
        exception: exception,
      ),
      DatabaseException() => AppFailure(
        message: exception.message,
        code: exception.errorCode ?? 'DATABASE_ERROR',
        type: FailureType.database,
        exception: exception,
      ),
      NotFoundException() => AppFailure(
        message: exception.message,
        code: exception.errorCode ?? 'NOT_FOUND',
        type: FailureType.notFound,
        exception: exception,
      ),
      DuplicateRecordException() => AppFailure(
        message: exception.message,
        code: exception.errorCode ?? 'DUPLICATE_RECORD',
        type: FailureType.conflict,
        exception: exception,
      ),
      CalculationException() => AppFailure(
        message: exception.message,
        code: exception.errorCode ?? 'CALCULATION_ERROR',
        type: FailureType.calculation,
        exception: exception,
      ),
      DesignException() => AppFailure(
        message: exception.message,
        code: exception.errorCode ?? 'DESIGN_ERROR',
        type: FailureType.calculation,
        exception: exception,
      ),
      OutOfRangeException() => AppFailure(
        message: exception.message,
        code: exception.errorCode ?? 'OUT_OF_RANGE',
        type: FailureType.validation,
        exception: exception,
      ),
      FileException() => AppFailure(
        message: exception.message,
        code: exception.errorCode ?? 'FILE_ERROR',
        type: FailureType.file,
        exception: exception,
      ),
      FileSizeExceededException() => AppFailure(
        message: exception.message,
        code: exception.errorCode ?? 'FILE_SIZE_EXCEEDED',
        type: FailureType.file,
        exception: exception,
      ),
      UnsupportedFileTypeException() => AppFailure(
        message: exception.message,
        code: exception.errorCode ?? 'UNSUPPORTED_FILE_TYPE',
        type: FailureType.file,
        exception: exception,
      ),
      CacheException() => AppFailure(
        message: exception.message,
        code: exception.errorCode ?? 'CACHE_ERROR',
        type: FailureType.cache,
        exception: exception,
      ),
      CacheExpiredException() => AppFailure(
        message: exception.message,
        code: exception.errorCode ?? 'CACHE_EXPIRED',
        type: FailureType.cache,
        exception: exception,
      ),
      UnknownException() => AppFailure(
        message: exception.message,
        code: exception.errorCode ?? 'UNKNOWN',
        type: FailureType.unknown,
        exception: exception,
      ),
      _ => AppFailure(
        message: exception.message,
        code: exception.errorCode ?? 'UNKNOWN',
        type: FailureType.unknown,
        exception: exception,
      ),
    };
  }

  /// Create a generic failure
  factory AppFailure.generic(String message) => AppFailure(
    message: message,
    code: 'GENERIC',
    type: FailureType.unknown,
  );

  /// Create a network failure
  factory AppFailure.network(String message) => AppFailure(
    message: message,
    code: 'NETWORK_ERROR',
    type: FailureType.network,
  );

  /// Create a server failure
  factory AppFailure.server(String message) => AppFailure(
    message: message,
    code: 'SERVER_ERROR',
    type: FailureType.server,
  );

  /// Create a validation failure
  factory AppFailure.validation(String message, {Map<String, String>? fieldErrors}) => AppFailure(
    message: message,
    code: 'VALIDATION_ERROR',
    type: FailureType.validation,
    fieldErrors: fieldErrors,
  );

  /// Create an auth failure
  factory AppFailure.auth(String message) => AppFailure(
    message: message,
    code: 'AUTH_ERROR',
    type: FailureType.auth,
  );

  /// Convert to map for logging/serialization
  Map<String, dynamic> toJson() => {
    'message': message,
    'code': code,
    'type': type.name,
    'fieldErrors': fieldErrors,
    'timestamp': timestamp.toIso8601String(),
  };

  @override
  String toString() => 'AppFailure: $message (code: $code, type: ${type.name})';
}

/// Failure type for categorization
enum FailureType {
  network,
  server,
  validation,
  auth,
  permission,
  notFound,
  conflict,
  database,
  calculation,
  file,
  cache,
  unknown,
}

/// Helper class for const timestamp
class _DefaultTimestamp implements DateTime {
  const _DefaultTimestamp();

  @override
  String toIso8601String() => DateTime.now().toIso8601String();
  
  @override
  dynamic noSuchMethod(Invocation invocation) {
    if (invocation.memberName == #toIso8601String) {
      return DateTime.now().toIso8601String();
    }
    if (invocation.memberName == #millisecondsSinceEpoch) {
      return DateTime.now().millisecondsSinceEpoch;
    }
    return super.noSuchMethod(invocation);
  }
}

/// Global failure handler for logging and analytics integration
class FailureHandler {
  /// Logger function - set this to integrate with your logging system
  static void Function(AppFailure failure, StackTrace? stackTrace)? logger;

  /// Analytics function - set this to track failures
  static void Function(String event, Map<String, dynamic> properties)? analyticsTracker;

  /// Handle a failure by logging and potentially tracking
  static void handle(
    AppFailure failure, {
    StackTrace? stackTrace,
    bool trackAnalytics = true,
  }) {
    // Log the failure
    logger?.call(failure, stackTrace);
    
    // Track in analytics
    if (trackAnalytics && analyticsTracker != null) {
      analyticsTracker!.call('failure', {
        ...failure.toJson(),
        if (stackTrace != null) 'stackTrace': stackTrace.toString(),
      });
    }

    // Debug mode logging
    if (kDebugMode) {
      debugPrint('Failure: ${failure.message}');
      debugPrint('Code: ${failure.code}');
      debugPrint('Type: ${failure.type}');
      if (stackTrace != null) {
        debugPrintStack(stackTrace: stackTrace);
      }
    }
  }

  /// Handle an exception by converting to failure and handling
  static void handleException(
    AppException exception, {
    StackTrace? stackTrace,
    bool trackAnalytics = true,
  }) {
    final failure = AppFailure.fromException(exception);
    handle(failure, stackTrace: stackTrace ?? exception.stackTrace, trackAnalytics: trackAnalytics);
  }

  /// Wrap a function to handle any exceptions
  static T handleSync<T>(
    T Function() operation, {
    T Function(AppFailure failure)? onFailure,
  }) {
    try {
      return operation();
    } on AppException catch (e, st) {
      final failure = AppFailure.fromException(e);
      handle(failure, stackTrace: st);
      return onFailure?.call(failure) ?? _rethrow<T>(failure);
    } catch (e, st) {
      final failure = AppFailure(
        message: e.toString(),
        code: 'UNKNOWN',
        type: FailureType.unknown,
      );
      handle(failure, stackTrace: st);
      return onFailure?.call(failure) ?? _rethrow<T>(failure);
    }
  }

  /// Wrap an async function to handle any exceptions
  static Future<T> handleAsync<T>(
    Future<T> Function() operation, {
    T Function(AppFailure failure)? onFailure,
  }) async {
    try {
      return await operation();
    } on AppException catch (e, st) {
      final failure = AppFailure.fromException(e);
      handle(failure, stackTrace: st);
      return onFailure?.call(failure) ?? _rethrow<T>(failure);
    } catch (e, st) {
      final failure = AppFailure(
        message: e.toString(),
        code: 'UNKNOWN',
        type: FailureType.unknown,
      );
      handle(failure, stackTrace: st);
      return onFailure?.call(failure) ?? _rethrow<T>(failure);
    }
  }

  static Never _rethrow<T>(AppFailure failure) => throw failure;
}

/// Extension to convert Result to Failure handling
extension ResultFailureExt<T> on Result<T> {
  /// Execute callbacks based on result state
  R when<R>({
    required R Function(T value) success,
    required R Function(AppFailure failure) failure,
  }) =>
    switch (this) {
      Success(value: final v) => success(v),
      Failure(failure: final f) => failure(f),
    };

  /// Execute callbacks for void results
  void whenVoid({
    required void Function(T value) success,
    required void Function(AppFailure failure) failure,
  }) {
    switch (this) {
      case Success(value: final v):
        success(v);
      case Failure(failure: final f):
        failure(f);
    }
  }

  /// Handle failure or execute success
  T? handleFailure({
    required void Function(AppFailure failure) onFailure,
  }) {
    switch (this) {
      case Success(value: final v):
        return v;
      case Failure(failure: final f):
        onFailure(f);
        return null;
    }
  }
}
