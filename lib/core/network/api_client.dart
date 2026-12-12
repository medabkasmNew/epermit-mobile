import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'dio_provider.dart';
import 'endpoints.dart';
import 'error_mapper.dart';

/// The only way the app talks to the backend. Callers pass an [Endpoint];
/// they get back the envelope's `data`, or an ApiException.
class ApiClient {
  ApiClient(this._dio);

  final Dio _dio;

  Future<dynamic> send(Endpoint endpoint, {Object? body}) async {
    try {
      final response = await _dio.request<dynamic>(
        endpoint.path,
        data: body,
        options: Options(
          method: endpoint.method.name.toUpperCase(),
          extra: {'requiresAuth': endpoint.requiresAuth},
        ),
      );

      final data = response.data;
      return data is Map && data.containsKey('data') ? data['data'] : data;
    } catch (e) {
      throw ErrorMapper.map(e);
    }
  }
}

final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient(ref.watch(dioProvider));
});

/// Same client class, backed by the health Dio.
final healthClientProvider = Provider<ApiClient>((ref) {
  return ApiClient(ref.watch(healthDioProvider));
});