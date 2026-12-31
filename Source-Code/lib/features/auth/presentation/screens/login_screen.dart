import 'package:flutter/material.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/utils/validators.dart';
import '../../../../shared/widgets/widgets.dart';
import '../controllers/auth_controller.dart';
import '../widgets/auth_error_banner.dart';

/// Professional, trustworthy sign-in screen anchored by the Formly identity.
class LoginScreen extends StatefulWidget {
  const LoginScreen({
    required this.authController,
    super.key,
  });

  final AuthController authController;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final success = await widget.authController.signIn(
      email: _emailController.text,
      password: _passwordController.text,
    );

    if (!mounted || !success) return;
    Navigator.of(context).pushReplacementNamed(AppRoutes.home);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppScaffold(
      body: Center(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const FormlyBrandHeader(
                  logoSize: 64,
                  tagline: AppStrings.signInSubtitle,
                ),
                const SizedBox(height: AppSpacing.lg),
                AppCard(
                  elevated: true,
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: ListenableBuilder(
                    listenable: widget.authController,
                    builder: (context, _) {
                      final isLoading = widget.authController.isLoading;
                      final error = widget.authController.errorMessage;

                      return Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              AppStrings.signInTitle,
                              style: theme.textTheme.headlineSmall,
                            ),
                            const SizedBox(height: AppSpacing.md),
                            if (error != null) ...[
                              AuthErrorBanner(message: error),
                              const SizedBox(height: AppSpacing.md),
                            ],
                            AppTextField(
                              controller: _emailController,
                              label: AppStrings.emailLabel,
                              hint: AppStrings.emailHint,
                              prefixIcon: const Icon(Icons.mail_outline_rounded),
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.next,
                              onChanged: (_) =>
                                  widget.authController.clearError(),
                              validator: Validators.email,
                            ),
                            const SizedBox(height: AppSpacing.md),
                            AppTextField(
                              controller: _passwordController,
                              label: AppStrings.passwordLabel,
                              hint: AppStrings.passwordHint,
                              prefixIcon: const Icon(Icons.lock_outline_rounded),
                              obscureText: _obscurePassword,
                              textInputAction: TextInputAction.done,
                              onChanged: (_) =>
                                  widget.authController.clearError(),
                              onFieldSubmitted: (_) => _submit(),
                              suffixIcon: IconButton(
                                tooltip: _obscurePassword
                                    ? 'Show password'
                                    : 'Hide password',
                                icon: Icon(
                                  _obscurePassword
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                ),
                                onPressed: () => setState(
                                  () => _obscurePassword = !_obscurePassword,
                                ),
                              ),
                              validator: (value) => Validators.compose(value, [
                                (v) => Validators.required(
                                      v,
                                      fieldName: 'Password',
                                    ),
                                (v) => Validators.minLength(
                                      v,
                                      6,
                                      fieldName: 'Password',
                                    ),
                              ]),
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            AppButton(
                              label: AppStrings.signIn,
                              icon: Icons.login_rounded,
                              isLoading: isLoading,
                              isExpanded: true,
                              onPressed: _submit,
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            AppButton(
                              label: AppStrings.continueAsGuest,
                              icon: Icons.explore_outlined,
                              variant: AppButtonVariant.outlined,
                              isExpanded: true,
                              onPressed: isLoading
                                  ? null
                                  : () => Navigator.of(context)
                                      .pushNamed(AppRoutes.guestAccess),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      AppStrings.noAccountPrompt,
                      style: theme.textTheme.bodyMedium,
                    ),
                    TextButton(
                      onPressed: () =>
                          Navigator.of(context).pushNamed(AppRoutes.register),
                      child: const Text(AppStrings.createAccount),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xs),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.verified_user_rounded,
                      size: 16,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Flexible(
                      child: Text(
                        AppStrings.trustNote,
                        style: theme.textTheme.bodySmall,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
