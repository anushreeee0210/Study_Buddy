import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../../core/validation/form_validators.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/password_field.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_spacing.dart';
import '../../routes/app_routes.dart';
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override State<LoginScreen> createState() => _LoginScreenState();
}
class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();
  final email = TextEditingController();
  final password = TextEditingController();
  Future<void> _submit() async{
    try{
      await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: email.text.trim(), password: password.text.trim());
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Signup Successfull')));
      Navigator.pushNamed(context, AppRoutes.main);
    }
    catch(e){}
  }
  @override
  void dispose() {
    email.dispose(); password.dispose(); super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Form(
            key: formKey,
            child: Column(crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Login', style: AppTextStyles.title),
                const SizedBox(height: 8),
                const Text('Enter your details to continue.',
                    style: AppTextStyles.body),
                const SizedBox(height: 28),
                AppTextField(label: 'Email', hint: 'you@example.com',
                    controller: email, validator: FormValidators.email),
                const SizedBox(height: 16),
                PasswordField(label: 'Password', hint: 'Enter password',
                    controller: password, validator: FormValidators.password),
                Align(alignment: Alignment.centerRight,
                    child: TextButton(
                        onPressed: () => Navigator.pushNamed(context, AppRoutes.forgot),
                        child: const Text('Forgot password?'))),
                const SizedBox(height: 12),
                AppButton(text: 'Login', onPressed: _submit)

              ],
            ),
          ),
        ),
      ),
    );
  }
}