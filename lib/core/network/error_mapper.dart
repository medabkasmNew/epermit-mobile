import 'package:dio/dio.dart';

import 'api_exception.dart';

/// Turns any failure into an [ApiException]. The only place that knows how
/// Dio reports errors and what Django's error bodies look like.
abstract final class ErrorMapper {
  static ApiException map(Object error) {
    if (error is ApiException) return error; // already mapped
    if (error is DioException) return _fromDio(error);
    return const UnknownException();
  }

  static ApiException _fromDio(DioException e) {
    switch (e.type) {
      case DioExceptionType.cancel:
        return const CancelledException();

      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return const NetworkException(isTimeout: true);

      case DioExceptionType.connectionError:
      case DioExceptionType.badCertificate:
        return const NetworkException();

      case DioExceptionType.badResponse:
        return _fromStatus(e.response);

      case DioExceptionType.unknown:
      // An interceptor may have rejected with an ApiException of its own.
        final inner = e.error;
        if (inner is ApiException) return inner;
        return const UnknownException();
    }
  }

  static ApiException _fromStatus(Response<dynamic>? response) {
    final status = response?.statusCode;
    final message = _messageOf(response?.data);
    final code = _codeOf(response?.data);

    if (status == null) return const UnknownException();

    return switch (status) {
      400 => ValidationException(message: message, code: code),
      401 => UnauthorizedException(message: message, code: code),
      403 => ForbiddenException(message: message, code: code),
      404 => NotFoundException(message: message, code: code),
      >= 500 => ServerException(statusCode: status),
      _ => UnknownException(statusCode: status),
    };
  }

  /// Django envelope: {"details": "...", "status": 400, "data": null}.
  /// DRF's own errors (throttling, bad auth header) use "detail" instead,
  /// so both spellings are read.
  static String? _messageOf(dynamic body) {
    if (body is! Map) return null;
    for (final key in const ['details', 'detail']) {
      final value = body[key];
      if (value is String && value.trim().isNotEmpty) return value;
    }
    return null;
  }

  /// Reserved: machine code, if the backend ever adds one to the envelope.
  static String? _codeOf(dynamic body) {
    if (body is! Map) return null;
    final value = body['code'];
    return value is String && value.isNotEmpty ? value : null;
  }
}