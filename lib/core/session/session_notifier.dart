import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../storage/token_storage.dart';

/// Where the session stands.
/// - unknown:         app just started, storage not read yet
/// - authenticated:   a refresh token is stored
/// - unauthenticated: nobody logged in
/// - expired:         the session ended by itself (refresh rejected, no tokens
///                    when needed). Behaves like unauthenticated, but the login
///                    screen can say "Your session has expired".
enum SessionStatus { unknown, authenticated, unauthenticated, expired }

class SessionNotifier extends Notifier<SessionStatus> {
  bool _disposed = false;

  @override
  SessionStatus build() {
    ref.onDispose(() => _disposed = true);
    _restore();
    return SessionStatus.unknown;
  }

  TokenStorage get _tokens => ref.read(tokenStorageProvider);

  /// App start: a stored refresh token means the user is still logged in.
  Future<void> _restore() async {
    final refresh = await _tokens.readRefresh(); // never throws
    if (_disposed || state != SessionStatus.unknown) return;
    state = refresh == null
        ? SessionStatus.unauthenticated
        : SessionStatus.authenticated;
  }

  /// Called after a successful login, once the tokens are saved.
  void signedIn() => state = SessionStatus.authenticated;

  /// The session is over: wipe the tokens and send the user to login.
  Future<void> expire() async {
    try {
      await _tokens.clear();
    } catch (_) {
      // Even if the wipe fails, the app must leave the authenticated state.
    }
    if (_disposed) return;
    state = SessionStatus.expired;
  }
}

final sessionProvider = NotifierProvider<SessionNotifier, SessionStatus>(SessionNotifier.new);