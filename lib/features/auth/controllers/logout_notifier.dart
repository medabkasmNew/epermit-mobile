import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/session/session_notifier.dart';
import 'auth_repository.dart';


/// State of the logout action: idle → loading → success or error.
class LogoutNotifier extends AutoDisposeAsyncNotifier<void> {
  bool _disposed = false;

  @override
  FutureOr<void> build() {
    ref.onDispose(() => _disposed = true);
  }

  Future<void> logout() async {
    if (state.isLoading) return;

    state = const AsyncLoading();
    try {
      // 1. Tell the server (best effort, never throws).
      await ref.read(authRepositoryProvider).logout();
      // 2. Wipe the local tokens and leave the logged-in state.
      //    Throws StorageException if the wipe fails: the user stays logged in
      //    and sees the error, because a leftover token would log them back in.
      await ref.read(sessionProvider.notifier).signOut();

      if (_disposed) return;
      state = const AsyncData(null);
    } catch (e, st) {
      if (_disposed) return;
      state = AsyncError(e, st);
    }
  }
}

final logoutProvider =
AutoDisposeAsyncNotifierProvider<LogoutNotifier, void>(LogoutNotifier.new);