// Copyright (c) Amesio <support@amesio.com>

/// Typed exception classes for the Amesio API.

/// Base exception for all Amesio API errors.
class AmesioException implements Exception {
  /// Human-readable error message.
  final String message;

  /// HTTP status code.
  final int statusCode;

  /// Raw response body.
  final dynamic body;

  /// Create a new [AmesioException].
  const AmesioException({
    this.message = '',
    this.statusCode = 0,
    this.body,
  });

  @override
  String toString() => 'AmesioException($statusCode): $message';
}

/// Raised when the request input is invalid (400).
class ValidationException extends AmesioException {
  const ValidationException({
    super.message = '',
    super.statusCode = 400,
    super.body,
  });
}

/// Raised when authentication fails (401).
class UnauthorizedException extends AmesioException {
  const UnauthorizedException({
    super.message = '',
    super.statusCode = 401,
    super.body,
  });
}

/// Raised when the user lacks permission (403).
class ForbiddenException extends AmesioException {
  const ForbiddenException({
    super.message = '',
    super.statusCode = 403,
    super.body,
  });
}

/// Raised when the resource is not found (404).
class NotFoundException extends AmesioException {
  const NotFoundException({
    super.message = '',
    super.statusCode = 404,
    super.body,
  });
}

/// Raised when a resource conflict occurs (409).
class ConflictException extends AmesioException {
  const ConflictException({
    super.message = '',
    super.statusCode = 409,
    super.body,
  });
}

/// Raised when the rate limit is exceeded (429).
class RateLimitException extends AmesioException {
  const RateLimitException({
    super.message = '',
    super.statusCode = 429,
    super.body,
  });
}

/// Raised when the server encounters an error (5xx).
class ServerException extends AmesioException {
  const ServerException({
    super.message = '',
    super.statusCode = 500,
    super.body,
  });
}
