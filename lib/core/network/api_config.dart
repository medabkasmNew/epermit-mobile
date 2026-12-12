/// Network settings. Pure constants: no logic, no dependencies.
class ApiConfig {
  ApiConfig._();

  /// Backend root, without a trailing slash. Endpoints add their own prefix
  /// (e.g. /accounts/health/).
  ///
  /// Override per build without touching code:
  ///   flutter run --dart-define=API_BASE_URL=http://192.168.1.50:8000/api
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://10.0.2.2:8000/api', // Android emulator → host PC
  );

  // ── Normal requests ─────────────────────────────────────────
  static const Duration connectTimeout = Duration(seconds: 10);
  static const Duration sendTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);

  // ── Health flag ─────────────────────────────────────────────
  /// Shorter than normal requests: a dead server must be detected quickly. for the network flag used in all the app
  static const Duration healthTimeout = Duration(seconds: 4);

  /// How often the health flag is refreshed while the app is in the foreground.
  static const Duration healthInterval = Duration(seconds: 30);

  /// Consecutive failed checks before the flag switches to offline.
  static const int healthFailureThreshold = 2;
}