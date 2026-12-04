import 'package:flutter/widgets.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/auth_failure.dart';
import '../login_state.dart';

class LoginFeedback extends StatelessWidget {
  const LoginFeedback({super.key, required this.state});

  final LoginState state;

  @override
  Widget build(BuildContext context) {
    return switch (state) {
      LoginIdle() || LoginSubmitting() => const SizedBox.shrink(),
      LoginFailed(:final failure) => _Message(
        _failureMessage(failure),
        color: AppColors.error,
      ),
      LoginPasswordResetSent() => const _Message(
        'Se houver uma conta com este e-mail, você receberá um link para '
        'criar uma nova senha.',
        color: AppColors.accent,
      ),
    };
  }

  String _failureMessage(AuthFailure failure) => switch (failure) {
    AuthFailure.invalidCredentials => 'E-mail ou senha incorretos.',
    AuthFailure.invalidEmail => 'Informe um e-mail válido.',
    AuthFailure.userDisabled => 'Esta conta foi desativada.',
    AuthFailure.tooManyRequests =>
      'Muitas tentativas. Aguarde um pouco e tente de novo.',
    AuthFailure.network => 'Sem conexão. Verifique sua internet.',
    AuthFailure.unknown => 'Algo deu errado. Tente novamente.',
  };
}

class _Message extends StatelessWidget {
  const _Message(this.text, {required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Semantics(
        liveRegion: true,
        child: Text(text, style: AppTextStyles.body.copyWith(color: color)),
      ),
    );
  }
}
