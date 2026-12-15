import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/endpoints.dart';
import '../data/profile.dart';


/// Reads the profile from the backend. (Picture upload is added later.)
class ProfileRepository {
  ProfileRepository(this._api);

  final ApiClient _api;

  /// Needs a token: the interceptor attaches it. Throws [ApiException].
  Future<Profile> fetch() async {
    final data = await _api.send(Endpoints.profile);
    try {
      return Profile.fromJson(Map<String, dynamic>.from(data as Map));
    } catch (_) {
      throw const UnknownException(); // unexpected response shape
    }
  }
}

final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  return ProfileRepository(ref.watch(apiClientProvider));
});