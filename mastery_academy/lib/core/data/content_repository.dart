import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/catalog.dart';
import '../models/course.dart';
import '../models/level.dart';

/// Reads bundled content. Server refresh and downloads come in a later phase.
class ContentRepository {
  Future<Catalog> loadCatalog() async {
    final raw = await rootBundle.loadString('assets/content/catalog.json');
    return Catalog.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  /// Level of every lesson, keyed `courseId|lessonId`.
  Future<Map<String, Level>> loadLevels() async {
    final raw = await rootBundle.loadString('assets/content/levels.json');
    final map = jsonDecode(raw) as Map<String, dynamic>;
    return {for (final e in map.entries) e.key: Level.fromTier((e.value as num).toInt())};
  }

  /// One course file at a time, so the web build never loads all 21 MB.
  Future<Course> loadCourse(String id) async {
    final raw = await rootBundle.loadString('assets/content/course-$id.json');
    return Course.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }
}

final contentRepositoryProvider = Provider<ContentRepository>((ref) => ContentRepository());

final catalogProvider = FutureProvider<Catalog>((ref) => ref.watch(contentRepositoryProvider).loadCatalog());

/// Catalog row for a course id (title, free flag, tint, …).
final courseSummaryProvider = Provider.family<CourseSummary?, String>((ref, courseId) {
  final catalog = ref.watch(catalogProvider).value;
  if (catalog == null) return null;
  for (final c in catalog.courses) {
    if (c.id == courseId) return c;
  }
  return null;
});

final courseProvider =
    FutureProvider.family<Course, String>((ref, id) => ref.watch(contentRepositoryProvider).loadCourse(id));

final levelsProvider = FutureProvider<Map<String, Level>>((ref) => ref.watch(contentRepositoryProvider).loadLevels());
