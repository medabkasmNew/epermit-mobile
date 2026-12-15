import 'api_config.dart';

enum HttpMethod { get, post, put, patch, delete }

/// One backend endpoint: where it is, how to call it, whether it needs a token.
class Endpoint {
  const Endpoint(
      this.path,
      this.method, {
        this.requiresAuth = true, // secure by default: public endpoints opt out

      });

  /// Path relative to [ApiConfig.baseUrl]. Keep the trailing slash: Django
  /// routes are defined with it.
  final String path;
  final HttpMethod method;

  /// false → no Authorization header, never triggers a token refresh.
  final bool requiresAuth;

}

/// Every backend endpoint the app calls. The only place paths are written.
class Endpoints {
  Endpoints._();

  // ── accounts ────────────────────────────────────────────────
  static const health = Endpoint(
    '/accounts/health/',
    HttpMethod.get,
    requiresAuth: false,
  );

  static const login = Endpoint(
    '/accounts/login/',
    HttpMethod.post,
    requiresAuth: false,
  );

  static const refresh = Endpoint(
    '/accounts/refresh/',
    HttpMethod.post,
    requiresAuth: false, // authenticates with the refresh token in the body
  );

  static const logout = Endpoint(
    '/accounts/logout/',
    HttpMethod.post,
    requiresAuth: false, // your Django view is AllowAny, refresh token in the body
  );

  static const whoami = Endpoint(
    '/accounts/whoami/',
    HttpMethod.get,
    // requiresAuth defaults to true
  );

  static const profile = Endpoint('/accounts/profile/', HttpMethod.get);

  // Same address, different method: uploads the new picture (multipart).
  static const profilePicUpdate = Endpoint('/accounts/profile/', HttpMethod.patch);

}