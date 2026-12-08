import 'package:flutter/material.dart';
import '../../core/validation/form_validators.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/password_field.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_spacing.dart';
import '../../routes/app_routes.dart';
class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});
  @override State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}
class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final key = GlobalKey<FormState>();
  final password = TextEditingController();
  final confirm = TextEditingController();
  @override
  void dispose() { password.dispose(); confirm.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Form(
          key: key,
          child: Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Reset password', style: AppTextStyles.title),
              const SizedBox(height: 8),
              const Text('Create a new password for your account.',
                  style: AppTextStyles.body),
              const SizedBox(height: 28),
              PasswordField(label: 'New password', hint: 'Minimum 8 characters',
                  controller: password, validator: FormValidators.password),
              const SizedBox(height: 16),
              PasswordField(label: 'Confirm password', hint: 'Repeat password',
                  controller: confirm,
                  validator: (v) => FormValidators.confirmPassword(v, password.text)),
              const SizedBox(height: 24),
              AppButton(text: 'Reset password', onPressed: () {
                if (key.currentState!.validate()) {
                  Navigator.pushNamed(context, AppRoutes.success);
                }
              }),
            ],
          ),
        ),
      ),
    );
  }
}