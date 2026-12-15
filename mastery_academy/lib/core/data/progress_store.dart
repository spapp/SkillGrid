import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/progress.dart';
import 'preferences.dart';

/// Progress, bookmarks, streak and last-opened lesson. Port of ios/.../Core/Data/ProgressStore.swift.
/// Stored as one JSON string, so the same code works on iOS, Android and web.
class ProgressStore extends Notifier<ProgressState> {
  static const _key = 'progress.v1';

  DateTime Function() now = DateTime.now;

  @override
  ProgressState build() {
    final raw = ref.read(sharedPreferencesProvider).getString(_key);
    if (raw == null) return const ProgressState();
    try {
      return ProgressState.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return const ProgressState();
    }
  }

  void setLessonDone(String courseId, String lessonId, bool done) {
    _set(courseId, ProgressKind.lesson, lessonId, done: done);
    if (done) _markActiveToday();
  }

  void toggleBookmark(String courseId, String lessonId) {
    final on = state.isBookmarked(courseId, lessonId);
    _set(courseId, ProgressKind.bookmark, lessonId, done: !on);
  }

  void setCardKnown(String courseId, String questionId, bool known) {
    _set(courseId, ProgressKind.card, questionId, done: known);
    if (known) _markActiveToday();
  }

  void setQuizResult(String courseId, String itemId, {required int score, required int total}) {
    _set(courseId, ProgressKind.quiz, itemId, done: score == total, score: score, total: total);
    _markActiveToday();
  }

  void setLastOpened(String courseId, String lessonId) {
    _save(state.copyWith(lastCourseId: courseId, lastLessonId: lessonId));
  }

  void resetAll() => _save(const ProgressState());

  // Sync. Port of the sync half of ios/.../Core/Data/ProgressStore.swift.

  /// Clears the dirty flag for records the server accepted, unless they changed again while the request ran.
  void markSynced(List<ProgressRecord> sent) {
    final next = {...state.records};
    for (final item in sent) {
      final cur = next[item.key];
      if (cur != null && cur.updatedAt == item.updatedAt && cur.done == item.done) {
        next[item.key] = cur.copyWith(dirty: false);
      }
    }
    _save(state.copyWith(records: next));
  }

  /// Applies records pulled from the server. A local record wins only when it is strictly newer.
  int merge(List<ProgressRecord> remote, {required int cursor, required String userId}) {
    final next = {...state.records};
    var applied = 0;
    for (final incoming in remote) {
      final local = next[incoming.key];
      if (local != null && local.updatedAt.isAfter(incoming.updatedAt)) continue;
      final clean = incoming.copyWith(dirty: false);
      final changed = local == null || local.done != clean.done || local.score != clean.score || local.total != clean.total || local.updatedAt != clean.updatedAt;
      next[incoming.key] = clean;
      if (changed) applied++;
    }
    _save(state.copyWith(records: next, cursors: {...state.cursors, userId: cursor}));
    return applied;
  }

  /// After signing in as a different user everything local must be pushed again and pulled from zero.
  void prepareForAccount(String userId) {
    if (state.cursors.containsKey(userId)) return;
    _save(state.copyWith(records: {for (final e in state.records.entries) e.key: e.value.copyWith(dirty: true)}));
  }

  void _set(String courseId, ProgressKind kind, String itemId, {required bool done, int? score, int? total}) {
    final r = ProgressRecord(
      courseId: courseId,
      kind: kind,
      itemId: itemId,
      done: done,
      score: score,
      total: total,
      updatedAt: now(),
      dirty: true,
    );
    _save(state.copyWith(records: {...state.records, r.key: r}));
  }

  void _markActiveToday() {
    _save(state.copyWith(activeDays: {...state.activeDays, ProgressState.dayKey(now())}));
  }

  void _save(ProgressState next) {
    state = next;
    ref.read(sharedPreferencesProvider).setString(_key, jsonEncode(next.toJson()));
  }
}

final progressProvider = NotifierProvider<ProgressStore, ProgressState>(ProgressStore.new);
