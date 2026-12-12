/// Every failure the network layer can produce. The rest of the app only ever
/// sees these types, never Dio's.
///
/// `sealed`: a `switch` over an ApiException must handle every case, so adding
/// a new type later makes the compiler point at every place to update.
sealed class ApiException implements Exception {
  const ApiException(this.message, {this.statusCode, this.code});

  /// Text that is safe to show to the user.
  final String message;

  /// HTTP status, when the server answered.
  final int? statusCode;

  /// Machine-readable code from the backend envelope (reserved for later).
  final String? code;

  @override
  String toString() => '$runtimeType($statusCode): $message';
}

/// No answer from the server: offline, unreachable, or timed out.
final class NetworkException extends ApiException {
  const NetworkException({this.isTimeout = false})
      : super(
    isTimeout
        ? 'The server took too long to respond. Please try again.'
        : 'Unable to reach the server. Check your connection and try again.',
  );

  final bool isTimeout;
}

/// 401 that could not be recovered (token missing, refresh rejected).
final class UnauthorizedException extends ApiException {
  const UnauthorizedException({String? message, super.code})
      : super(
    message ?? 'Your session has expired. Please log in again.',
    statusCode: 401,
  );
}

/// 403: not allowed (disabled account, insufficient role).
final class ForbiddenException extends ApiException {
  const ForbiddenException({String? message, super.code})
      : super(
    message ?? 'You are not allowed to do this.',
    statusCode: 403,
  );
}

/// 400: the server rejected the input (wrong credentials, invalid field...).
final class ValidationException extends ApiException {
  const ValidationException({String? message, super.code})
      : super(
    message ?? 'The request was not accepted. Check the data and try again.',
    statusCode: 400,
  );
}

/// 404.
final class NotFoundException extends ApiException {
  const NotFoundException({String? message, super.code})
      : super(
    message ?? 'The requested item was not found.',
    statusCode: 404,
  );
}

/// 5xx: the server failed. The raw server text is never shown.
final class ServerException extends ApiException {
  const ServerException({int? statusCode})
      : super(
    'Something went wrong on the server. Please try again later.',
    statusCode: statusCode,
  );
}

/// The request was cancelled on purpose (screen closed). The UI ignores it.
final class CancelledException extends ApiException {
  const CancelledException() : super('Request cancelled.');
}

/// Anything not covered above.
final class UnknownException extends ApiException {
  const UnknownException({int? statusCode})
      : super(
    'An unexpected error occurred. Please try again.',
    statusCode: statusCode,
  );
}