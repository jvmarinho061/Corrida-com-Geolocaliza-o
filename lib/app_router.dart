import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'features/auth/auth_providers.dart';
import 'features/auth/domain/auth_user.dart';
import 'features/auth/presentation/login_page.dart';
import 'features/home/presentation/home_page.dart';

abstract final class AppRoutes {
  static const home = '/';
  static const login = '/login';
  static const loading = '/carregando';
}

final appRouterProvider = Provider<GoRouter>((ref) {
  final session = ValueNotifier<AsyncValue<AuthUser?>>(const AsyncLoading());
  ref.listen(
    authSessionProvider,
    (_, next) => session.value = next,
    fireImmediately: true,
  );

  final router = GoRouter(
    refreshListenable: session,
    redirect: (_, state) =>
        redirectForSession(session.value, state.matchedLocation),
    routes: [
      GoRoute(path: AppRoutes.home, builder: (_, _) => const HomePage()),
      GoRoute(path: AppRoutes.login, builder: (_, _) => const LoginPage()),
      GoRoute(
        path: AppRoutes.loading,
        builder: (_, _) =>
            const Scaffold(body: Center(child: CircularProgressIndicator())),
      ),
    ],
  );
  ref.onDispose(() {
    router.dispose();
    session.dispose();
  });

  return router;
});

String? redirectForSession(AsyncValue<AuthUser?> session, String location) {
  if (!session.hasValue && !session.hasError) return AppRoutes.loading;
  if (session.value == null) return AppRoutes.login;

  return switch (location) {
    AppRoutes.login || AppRoutes.loading => AppRoutes.home,
    _ => null,
  };
}
