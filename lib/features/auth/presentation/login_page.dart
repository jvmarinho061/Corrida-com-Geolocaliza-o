import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'login_store.dart';
import 'widgets/login_content.dart';

class LoginPage extends ConsumerWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final store = ref.watch(loginStoreProvider.notifier);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: SafeArea(
          child: LoginContent(
            state: ref.watch(loginStoreProvider),
            onSignIn: store.signInWithEmail,
            onGoogleSignIn: store.signInWithGoogle,
            onForgotPassword: store.sendPasswordReset,
          ),
        ),
      ),
    );
  }
}
