/// Typed domain/data exception hierarchy (`MASTER_SPEC.md` §3).
class AppException implements Exception {
  const AppException(this.message, {this.cause});

  final String message;
  final Object? cause;

  @override
  String toString() => 'AppException: $message';
}

/// Thrown when a local SQLite / Drift database operation fails.
class AppDatabaseException extends AppException {
  const AppDatabaseException(super.message, {super.cause});
}

/// Thrown when a requested entity record does not exist.
class AppNotFoundException extends AppException {
  const AppNotFoundException(super.message, {super.cause});
}
