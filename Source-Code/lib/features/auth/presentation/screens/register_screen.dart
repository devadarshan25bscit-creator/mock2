import 'package:flutter/material.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/utils/validators.dart';
import '../../../../shared/widgets/widgets.dart';
import '../controllers/auth_controller.dart';
import '../widgets/auth_error_banner.dart';

/// Account registration screen with full validation, password visibility,
/// inline error feedback, and smooth transition to the workspace.
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({
    required this.authController,
    super.key,
  });

  final AuthController authController;

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final success = await widget.authController.register(
      fullName: _nameController.text,
      email: _emailController.text,
      password: _passwordController.text,
    );

    if (!mounted || !success) return;
    Navigator.of(context).pushNamedAndRemoveUntil(
      AppRoutes.home,
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppScaffold(
      title: AppStrings.registerTitle,
      body: Center(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const FormlyBrandHeader(
                  logoSize: 56,
                  tagline: AppStrings.registerSubtitle,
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
                            if (error != null) ...[
                              AuthErrorBanner(message: error),
                              const SizedBox(height: AppSpacing.md),
                            ],
                            AppTextField(
                              controller: _nameController,
                              label: AppStrings.fullNameLabel,
                              hint: AppStrings.fullNameHint,
                              prefixIcon: const Icon(Icons.person_outline_rounded),
                              textCapitalization: TextCapitalization.words,
                              textInputAction: TextInputAction.next,
                              onChanged: (_) =>
                                  widget.authController.clearError(),
                              validator: (value) => Validators.compose(value, [
                                (v) => Validators.required(
                                      v,
                                      fieldName: 'Full name',
                                    ),
                                (v) => Validators.minLength(
                                      v,
                                      2,
                                      fieldName: 'Full name',
                                    ),
                              ]),
                            ),
                            const SizedBox(height: AppSpacing.md),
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
                              textInputAction: TextInputAction.next,
                              onChanged: (_) =>
                                  widget.authController.clearError(),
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
                            const SizedBox(height: AppSpacing.md),
                            AppTextField(
                              controller: _confirmPasswordController,
                              label: AppStrings.confirmPasswordLabel,
                              hint: AppStrings.confirmPasswordHint,
                              prefixIcon: const Icon(Icons.lock_reset_rounded),
                              obscureText: _obscureConfirmPassword,
                              textInputAction: TextInputAction.done,
                              onFieldSubmitted: (_) => _submit(),
                              suffixIcon: IconButton(
                                tooltip: _obscureConfirmPassword
                                    ? 'Show confirm password'
                                    : 'Hide confirm password',
                                icon: Icon(
                                  _obscureConfirmPassword
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                ),
                                onPressed: () => setState(
                                  () => _obscureConfirmPassword =
                                      !_obscureConfirmPassword,
                                ),
                              ),
                              validator: (value) {
                                final req = Validators.required(
                                  value,
                                  fieldName: 'Confirm password',
                                );
                                if (req != null) return req;
                                if (value != _passwordController.text) {
                                  return 'Passwords do not match.';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            AppButton(
                              label: AppStrings.createAccount,
                              icon: Icons.person_add_alt_1_rounded,
                              isLoading: isLoading,
                              isExpanded: true,
                              onPressed: _submit,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      AppStrings.hasAccountPrompt,
                      style: theme.textTheme.bodyMedium,
                    ),
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text(AppStrings.signIn),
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
