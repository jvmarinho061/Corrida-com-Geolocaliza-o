import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../login_state.dart';
import '../login_validators.dart';
import 'login_button.dart';
import 'login_feedback.dart';
import 'login_text_field.dart';
import 'password_field.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({
    super.key,
    required this.state,
    required this.onSignIn,
    required this.onForgotPassword,
  });

  final LoginState state;
  final void Function(String email, String password) onSignIn;
  final ValueChanged<String> onForgotPassword;

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailKey = GlobalKey<FormFieldState<String>>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  String get _email => _emailController.text.trim();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _signIn() {
    if (_formKey.currentState!.validate()) {
      widget.onSignIn(_email, _passwordController.text);
    }
  }

  void _resetPassword() {
    if (_emailKey.currentState!.validate()) widget.onForgotPassword(_email);
  }

  @override
  Widget build(BuildContext context) {
    final isSubmitting = widget.state is LoginSubmitting;

    return Form(
      key: _formKey,
      child: AutofillGroup(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LoginTextField(
              fieldKey: _emailKey,
              label: 'E-mail',
              hint: 'voce@exemplo.com',
              controller: _emailController,
              validator: LoginValidators.email,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.email],
            ),
            const SizedBox(height: 16),
            PasswordField(
              controller: _passwordController,
              onSubmitted: _signIn,
            ),
            const SizedBox(height: 2),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: isSubmitting ? null : _resetPassword,
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: const Size(0, 48),
                ),
                child: const Text(
                  'Esqueceu a senha?',
                  style: AppTextStyles.link,
                ),
              ),
            ),
            const SizedBox(height: 6),
            LoginFeedback(state: widget.state),
            LoginButton.primary(
              label: 'Entrar',
              isLoading: widget.state.isRunning(LoginAction.email),
              onPressed: isSubmitting ? null : _signIn,
            ),
          ],
        ),
      ),
    );
  }
}
