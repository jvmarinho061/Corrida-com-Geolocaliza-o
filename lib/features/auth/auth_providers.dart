import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'data/in_memory_auth_data_source.dart';
import 'data/remote_auth_repository.dart';
import 'domain/auth_repository.dart';
import 'domain/auth_user.dart';

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => RemoteAuthRepository(InMemoryAuthDataSource()),
);

final authSessionProvider = StreamProvider<AuthUser?>(
  (ref) => ref.watch(authRepositoryProvider).watchUser(),
  retry: (_, _) => null,
);
