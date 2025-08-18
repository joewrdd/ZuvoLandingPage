/// Professional HTTP/API exception utilities for enterprise-level web applications
/// Provides comprehensive exception handling for backend communication and API interactions
library;

// ========================
// BASE EXCEPTION CLASSES
// ========================

/// Base API exception class for all HTTP/backend related errors
abstract class ApiException implements Exception {
  final String message;
  final int? statusCode;
  final String? endpoint;
  final Map<String, dynamic>? details;
  final DateTime timestamp;

  ApiException({
    required this.message,
    this.statusCode,
    this.endpoint,
    this.details,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();

  @override
  String toString() {
    final buffer = StringBuffer();
    buffer.write('$runtimeType: $message');
    if (statusCode != null) buffer.write(' (Status: $statusCode)');
    if (endpoint != null) buffer.write(' [Endpoint: $endpoint]');
    return buffer.toString();
  }

  /// Convert exception to a user-friendly message
  String get userMessage => message;

  /// Convert exception to a detailed technical message for logging
  String get technicalMessage {
    final buffer = StringBuffer();
    buffer.writeln('Exception: $runtimeType');
    buffer.writeln('Message: $message');
    buffer.writeln('Timestamp: $timestamp');
    if (statusCode != null) buffer.writeln('Status Code: $statusCode');
    if (endpoint != null) buffer.writeln('Endpoint: $endpoint');
    if (details != null) buffer.writeln('Details: $details');
    return buffer.toString();
  }
}

// ========================
// HTTP STATUS CODE EXCEPTIONS
// ========================

/// 400 Bad Request - Client sent invalid request
class BadRequestException extends ApiException {
  BadRequestException({
    super.message = 'The request was invalid or malformed',
    super.endpoint,
    super.details,
  }) : super(
          statusCode: 400,
        );

  factory BadRequestException.validation(Map<String, List<String>> errors,
      {String? endpoint}) {
    return BadRequestException(
      message:
          'Validation failed: ${errors.entries.map((e) => '${e.key}: ${e.value.join(", ")}').join('; ')}',
      endpoint: endpoint,
      details: {'validation_errors': errors},
    );
  }

  factory BadRequestException.missingParameter(String parameter,
      {String? endpoint}) {
    return BadRequestException(
      message: 'Missing required parameter: $parameter',
      endpoint: endpoint,
      details: {'missing_parameter': parameter},
    );
  }
}

/// 401 Unauthorized - Authentication required or failed
class UnauthorizedException extends ApiException {
  UnauthorizedException({
    super.message = 'Authentication required or failed',
    super.endpoint,
    super.details,
  }) : super(
          statusCode: 401,
        );

  factory UnauthorizedException.invalidToken({String? endpoint}) {
    return UnauthorizedException(
      message: 'Invalid or expired authentication token',
      endpoint: endpoint,
      details: {'reason': 'invalid_token'},
    );
  }

  factory UnauthorizedException.missingToken({String? endpoint}) {
    return UnauthorizedException(
      message: 'Authentication token is required',
      endpoint: endpoint,
      details: {'reason': 'missing_token'},
    );
  }

  factory UnauthorizedException.sessionExpired({String? endpoint}) {
    return UnauthorizedException(
      message: 'Your session has expired. Please log in again',
      endpoint: endpoint,
      details: {'reason': 'session_expired'},
    );
  }
}

/// 403 Forbidden - Access denied
class ForbiddenException extends ApiException {
  ForbiddenException({
    super.message = 'Access denied. Insufficient permissions',
    super.endpoint,
    super.details,
  }) : super(
          statusCode: 403,
        );

  factory ForbiddenException.insufficientPermissions(String resource,
      {String? endpoint}) {
    return ForbiddenException(
      message: 'Insufficient permissions to access $resource',
      endpoint: endpoint,
      details: {'resource': resource, 'reason': 'insufficient_permissions'},
    );
  }

  factory ForbiddenException.accountSuspended({String? endpoint}) {
    return ForbiddenException(
      message: 'Your account has been suspended. Please contact support',
      endpoint: endpoint,
      details: {'reason': 'account_suspended'},
    );
  }
}

/// 404 Not Found - Resource not found
class NotFoundException extends ApiException {
  NotFoundException({
    super.message = 'The requested resource was not found',
    super.endpoint,
    super.details,
  }) : super(
          statusCode: 404,
        );

  factory NotFoundException.resource(String resourceType, String id,
      {String? endpoint}) {
    return NotFoundException(
      message: '$resourceType with ID $id was not found',
      endpoint: endpoint,
      details: {'resource_type': resourceType, 'resource_id': id},
    );
  }

  factory NotFoundException.endpoint({String? endpoint}) {
    return NotFoundException(
      message: 'API endpoint not found',
      endpoint: endpoint,
      details: {'reason': 'endpoint_not_found'},
    );
  }
}

/// 409 Conflict - Resource conflict
class ConflictException extends ApiException {
  ConflictException({
    super.message = 'Resource conflict occurred',
    super.endpoint,
    super.details,
  }) : super(
          statusCode: 409,
        );

  factory ConflictException.duplicateResource(
      String resourceType, String identifier,
      {String? endpoint}) {
    return ConflictException(
      message: '$resourceType with identifier $identifier already exists',
      endpoint: endpoint,
      details: {'resource_type': resourceType, 'identifier': identifier},
    );
  }

  factory ConflictException.versionMismatch({String? endpoint}) {
    return ConflictException(
      message: 'Resource version mismatch. Please refresh and try again',
      endpoint: endpoint,
      details: {'reason': 'version_mismatch'},
    );
  }
}

/// 422 Unprocessable Entity - Semantic errors
class UnprocessableEntityException extends ApiException {
  UnprocessableEntityException({
    super.message = 'The request was well-formed but contains semantic errors',
    super.endpoint,
    super.details,
  }) : super(
          statusCode: 422,
        );

  factory UnprocessableEntityException.businessRule(String rule,
      {String? endpoint}) {
    return UnprocessableEntityException(
      message: 'Business rule violation: $rule',
      endpoint: endpoint,
      details: {'business_rule': rule},
    );
  }
}

/// 429 Too Many Requests - Rate limiting
class RateLimitExceededException extends ApiException {
  final Duration? retryAfter;

  RateLimitExceededException({
    super.message = 'Too many requests. Please slow down',
    super.endpoint,
    this.retryAfter,
    super.details,
  }) : super(
          statusCode: 429,
        );

  factory RateLimitExceededException.withRetryAfter(Duration retryAfter,
      {String? endpoint}) {
    return RateLimitExceededException(
      message:
          'Rate limit exceeded. Please try again in ${retryAfter.inSeconds} seconds',
      endpoint: endpoint,
      retryAfter: retryAfter,
      details: {'retry_after_seconds': retryAfter.inSeconds},
    );
  }
}

/// 500 Internal Server Error - Server-side errors
class InternalServerException extends ApiException {
  InternalServerException({
    super.message = 'An internal server error occurred',
    super.endpoint,
    super.details,
  }) : super(
          statusCode: 500,
        );

  factory InternalServerException.withId(String errorId, {String? endpoint}) {
    return InternalServerException(
      message: 'Internal server error. Reference ID: $errorId',
      endpoint: endpoint,
      details: {'error_id': errorId},
    );
  }
}

/// 502 Bad Gateway - Gateway errors
class BadGatewayException extends ApiException {
  BadGatewayException({
    super.message = 'Bad gateway. The server received an invalid response',
    super.endpoint,
    super.details,
  }) : super(
          statusCode: 502,
        );
}

/// 503 Service Unavailable - Service temporarily unavailable
class ServiceUnavailableException extends ApiException {
  ServiceUnavailableException({
    super.message = 'Service temporarily unavailable',
    super.endpoint,
    super.details,
  }) : super(
          statusCode: 503,
        );

  factory ServiceUnavailableException.maintenance(
      {String? endpoint, DateTime? expectedBack}) {
    return ServiceUnavailableException(
      message: expectedBack != null
          ? 'Service under maintenance. Expected back: ${expectedBack.toIso8601String()}'
          : 'Service under maintenance. Please try again later',
      endpoint: endpoint,
      details: expectedBack != null
          ? {'expected_back': expectedBack.toIso8601String()}
          : null,
    );
  }
}

/// 504 Gateway Timeout - Gateway timeout
class GatewayTimeoutException extends ApiException {
  GatewayTimeoutException({
    super.message = 'Gateway timeout. The server took too long to respond',
    super.endpoint,
    super.details,
  }) : super(
          statusCode: 504,
        );
}

// ========================
// NETWORK & CONNECTION EXCEPTIONS
// ========================

/// Network connectivity issues (works with network_manager.dart)
class NetworkException extends ApiException {
  NetworkException({
    super.message = 'Network error occurred',
    super.endpoint,
    super.details,
  }) : super(
          statusCode: 500,
        );

  factory NetworkException.noConnection({String? endpoint}) {
    return NetworkException(
      message:
          'No internet connection. Please check your network and try again',
      endpoint: endpoint,
      details: {'reason': 'no_connection'},
    );
  }

  factory NetworkException.connectionLost({String? endpoint}) {
    return NetworkException(
      message: 'Connection lost during request. Please try again',
      endpoint: endpoint,
      details: {'reason': 'connection_lost'},
    );
  }

  factory NetworkException.dnsFailure({String? endpoint}) {
    return NetworkException(
      message: 'DNS resolution failed. Please check your connection',
      endpoint: endpoint,
      details: {'reason': 'dns_failure'},
    );
  }
}

/// Timeout-related exceptions
class TimeoutException extends ApiException {
  final Duration timeout;

  TimeoutException({
    required this.timeout,
    super.message = 'Request timed out',
    super.endpoint,
    super.details,
  }) : super(
          statusCode: 500,
        );

  factory TimeoutException.connection(Duration timeout, {String? endpoint}) {
    return TimeoutException(
      timeout: timeout,
      message: 'Connection timeout after ${timeout.inSeconds} seconds',
      endpoint: endpoint,
      details: {
        'timeout_type': 'connection',
        'timeout_seconds': timeout.inSeconds
      },
    );
  }

  factory TimeoutException.read(Duration timeout, {String? endpoint}) {
    return TimeoutException(
      timeout: timeout,
      message: 'Read timeout after ${timeout.inSeconds} seconds',
      endpoint: endpoint,
      details: {'timeout_type': 'read', 'timeout_seconds': timeout.inSeconds},
    );
  }

  factory TimeoutException.write(Duration timeout, {String? endpoint}) {
    return TimeoutException(
      timeout: timeout,
      message: 'Write timeout after ${timeout.inSeconds} seconds',
      endpoint: endpoint,
      details: {'timeout_type': 'write', 'timeout_seconds': timeout.inSeconds},
    );
  }
}

// ========================
// BUSINESS LOGIC EXCEPTIONS
// ========================

/// Payment-related exceptions
class PaymentException extends ApiException {
  PaymentException({
    super.message = 'Payment processing error',
    super.endpoint,
    super.details,
  }) : super(
          statusCode: 500,
        );

  factory PaymentException.cardDeclined({String? reason, String? endpoint}) {
    return PaymentException(
      message: reason != null ? 'Card declined: $reason' : 'Card was declined',
      endpoint: endpoint,
      details: {'reason': reason ?? 'declined'},
    );
  }

  factory PaymentException.insufficientFunds({String? endpoint}) {
    return PaymentException(
      message: 'Insufficient funds for this transaction',
      endpoint: endpoint,
      details: {'reason': 'insufficient_funds'},
    );
  }

  factory PaymentException.invalidCard({String? endpoint}) {
    return PaymentException(
      message: 'Invalid card information provided',
      endpoint: endpoint,
      details: {'reason': 'invalid_card'},
    );
  }
}

/// File upload/download exceptions
class FileException extends ApiException {
  FileException({
    super.message = 'File operation error',
    super.endpoint,
    super.details,
  }) : super(
          statusCode: 500,
        );

  factory FileException.tooLarge(int maxSizeMB, {String? endpoint}) {
    return FileException(
      message: 'File is too large. Maximum size is ${maxSizeMB}MB',
      endpoint: endpoint,
      details: {'max_size_mb': maxSizeMB, 'reason': 'file_too_large'},
    );
  }

  factory FileException.invalidType(List<String> allowedTypes,
      {String? endpoint}) {
    return FileException(
      message: 'Invalid file type. Allowed types: ${allowedTypes.join(", ")}',
      endpoint: endpoint,
      details: {'allowed_types': allowedTypes, 'reason': 'invalid_type'},
    );
  }

  factory FileException.uploadFailed({String? reason, String? endpoint}) {
    return FileException(
      message: reason != null ? 'Upload failed: $reason' : 'File upload failed',
      endpoint: endpoint,
      details: {'reason': reason ?? 'upload_failed'},
    );
  }
}

/// Data synchronization exceptions
class SyncException extends ApiException {
  SyncException({
    super.message = 'Data synchronization error',
    super.endpoint,
    super.details,
  }) : super(
          statusCode: 500,
        );

  factory SyncException.conflict({String? endpoint}) {
    return SyncException(
      message: 'Data conflict detected. Please refresh and try again',
      endpoint: endpoint,
      details: {'reason': 'sync_conflict'},
    );
  }

  factory SyncException.outdatedData({String? endpoint}) {
    return SyncException(
      message: 'Local data is outdated. Refreshing...',
      endpoint: endpoint,
      details: {'reason': 'outdated_data'},
    );
  }
}

// ========================
// SERIALIZATION & DATA EXCEPTIONS
// ========================

/// JSON parsing and serialization exceptions
class SerializationException extends ApiException {
  SerializationException({
    super.message = 'Data serialization error',
    super.endpoint,
    super.details,
  }) : super(
          statusCode: 500,
        );

  factory SerializationException.invalidJson({String? endpoint}) {
    return SerializationException(
      message: 'Invalid JSON response from server',
      endpoint: endpoint,
      details: {'reason': 'invalid_json'},
    );
  }

  factory SerializationException.missingField(String field,
      {String? endpoint}) {
    return SerializationException(
      message: 'Required field missing from response: $field',
      endpoint: endpoint,
      details: {'missing_field': field},
    );
  }

  factory SerializationException.typeMismatch(
      String field, String expected, String actual,
      {String? endpoint}) {
    return SerializationException(
      message:
          'Type mismatch for field $field: expected $expected, got $actual',
      endpoint: endpoint,
      details: {
        'field': field,
        'expected_type': expected,
        'actual_type': actual
      },
    );
  }
}

// ========================
// UTILITY FACTORY METHODS
// ========================

/// Factory class for creating exceptions from HTTP responses
class ApiExceptionFactory {
  /// Create an exception from HTTP status code
  static ApiException fromStatusCode(
    int statusCode, {
    String? message,
    String? endpoint,
    Map<String, dynamic>? details,
  }) {
    switch (statusCode) {
      case 400:
        return BadRequestException(
          message: message ?? 'Bad request',
          endpoint: endpoint,
          details: details,
        );
      case 401:
        return UnauthorizedException(
          message: message ?? 'Unauthorized',
          endpoint: endpoint,
          details: details,
        );
      case 403:
        return ForbiddenException(
          message: message ?? 'Forbidden',
          endpoint: endpoint,
          details: details,
        );
      case 404:
        return NotFoundException(
          message: message ?? 'Not found',
          endpoint: endpoint,
          details: details,
        );
      case 409:
        return ConflictException(
          message: message ?? 'Conflict',
          endpoint: endpoint,
          details: details,
        );
      case 422:
        return UnprocessableEntityException(
          message: message ?? 'Unprocessable entity',
          endpoint: endpoint,
          details: details,
        );
      case 429:
        return RateLimitExceededException(
          message: message ?? 'Too many requests',
          endpoint: endpoint,
          details: details,
        );
      case 500:
        return InternalServerException(
          message: message ?? 'Internal server error',
          endpoint: endpoint,
          details: details,
        );
      case 502:
        return BadGatewayException(
          message: message ?? 'Bad gateway',
          endpoint: endpoint,
          details: details,
        );
      case 503:
        return ServiceUnavailableException(
          message: message ?? 'Service unavailable',
          endpoint: endpoint,
          details: details,
        );
      case 504:
        return GatewayTimeoutException(
          message: message ?? 'Gateway timeout',
          endpoint: endpoint,
          details: details,
        );
      default:
        return GenericApiException(
          statusCode: statusCode,
          message: message ?? 'HTTP error $statusCode',
          endpoint: endpoint,
          details: details,
        );
    }
  }

  /// Create exception from Dio error or similar HTTP client errors
  static ApiException fromHttpClientError(
    dynamic error, {
    String? endpoint,
    Map<String, dynamic>? additionalDetails,
  }) {
    // Handle common HTTP client error patterns
    final errorMessage = error.toString().toLowerCase();

    if (errorMessage.contains('timeout')) {
      return TimeoutException.connection(
        const Duration(seconds: 30),
        endpoint: endpoint,
      );
    }

    if (errorMessage.contains('connection refused') ||
        errorMessage.contains('network unreachable')) {
      return NetworkException.noConnection(endpoint: endpoint);
    }

    if (errorMessage.contains('dns') || errorMessage.contains('host lookup')) {
      return NetworkException.dnsFailure(endpoint: endpoint);
    }

    return GenericApiException(
      message: 'HTTP client error: $error',
      endpoint: endpoint,
      details: additionalDetails,
    );
  }
}

/// Generic API exception for unhandled cases
class GenericApiException extends ApiException {
  GenericApiException({
    super.message = 'An unexpected API error occurred',
    super.statusCode,
    super.endpoint,
    super.details,
  });
}

// ========================
// LEGACY EXCEPTIONS (for backward compatibility)
// ========================

/// Legacy AppException - use specific exceptions instead
@Deprecated('Use specific ApiException subclasses instead')
class AppException implements Exception {
  final String? _message;
  final String? _prefix;

  AppException([this._message, this._prefix]);

  @override
  String toString() {
    return "$_prefix$_message";
  }
}

/// Legacy FetchDataException - use NetworkException instead
@Deprecated('Use NetworkException instead')
class FetchDataException extends AppException {
  FetchDataException([String? message])
      : super(message, "Error During Communication: ");
}

/// Legacy InvalidInputException - use BadRequestException instead
@Deprecated('Use BadRequestException instead')
class InvalidInputException extends AppException {
  InvalidInputException([String? message]) : super(message, "Invalid Input: ");
}
