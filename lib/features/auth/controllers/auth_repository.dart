import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/endpoints.dart';
import '../../../core/storage/token_storage.dart';
import '../data/current_user.dart';

/// Login and logout against the backend. Knows nothing about screens or
/// session state: it calls the API and handles the tokens.
class AuthRepository {
  AuthRepository(this._api, this._tokens);

  final ApiClient _api;
  final TokenStorage _tokens;

  /// Logs in and stores the tokens.
  /// Throws [ApiException] (wrong credentials, network...) or [StorageException].
  Future<void> login({
    required String badgeNumber,
    required String password,
  }) async {
    final data = await _api.send(
      Endpoints.login,
      body: {'badge_number': badgeNumber, 'password': password},
    );

    // Django: {"details": "...", "data": {"access": "...", "refresh": "...", "user": {...}}}
    final access = data is Map ? data['access'] : null;
    final refresh = data is Map ? data['refresh'] : null;
    if (access is! String || refresh is! String) {
      throw const UnknownException(); // unexpected response shape
    }

    await _tokens.saveTokens(access: access, refresh: refresh);
  }

  /// Tells the server to invalidate the refresh token. Best effort: it never
  /// throws, so a logout is not blocked by a network problem. Wiping the local
  /// tokens is the session's job, done after this call.
  Future<void> logout() async {
    final refresh = await _tokens.readRefresh();
    if (refresh == null) return;

    try {
      await _api.send(Endpoints.logout, body: {'refresh': refresh});
    } on ApiException {
      // Server unreachable or token already invalid: nothing more to do.
    }
  }

  /// The logged-in user. Needs a token: the interceptor attaches it.
  Future<CurrentUser> whoami() async {
    final data = await _api.send(Endpoints.whoami);
    try {
      return CurrentUser.fromJson(Map<String, dynamic>.from(data as Map));
    } catch (_) {
      throw const UnknownException(); // unexpected response shape
    }
  }
}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(
    ref.watch(apiClientProvider),
    ref.watch(tokenStorageProvider),
  );
});