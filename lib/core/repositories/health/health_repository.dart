import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../network/api_client.dart';
import '../../network/endpoints.dart';


/// Asks the server if it is alive. Knows nothing about timers or state.
class HealthRepository {
  HealthRepository(this._client);

  final ApiClient _client;

  /// true only if /health/ answers successfully; any failure means false.
  Future<bool> isServerUp() async {
    try {
      await _client.send(Endpoints.health);
      return true;
    } catch (_) {
      return false;
    }
  }
}

final healthRepositoryProvider = Provider<HealthRepository>((ref) {
  return HealthRepository(ref.watch(healthClientProvider));
});