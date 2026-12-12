import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/session/session_notifier.dart';
import '../data/current_user.dart';
import 'auth_repository.dart';

/// The logged-in user. null when nobody is logged in.
/// Watches the session, so it resets by itself on logout or expiry and
/// loads again for the next user.
class CurrentUserNotifier extends AsyncNotifier<CurrentUser?> {
  @override
  Future<CurrentUser?> build() async {
    final session = ref.watch(sessionProvider);
    if (session != SessionStatus.authenticated) return null;
    return ref.read(authRepositoryProvider).whoami();
  }

  /// Manual retry, e.g. after "server unreachable".
  Future<void> reload() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
          () => ref.read(authRepositoryProvider).whoami(),
    );
  }
}

final currentUserProvider =
AsyncNotifierProvider<CurrentUserNotifier, CurrentUser?>(
  CurrentUserNotifier.new,
);