import 'package:dio/dio.dart';

import '../storage/token_storage.dart';
import 'api_exception.dart';
import 'endpoints.dart';
import 'error_mapper.dart';

/// Adds the access token to requests that need one, and gets a new access
/// token with the refresh token when it is missing or rejected (401).
class AuthInterceptor extends Interceptor {
  AuthInterceptor({
    required this.dio,
    required this.tokens,
    required this.onSessionExpired,
  });

  final Dio dio;
  final TokenStorage tokens;
  final Future<void> Function() onSessionExpired;

  @override
  Future<void> onRequest(
      RequestOptions options,
      RequestInterceptorHandler handler,
      ) async {
    if (!_needsToken(options)) {
      handler.next(options);
      return;
    }

    try {
      final access = await tokens.readAccess() ?? await _refresh();
      options.headers['Authorization'] = 'Bearer $access';
      handler.next(options);
    } catch (e) {
      handler.reject(
        DioException(requestOptions: options, error: ErrorMapper.map(e)),
      );
    }
  }

  @override
  Future<void> onError(
      DioException err,
      ErrorInterceptorHandler handler,
      ) async {
    final options = err.requestOptions;
    final canRetry = err.response?.statusCode == 401 &&
        _needsToken(options) &&
        options.extra['retried'] != true;

    if (!canRetry) {
      handler.next(err);
      return;
    }

    try {
      final access = await _refresh();
      options.headers['Authorization'] = 'Bearer $access';
      options.extra['retried'] = true;
      handler.resolve(await dio.fetch<dynamic>(options));
    } on DioException catch (e) {
      handler.next(e);
    } catch (e) {
      handler.reject(
        DioException(requestOptions: options, error: ErrorMapper.map(e)),
      );
    }
  }

  /// Gets a new access token with the refresh token and stores it.
  Future<String> _refresh() async {
    final refresh = await tokens.readRefresh();
    if (refresh == null) {
      await onSessionExpired();
      throw const UnauthorizedException();
    }

    try {
      final response = await dio.post<dynamic>(
        Endpoints.refresh.path,
        data: {'refresh': refresh},
        options: Options(extra: {'requiresAuth': false}),
      );
      final access = response.data['data']['access'] as String;
      await tokens.saveAccess(access);
      return access;
    } on DioException catch (e) {
      // The server refused the refresh token: the session is over.
      if (const {400, 401, 403}.contains(e.response?.statusCode)) {
        await onSessionExpired();
        throw const UnauthorizedException();
      }
      rethrow; // unreachable server etc.: no logout, the caller shows the error
    }
  }

  /// No flag means the request needs a token.
  bool _needsToken(RequestOptions options) =>
      options.extra['requiresAuth'] as bool? ?? true;
}