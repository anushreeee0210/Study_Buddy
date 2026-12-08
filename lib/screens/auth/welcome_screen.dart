import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/app_button.dart';
import '../../routes/app_routes.dart';
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.lock_outline, size: 80, color: AppColors.primary),
              const SizedBox(height: 24),
              const Text('Welcome Anushree Pandey', style: AppTextStyles.title),
              const SizedBox(height: 10),
              const Text('Secure access to your account.',
                  textAlign: TextAlign.center, style: AppTextStyles.body),
              const SizedBox(height: 32),
              AppButton(text: 'Login',
                  onPressed: () => Navigator.pushNamed(context, AppRoutes.login)),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () => Navigator.pushNamed(context, AppRoutes.signup),
                child: const Text('Create account'),
              ),
            ],

          ),
        ),
      ),
    );
  }
}