import 'package:flutter/material.dart';
import '../../core/validation/form_validators.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_spacing.dart';
import '../../routes/app_routes.dart';
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});
  @override State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}
class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final key = GlobalKey<FormState>();
  final email = TextEditingController();
  @override
  void dispose() { email.dispose(); super.dispose(); }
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
              const Text('Forgot password?', style: AppTextStyles.title),
              const SizedBox(height: 8),
              const Text('Enter your email to receive a verification code.',
                  style: AppTextStyles.body),
              const SizedBox(height: 28),
              AppTextField(label: 'Email', hint: 'you@example.com',
                  controller: email, validator: FormValidators.email),
              const SizedBox(height: 24),
              AppButton(text: 'Send OTP', onPressed: () {
                if (key.currentState!.validate()) {
                  Navigator.pushNamed(context, AppRoutes.otp);
                }
              }),
            ],
          ),
        ),
      ),
    );
  }
}