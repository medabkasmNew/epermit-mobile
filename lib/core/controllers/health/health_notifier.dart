import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';


import '../../network/api_config.dart';
import 'health_repository.dart';

enum HealthStatus { unknown, online, offline }

class HealthNotifier extends Notifier<HealthStatus> {
  int _failures = 0;
  Timer? _timer;
  bool _disposed = false;

  @override
  HealthStatus build() {
    ref.onDispose(() {
      _disposed = true;
      _timer?.cancel();
    });
    _check();
    return HealthStatus.unknown;
  }

  Future<void> _check() async {
    final isUp = await ref.read(healthRepositoryProvider).isServerUp();
    if (_disposed) return;

    if (isUp) {
      _failures = 0;
      state = HealthStatus.online;
    } else {
      _failures++;
      if (_failures >= ApiConfig.healthFailureThreshold) {
        state = HealthStatus.offline;
      }
    }
    _scheduleNext();
  }

  /// 5 s while the server answers, 30 s once offline. Never stops.
  void _scheduleNext() {
    final wait = state == HealthStatus.offline
        ? ApiConfig.healthIntervalOffline
        : ApiConfig.healthIntervalOnline;
    _timer = Timer(wait, _check);
  }
}

final healthProvider =
NotifierProvider<HealthNotifier, HealthStatus>(HealthNotifier.new);