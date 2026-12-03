import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'data/in_memory_home_repository.dart';
import 'domain/home_repository.dart';
import 'domain/home_summary.dart';

final homeRepositoryProvider = Provider<HomeRepository>(
  (ref) => const InMemoryHomeRepository(),
);

final homeSummaryProvider = FutureProvider<HomeSummary>(
  (ref) => ref.watch(homeRepositoryProvider).fetchSummary(),
  // A tela já oferece "Tentar novamente", então o erro aparece de imediato.
  retry: (_, _) => null,
);
