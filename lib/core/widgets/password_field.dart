import 'package:flutter/material.dart';
import 'app_text_field.dart';
class PasswordField extends StatefulWidget {
  final String label, hint;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  const PasswordField({
    super.key, required this.label, required this.hint,
    required this.controller, this.validator});
  @override
  State<PasswordField> createState() => _PasswordFieldState();
}
class _PasswordFieldState extends State<PasswordField> {
  bool hidden = true;
  @override
  Widget build(BuildContext context) {
    return AppTextField(
      label: widget.label,
      hint: widget.hint,
      controller: widget.controller,
      validator: widget.validator,
      obscureText: hidden,
      suffixIcon: IconButton(
        onPressed: () => setState(() => hidden = !hidden),
        icon: Icon(hidden ? Icons.visibility_off : Icons.visibility),
      ),
    );
  }
}