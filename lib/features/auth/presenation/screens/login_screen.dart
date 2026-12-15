import 'package:epermit/core/presentation/widgets/text_scrim.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/error_message.dart';
import '../../../../core/presentation/widgets/accent_bar.dart';
import '../../../../core/presentation/widgets/app_footer.dart';
import '../../../../core/presentation/widgets/app_link_button.dart';
import '../../../../core/presentation/widgets/icon_devider.dart';
import '../../../../core/presentation/widgets/two_tone_title.dart';
import '../../../../core/session/session_notifier.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../controllers/login_notifier.dart';
import '../widgets/auth_background.dart';
import '../widgets/brand_header.dart';
import '../widgets/login_form.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _badgeController = TextEditingController();
  final _passwordController = TextEditingController();

  static const double _maxContentWidth = 480;

  @override
  void dispose() {
    _badgeController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    ref.read(loginProvider.notifier).login(
      badgeNumber: _badgeController.text.trim(),
      password: _passwordController.text,
    );
  }

  void _showForgotPassword() {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text('Forgot password'),
        content: const Text(
          'Contact your HSE / system administrator to reset your password.',
          style: AppTextStyles.fieldText,
        ),
        actions: [
          AppLinkButton(
            label: 'OK',
            onPressed: () => Navigator.of(dialogContext).pop(),
          ),
        ],
      ),
    );
  }

  /// A failed login wins; otherwise, if the session just ended by itself,
  /// say so. null = nothing to show.
  String? _messageToShow(AsyncValue<void> login, SessionStatus session) {
    if (login.hasError && !login.isLoading) return errorMessage(login.error!);
    if (session == SessionStatus.expired) {
      return 'Your session has expired. Please log in again.';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final login = ref.watch(loginProvider);
    final session = ref.watch(sessionProvider);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(statusBarColor: Colors.transparent),
      child: Scaffold(
        backgroundColor: AppColors.appBackground,
        body: AuthBackground(
          child: SafeArea(
            child: Column(
              children: [
                // Header: outside the padded area, so the logos reach the corners.
                const Padding(
                  padding: EdgeInsets.fromLTRB(
                    AppSpacing.md,
                    AppSpacing.sm,
                    AppSpacing.md,
                    0,
                  ),
                  child: BrandHeader(),
                ),
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return SingleChildScrollView(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.xxl,
                        ),
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            minHeight: constraints.maxHeight,
                          ),
                          child: Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(
                                maxWidth: _maxContentWidth,
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  TextScrim(
                                    child: AccentBar(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: const [
                                          TwoToneTitle(
                                            lead: 'e',
                                            accent: 'Permit',
                                            accentColor: AppColors.brandRed,
                                          ),
                                          SizedBox(height: AppSpacing.xs),
                                          Text(
                                            "A Safer Workplace Through Digital Permitting",
                                            style: AppTextStyles.authSubtitle,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),

                                  const SizedBox(height: AppSpacing.xxl),

                                  LoginForm(
                                    formKey: _formKey,
                                    badgeController: _badgeController,
                                    passwordController: _passwordController,
                                    isLoading: login.isLoading,
                                    errorMessage: _messageToShow(login, session),
                                    onSubmit: _submit,
                                    onForgotPassword: _showForgotPassword,
                                  ),

                                  const SizedBox(height: AppSpacing.xxl),

                                  const IconDivider(
                                    icon: Icons.verified_user_outlined,
                                  ),

                                  const SizedBox(height: AppSpacing.sm),

                                  const Text(
                                    'Together for a Safe Workplace',
                                    style: AppTextStyles.tagline,
                                    textAlign: TextAlign.center,
                                  ),

                                  const SizedBox(height: AppSpacing.md),

                                  const AppFooter(),

                                  const SizedBox(height: AppSpacing.md),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}