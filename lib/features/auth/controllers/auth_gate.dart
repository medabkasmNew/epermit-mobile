import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/session/session_notifier.dart';
import '../../../../core/theme/app_colors.dart';

import '../../debug/presentation/screens/debug_screen.dart';
import '../presenation/screens/login_screen.dart';


/// Decides which screen is shown from the session status.
/// The only place that switches between login and the app.
class AuthGate extends ConsumerWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionProvider);

    return switch (session) {
      SessionStatus.unknown => const _Splash(),
      SessionStatus.authenticated => const HomeScreen(),
      SessionStatus.unauthenticated || SessionStatus.expired => const LoginScreen(),
    };
  }
}

class _Splash extends StatelessWidget {
  const _Splash();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.appBackground,
      body: Center(child: CircularProgressIndicator(color: AppColors.primary)),
    );
  }
}