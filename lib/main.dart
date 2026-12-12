import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/controllers/health/health_notifier.dart';


void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark(),
      home: const HealthTestScreen(),
    );
  }
}

/// Temporary: shows the health flag so the logic can be tested without any UI.
class HealthTestScreen extends ConsumerWidget {
  const HealthTestScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(healthProvider);

    ref.listen(healthProvider, (previous, next) {
      debugPrint('health: ${previous?.name} -> ${next.name}');
    });

    final color = switch (status) {
      HealthStatus.online => Colors.green,
      HealthStatus.offline => Colors.red,
      HealthStatus.unknown => Colors.grey,
    };

    return Scaffold(
      body: Center(
        child: Text(
          status.name.toUpperCase(),
          style: TextStyle(color: color, fontSize: 40, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}