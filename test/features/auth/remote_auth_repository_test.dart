import 'package:flutter_test/flutter_test.dart';
import 'package:project/features/auth/data/auth_data_source.dart';
import 'package:project/features/auth/data/auth_user_dto.dart';
import 'package:project/features/auth/data/remote_auth_repository.dart';
import 'package:project/features/auth/domain/auth_failure.dart';

class _FakeAuthDataSource implements AuthDataSource {
  _FakeAuthDataSource([this.error]);

  final Exception? error;

  Future<void> _answer() async {
    if (error case final error?) throw error;
  }

  @override
  Stream<AuthUserDto?> authStateChanges() => Stream.fromIterable(const [
    null,
    AuthUserDto(uid: '1', email: 'ana@exemplo.com', displayName: 'Ana'),
  ]);

  @override
  Future<void> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) => _answer();

  @override
  Future<void> signInWithGoogle() => _answer();

  @override
  Future<void> sendPasswordResetEmail(String email) => _answer();
}

void main() {
  RemoteAuthRepository failingWith(String code) =>
      RemoteAuthRepository(_FakeAuthDataSource(AuthDataSourceException(code)));

  Future<void> signIn(RemoteAuthRepository repository) =>
      repository.signInWithEmail(email: 'ana@exemplo.com', password: '123');

  test('converte o usuário da sessão para o domínio', () async {
    final users = await RemoteAuthRepository(_FakeAuthDataSource())
        .watchUser()
        .toList();

    expect(users.first, isNull);
    expect(users.last?.id, '1');
    expect(users.last?.email, 'ana@exemplo.com');
    expect(users.last?.name, 'Ana');
  });

  for (final (code, failure) in [
    ('invalid-credential', AuthFailure.invalidCredentials),
    ('wrong-password', AuthFailure.invalidCredentials),
    ('user-not-found', AuthFailure.invalidCredentials),
    ('invalid-email', AuthFailure.invalidEmail),
    ('user-disabled', AuthFailure.userDisabled),
    ('too-many-requests', AuthFailure.tooManyRequests),
    ('network-request-failed', AuthFailure.network),
    ('internal-error', AuthFailure.unknown),
  ]) {
    test('converte o código $code', () {
      expect(signIn(failingWith(code)), throwsA(failure));
    });
  }

  test('trata exceções inesperadas como falha desconhecida', () {
    final repository = RemoteAuthRepository(_FakeAuthDataSource(Exception()));

    expect(signIn(repository), throwsA(AuthFailure.unknown));
  });

  test('não trata o cancelamento do Google como falha', () {
    final repository = failingWith(AuthDataSourceException.canceled);

    expect(repository.signInWithGoogle(), completes);
  });

  test('não revela se o e-mail da redefinição tem conta', () {
    final repository = failingWith('user-not-found');

    expect(repository.sendPasswordReset('ana@exemplo.com'), completes);
  });
}
