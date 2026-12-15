import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/controllers/health/health_notifier.dart';
import '../../../../core/network/error_message.dart';
import '../../../../core/session/session_notifier.dart';
import '../../../../core/storage/token_storage.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../auth/controllers/logout_notifier.dart';
import '../../../profile/controllers/profile_notifier.dart';

/// TEMPORARY test panel for the infrastructure: health, session, tokens,
/// profile, refresh and logout. Only reachable in debug builds.
class DebugScreen extends ConsumerStatefulWidget {
  const DebugScreen({super.key});

  @override
  ConsumerState<DebugScreen> createState() => _DebugScreenState();
}

class _DebugScreenState extends ConsumerState<DebugScreen> {
  final List<String> _log = [];
  String _tokenInfo = '...';

  @override
  void initState() {
    super.initState();
    _readTokens();
  }

  // ── helpers ────────────────────────────────────────────────

  void _addLog(String text) {
    if (!mounted) return;
    final time = DateTime.now().toIso8601String().substring(11, 19);
    setState(() {
      _log.insert(0, '$time  $text');
      if (_log.length > 10) _log.removeLast();
    });
  }

  Future<void> _readTokens() async {
    final tokens = ref.read(tokenStorageProvider);
    final access = await tokens.readAccess();
    final refresh = await tokens.readRefresh();
    if (!mounted) return;
    setState(() {
      _tokenInfo = 'access: ${access == null ? 'NONE' : 'yes'}    '
          'refresh: ${refresh == null ? 'NONE' : 'yes'}';
    });
  }

  /// Runs a test action, logs the outcome, refreshes the token line.
  Future<void> _run(String label, Future<void> Function() action) async {
    try {
      await action();
      _addLog('$label: done');
    } catch (e) {
      _addLog('$label: ERROR ${errorMessage(e)}');
    }
    await _readTokens();
  }

  // ── actions ────────────────────────────────────────────────

  Future<void> _reloadProfile() async {
    _addLog('profile: requesting...');
    await ref.read(profileProvider.notifier).reload();
    if (!mounted) return; // the session may have ended and replaced this screen
    final result = ref.read(profileProvider);
    _addLog(result.hasError
        ? 'profile: ERROR ${errorMessage(result.error!)}'
        : 'profile: OK ${result.value?.badgeNumber}');
    await _readTokens();
  }

  Future<void> _corruptAccess() => _run('corrupt access token',
          () => ref.read(tokenStorageProvider).saveAccess('invalid.access.token'));

  Future<void> _deleteAccess() => _run('delete access token',
          () => ref.read(tokenStorageProvider).deleteAccess());

  Future<void> _removeAllTokens() => _run(
      'remove all tokens', () => ref.read(tokenStorageProvider).clear());

  // ── ui ─────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final health = ref.watch(healthProvider);
    final session = ref.watch(sessionProvider);
    final profile = ref.watch(profileProvider);
    final logout = ref.watch(logoutProvider);

    ref.listen(logoutProvider, (_, next) {
      if (next.hasError && !next.isLoading) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(errorMessage(next.error!))),
        );
      }
    });

    final healthColor = switch (health) {
      HealthStatus.online => AppColors.success,
      HealthStatus.offline => AppColors.danger,
      HealthStatus.unknown => AppColors.textMuted,
    };

    return Scaffold(
      backgroundColor: AppColors.appBackground,
      appBar: AppBar(
        title: const Text('Debug'),
        backgroundColor: AppColors.appBackground,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            const _Title('STATE'),
            _Row('Health', health.name.toUpperCase(), color: healthColor),
            _Row('Session', session.name.toUpperCase()),
            _Row('Tokens', _tokenInfo),
            _Row(
              'User',
              profile.isLoading
                  ? 'loading...'
                  : profile.hasError
                  ? 'ERROR: ${errorMessage(profile.error!)}'
                  : profile.value == null
                  ? '-'
                  : '${profile.value!.fullName} · badge ${profile.value!.badgeNumber} · ${profile.value!.roleDisplay} · level ${profile.value!.level}',
            ),
            const SizedBox(height: AppSpacing.xl),

            const _Title('ACTIONS'),
            _Button('Reload profile', _reloadProfile),
            _Button('Corrupt access token  (→ expect silent refresh)', _corruptAccess),
            _Button('Delete access token  (→ expect refresh first)', _deleteAccess),
            _Button('Remove ALL tokens  (→ expect session expired)', _removeAllTokens),
            _Button(
              logout.isLoading ? 'Logging out...' : 'Logout',
              logout.isLoading ? null : () => ref.read(logoutProvider.notifier).logout(),
            ),
            const SizedBox(height: AppSpacing.xl),

            const _Title('LOG'),
            for (final line in _log)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                child: Text(
                  line,
                  style: const TextStyle(
                    color: AppColors.textBody,
                    fontSize: 12,
                    fontFamily: 'monospace',
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Title extends StatelessWidget {
  const _Title(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
    child: Text(
      text,
      style: const TextStyle(
        color: AppColors.primary,
        fontWeight: FontWeight.w700,
        letterSpacing: 1,
      ),
    ),
  );
}

class _Row extends StatelessWidget {
  const _Row(this.label, this.value, {this.color = AppColors.textPrimary});
  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 70,
          child: Text(label, style: const TextStyle(color: AppColors.textMuted)),
        ),
        Expanded(
          child: Text(value, style: TextStyle(color: color, fontWeight: FontWeight.w600)),
        ),
      ],
    ),
  );
}

class _Button extends StatelessWidget {
  const _Button(this.label, this.onPressed);
  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
    child: OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.primary,
        side: const BorderSide(color: AppColors.primaryLine),
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.all(AppSpacing.md),
      ),
      child: Text(label),
    ),
  );
}