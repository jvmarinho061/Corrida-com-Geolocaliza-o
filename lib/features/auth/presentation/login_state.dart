import '../domain/auth_failure.dart';

enum LoginAction { email, google, passwordReset }

sealed class LoginState {
  const LoginState();

  bool isRunning(LoginAction action) => switch (this) {
    LoginSubmitting(action: final running) => running == action,
    _ => false,
  };
}

class LoginIdle extends LoginState {
  const LoginIdle();
}

class LoginSubmitting extends LoginState {
  const LoginSubmitting(this.action);

  final LoginAction action;
}

class LoginFailed extends LoginState {
  const LoginFailed(this.failure);

  final AuthFailure failure;
}

class LoginPasswordResetSent extends LoginState {
  const LoginPasswordResetSent();
}
