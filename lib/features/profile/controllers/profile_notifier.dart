import 'package:epermit/features/profile/controllers/profile_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/session/session_notifier.dart';
import '../data/profile.dart';


/// The logged-in user, for the whole app. Every page reads this one state.
/// - null            → nobody is logged in
/// - loading / error → the profile is being fetched / could not be fetched
/// - Profile         → the user's data (role, level, picture, permits count...)
class ProfileNotifier extends AsyncNotifier<Profile?> {
  @override
  Future<Profile?> build() async {
    // Watching the session makes this reset by itself: on logout it returns
    // null, and on the next login it loads the new user's profile.
    final session = ref.watch(sessionProvider);
    if (session != SessionStatus.authenticated) return null;
    return ref.read(profileRepositoryProvider).fetch();
  }

  /// Manual retry, or a refresh after something changed (a new permit...).
  Future<void> reload() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
          () => ref.read(profileRepositoryProvider).fetch(),
    );
  }
}

final profileProvider =
AsyncNotifierProvider<ProfileNotifier, Profile?>(ProfileNotifier.new);