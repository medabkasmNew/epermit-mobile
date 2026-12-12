import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Secure storage failed (corrupted keystore, locked device...).
class StorageException implements Exception {
  const StorageException([
    this.message = 'Unable to access secure storage on this device.',
  ]);

  final String message;

  @override
  String toString() => 'StorageException: $message';
}

/// Keeps the JWT tokens in the device's secure storage (Android Keystore /
/// iOS Keychain). The only place in the app that reads or writes tokens.
class TokenStorage {
  TokenStorage(this._storage);

  final FlutterSecureStorage _storage;

  static const _accessKey = 'access_token';
  static const _refreshKey = 'refresh_token';

  /// After login: store both tokens. Throws [StorageException] on failure.
  Future<void> saveTokens({required String access, required String refresh}) async {
    try {
      await _storage.write(key: _accessKey, value: access);
      await _storage.write(key: _refreshKey, value: refresh);
    } catch (_) {
      throw const StorageException();
    }
  }

  /// After a refresh: store the new access token. Throws [StorageException].
  Future<void> saveAccess(String access) async {
    try {
      await _storage.write(key: _accessKey, value: access);
    } catch (_) {
      throw const StorageException();
    }
  }

  /// A failed read counts as "no token": the app treats it as logged out.
  Future<String?> readAccess() => _read(_accessKey);
  Future<String?> readRefresh() => _read(_refreshKey);

  Future<String?> _read(String key) async {
    try {
      return await _storage.read(key: key);
    } catch (_) {
      return null;
    }
  }

  /// Logout / session expired: wipe everything. Tries both keys even if the
  /// first fails, then throws [StorageException] if any deletion failed.
  Future<void> clear() async {
    var failed = false;
    for (final key in const [_accessKey, _refreshKey]) {
      try {
        await _storage.delete(key: key);
      } catch (_) {
        failed = true;
      }
    }
    if (failed) throw const StorageException();
  }

  /// Test only: removes just the access token, keeps the refresh token. we using this for debugging and functions testing
  Future<void> deleteAccess() async {
    try {
      await _storage.delete(key: _accessKey);
    } catch (_) {
      throw const StorageException();
    }
  }

}

final tokenStorageProvider = Provider<TokenStorage>((ref) {
  return TokenStorage(const FlutterSecureStorage());
});