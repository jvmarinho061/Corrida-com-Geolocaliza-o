import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../auth_providers.dart';
import '../domain/auth_failure.dart';
import '../domain/auth_repository.dart';
import 'login_state.dart';

final loginStoreProvider = NotifierProvider.autoDispose<LoginStore, LoginState>(
  LoginStore.new,
);

class LoginStore extends Notifier<LoginState> {
  @override
  LoginState build() => const LoginIdle();

  Future<void> signInWithEmail(String email, String password) => _submit(
    LoginAction.email,
    (repository) =>
        repository.signInWithEmail(email: email, password: password),
  );

  Future<void> signInWithGoogle() => _submit(
    LoginAction.google,
    (repository) => repository.signInWithGoogle(),
  );

  Future<void> sendPasswordReset(String email) => _submit(
    LoginAction.passwordReset,
    (repository) => repository.sendPasswordReset(email),
    onSuccess: const LoginPasswordResetSent(),
  );

  Future<void> _submit(
    LoginAction action,
    Future<void> Function(AuthRepository repository) operation, {
    LoginState onSuccess = const LoginIdle(),
  }) async {
    if (state is LoginSubmitting) return;
    state = LoginSubmitting(action);

    LoginState result;
    try {
      await operation(ref.read(authRepositoryProvider));
      result = onSuccess;
    } on AuthFailure catch (failure) {
      result = LoginFailed(failure);
    }
    if (ref.mounted) state = result;
  }
}
