import 'package:flutter/widgets.dart';

import '../../../../core/widgets/pace_wordmark.dart';
import '../login_state.dart';
import 'google_login_section.dart';
import 'login_form.dart';
import 'login_welcome_card.dart';

class LoginContent extends StatelessWidget {
  const LoginContent({
    super.key,
    required this.state,
    required this.onSignIn,
    required this.onGoogleSignIn,
    required this.onForgotPassword,
  });

  final LoginState state;
  final void Function(String email, String password) onSignIn;
  final VoidCallback onGoogleSignIn;
  final ValueChanged<String> onForgotPassword;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 28, 20, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 28,
          children: [
            const Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 22,
              children: [PaceWordmark(), LoginWelcomeCard()],
            ),
            LoginForm(
              state: state,
              onSignIn: onSignIn,
              onForgotPassword: onForgotPassword,
            ),
            GoogleLoginSection(state: state, onPressed: onGoogleSignIn),
          ],
        ),
      ),
    );
  }
}
