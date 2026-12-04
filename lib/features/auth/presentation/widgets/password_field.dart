import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_icon.dart';
import '../login_validators.dart';
import 'login_text_field.dart';

class PasswordField extends StatefulWidget {
  const PasswordField({
    super.key,
    required this.controller,
    required this.onSubmitted,
  });

  final TextEditingController controller;
  final VoidCallback onSubmitted;

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool _isVisible = false;

  void _toggleVisibility() => setState(() => _isVisible = !_isVisible);

  @override
  Widget build(BuildContext context) {
    return LoginTextField(
      label: 'Senha',
      hint: 'Digite sua senha',
      controller: widget.controller,
      validator: LoginValidators.password,
      textInputAction: TextInputAction.done,
      autofillHints: const [AutofillHints.password],
      obscureText: !_isVisible,
      onSubmitted: widget.onSubmitted,
      suffixIcon: IconButton(
        onPressed: _toggleVisibility,
        tooltip: _isVisible ? 'Ocultar senha' : 'Mostrar senha',
        icon: AppIcon(
          AppIcons.eye,
          color: _isVisible ? AppColors.accent : null,
        ),
      ),
    );
  }
}
