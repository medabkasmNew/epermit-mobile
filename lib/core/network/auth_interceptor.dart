import 'package:dio/dio.dart';

import '../storage/token_storage.dart';
import 'api_exception.dart';

/// Adds the access token to every request that needs one.
/// Public endpoints (health, login, refresh, logout) pass through untouched.
class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._tokens);

  final TokenStorage _tokens;

  @override
  Future<void> onRequest(
      RequestOptions options,
      RequestInterceptorHandler handler,
      ) async {
    // Secure by default: a request without the flag is treated as needing a token.
    final requiresAuth = options.extra['requiresAuth'] as bool? ?? true;
    if (!requiresAuth) {
      handler.next(options);
      return;
    }

    final access = await _tokens.readAccess();
    if (access == null) {
      // No token: don't bother the server, fail right here.
      handler.reject(
        DioException(
          requestOptions: options,
          error: const UnauthorizedException(),
        ),
      );
      return;
    }

    options.headers['Authorization'] = 'Bearer $access';
    handler.next(options);
  }
}