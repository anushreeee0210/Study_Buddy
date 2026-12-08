import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import '../../core/validation/form_validators.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/password_field.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_spacing.dart';
import '../../routes/app_routes.dart';
class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});
  @override State<SignupScreen> createState() => _SignupScreenState();
}
class _SignupScreenState extends State<SignupScreen> {
  final key = GlobalKey<FormState>();
  final name = TextEditingController(), email = TextEditingController();
  final phone = TextEditingController(),
      password = TextEditingController();
  final confirm = TextEditingController();
  Future<void> _submit() async{
    try{
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: email.text.trim(), password: password.text.trim());
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Signup Suv=ccessfull')));
      Navigator.pushNamed(context, AppRoutes.login);
    }
    catch(e){}
  }
  bool terms = false;

  @override
  void dispose() {
    name.dispose();
    email.dispose();
    phone.dispose();
    password.dispose();
    confirm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Form(
            key: key,
            child: Column(crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Create account', style: AppTextStyles.title),
                const SizedBox(height: 8),
                const Text('Fill in the details below.',
                    style: AppTextStyles.body),
                const SizedBox(height: 24),
                AppTextField(label: 'Full name', hint: 'Your name',
                    controller: name,
                    validator: (v) => FormValidators.required(v, 'Name')),
                const SizedBox(height: 16),
                AppTextField(label: 'Email', hint: 'you@example.com',
                    controller: email, validator: FormValidators.email),
                const SizedBox(height: 16),
                AppTextField(label: 'Phone',
                    hint: 'Enter phone number',
                    controller: phone,
                    keyboardType: TextInputType.phone,
                    validator: (v) => FormValidators.required(v, 'Phone')),
                const SizedBox(height: 16),
                PasswordField(label: 'Password', hint: 'Minimum 8 characters',
                    controller: password, validator: FormValidators.password),
                const SizedBox(height: 16),
                PasswordField(
                    label: 'Confirm password', hint: 'Repeat password',
                    controller: confirm,
                    validator: (v) =>
                        FormValidators.confirmPassword(v, password.text)),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  value: terms,
                  onChanged: (v) => setState(() => terms = v ?? false),
                  title: const Text('I agree to the Terms & Conditions'),
                  controlAffinity: ListTileControlAffinity.leading,
                ),
                const SizedBox(height: 10),
                AppButton(text: 'Create account', onPressed: _submit),
              ],
            ),
          ),
        ),
      ),
    );
  }
}