import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/app_button.dart';
import '../../routes/app_routes.dart';
class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 42,
                backgroundColor: AppColors.success,
                child: Icon(Icons.check, size: 48, color: Colors.white),
              ),
              const SizedBox(height: 24),
              const Text('Success!', style: AppTextStyles.title),
              const SizedBox(height: 8),
              const Text('Your authentication action was completed.',
                  textAlign: TextAlign.center, style: AppTextStyles.body),
              const SizedBox(height: 28),
              AppButton(text: 'Back to login',
                  onPressed: () => Navigator.pushNamedAndRemoveUntil(
                      context, AppRoutes.login, (route) => false)),
            ],
          ),
        ),
      ),
    );
  }
}