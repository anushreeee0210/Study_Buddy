import 'package:flutter/material.dart';
import '../../core/validation/form_validators.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_spacing.dart';
import '../../routes/app_routes.dart';
class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});
  @override State<OtpScreen> createState() => _OtpScreenState();
}
class _OtpScreenState extends State<OtpScreen> {
  final key = GlobalKey<FormState>();
  final otp = TextEditingController();
  @override
  void dispose() { otp.dispose(); super.dispose(); }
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
              const Text('Verify OTP', style: AppTextStyles.title),
              const SizedBox(height: 8),
              const Text('Enter the 6-digit code sent to you.',
                  style: AppTextStyles.body),
              const SizedBox(height: 28),
              AppTextField(label: 'OTP', hint: '123456',
                  controller: otp, keyboardType: TextInputType.number,
                  validator: FormValidators.otp),
              const SizedBox(height: 10),
              TextButton(onPressed: () {}, child: const Text('Resend OTP')),
              const SizedBox(height: 14),
              AppButton(text: 'Verify', onPressed: () {
                if (key.currentState!.validate()) {
                  Navigator.pushNamed(context, AppRoutes.reset);
                }
              }),
            ],
          ),
        ),
      ),
    );
  }
}