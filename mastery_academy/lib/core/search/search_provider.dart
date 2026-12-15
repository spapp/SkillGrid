import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/content_repository.dart';
import 'search_engine.dart';

/// Builds the index once by loading every course. Takes a moment on first use; later phases
/// can build it ahead of time or in an isolate.
final searchEngineProvider = FutureProvider<SearchEngine>((ref) async {
  final repo = ref.watch(contentRepositoryProvider);
  final catalog = await ref.watch(catalogProvider.future);
  final engine = SearchEngine();
  for (final c in catalog.courses.where((c) => c.isAvailable)) {
    engine.add(await repo.loadCourse(c.id));
  }
  return engine;
});
