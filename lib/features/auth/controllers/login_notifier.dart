import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/session/session_notifier.dart';
import 'auth_repository.dart';

/// State of the login action: idle → loading → success or error.
/// It holds no user data and no tokens: those belong to the storage and the session.
class LoginNotifier extends AutoDisposeAsyncNotifier<void> {
  bool _disposed = false;

  @override
  FutureOr<void> build() {
    ref.onDispose(() => _disposed = true);
  }

  Future<void> login({
    required String badgeNumber,
    required String password,
  }) async {
    if (state.isLoading) return; // ignore a second tap while one is running

    state = const AsyncLoading();
    try {
      await ref
          .read(authRepositoryProvider)
          .login(badgeNumber: badgeNumber, password: password);

      // Tokens are saved: the session becomes authenticated and the auth gate
      // swaps the login screen for home. That may dispose this notifier.
      ref.read(sessionProvider.notifier).signedIn();

      if (_disposed) return;
      state = const AsyncData(null);
    } catch (e, st) {
      if (_disposed) return;
      state = AsyncError(e, st);
    }
  }
}

final loginProvider =
AutoDisposeAsyncNotifierProvider<LoginNotifier, void>(LoginNotifier.new);