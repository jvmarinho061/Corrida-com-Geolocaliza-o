import '../domain/auth_user.dart';
//TODO
// Espelha os campos usados do user do Firebase Auth.
class AuthUserDto {
  const AuthUserDto({required this.uid, this.email, this.displayName});

  final String uid;
  final String? email;
  final String? displayName;

  AuthUser toDomain() => AuthUser(id: uid, email: email, name: displayName);
}
