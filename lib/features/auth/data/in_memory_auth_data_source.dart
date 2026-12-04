import 'dart:async';

import 'auth_data_source.dart';
import 'auth_user_dto.dart';

class InMemoryAuthDataSource implements AuthDataSource {
  final _changes = StreamController<AuthUserDto?>.broadcast();
  AuthUserDto? _user;

  @override
  Stream<AuthUserDto?> authStateChanges() => Stream.multi(
    (listener) => listener
      ..add(_user)
      ..addStream(_changes.stream),
  );

  @override
  Future<void> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async => _signIn(AuthUserDto(uid: email, email: email));

  @override
  Future<void> signInWithGoogle() async =>
      _signIn(const AuthUserDto(uid: 'google'));

  @override
  Future<void> sendPasswordResetEmail(String email) async {}

  void _signIn(AuthUserDto user) {
    _user = user;
    _changes.add(user);
  }
}
