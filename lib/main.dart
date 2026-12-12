import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/controllers/health/health_notifier.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/presenation/screens/login_screen.dart';


void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(healthProvider); // keeps the health checks running for the whole app

    return MaterialApp(
      theme: AppTheme.dark,
      home: const LoginScreen(),
    );
  }
}