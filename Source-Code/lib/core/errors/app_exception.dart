/// Base exception type for domain and data-layer failures.
class AppException implements Exception {
  const AppException(this.message, {this.cause});

  final String message;
  final Object? cause;

  @override
  String toString() => 'AppException: $message';
}

/// Thrown when a requested entity cannot be found.
class NotFoundException extends AppException {
  const NotFoundException(super.message, {super.cause});
}

/// Thrown when input validation fails before persistence or submission.
class ValidationException extends AppException {
  const ValidationException(super.message, {super.cause});
}
