import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../session/session_notifier.dart';
import '../storage/token_storage.dart';
import 'api_config.dart';
import 'auth_interceptor.dart';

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

  dio.interceptors.add(
    AuthInterceptor(
      dio: dio,
      tokens: ref.read(tokenStorageProvider),
      onSessionExpired: () => ref.read(sessionProvider.notifier).expire(),
    ),
  );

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