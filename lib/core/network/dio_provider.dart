import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'api_config.dart';

/// The single Dio instance of the app. Every request goes through it.
/// Created once, lives as long as the app; closed with the container.
final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: ApiConfig.baseUrl,
      connectTimeout: ApiConfig.connectTimeout,
      sendTimeout: ApiConfig.sendTimeout,
      receiveTimeout: ApiConfig.receiveTimeout,
      contentType: Headers.jsonContentType,
      responseType: ResponseType.json,
      headers: {Headers.acceptHeader: Headers.jsonContentType},
    ),
  );

  if (kDebugMode) dio.interceptors.add(_DebugLogInterceptor());

  ref.onDispose(dio.close);
  return dio;
});


/// Separate Dio for the health flag: its own short timeouts, no interceptors.
final healthDioProvider = Provider<Dio>((ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: ApiConfig.baseUrl,
      connectTimeout: ApiConfig.healthTimeout,
      sendTimeout: ApiConfig.healthTimeout,
      receiveTimeout: ApiConfig.healthTimeout,
    ),
  );
  ref.onDispose(dio.close);
  return dio;
});

/// Debug-only request log: method, path, status, duration.
/// Deliberately never prints headers or bodies, so passwords and tokens
/// cannot leak into the console or crash reports.
class _DebugLogInterceptor extends Interceptor {
  static const _startKey = '_startedAtMs';

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.extra[_startKey] = DateTime.now().millisecondsSinceEpoch;
    handler.next(options);
  }

  @override
  void onResponse(Response<dynamic> response, ResponseInterceptorHandler handler) {
    _log(response.requestOptions, '${response.statusCode}');
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    _log(err.requestOptions, '${err.response?.statusCode ?? err.type.name}');
    handler.next(err);
  }

  void _log(RequestOptions options, String result) {
    final started = options.extra[_startKey] as int?;
    final elapsed = started == null
        ? '?'
        : '${DateTime.now().millisecondsSinceEpoch - started}';
    debugPrint('[API] ${options.method} ${options.path} → $result ($elapsed ms)');
  }
}