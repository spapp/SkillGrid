/// Mirrors ios/.../Core/Models/ProgressModels.swift. One syncable fact per (course, kind, item).
enum ProgressKind { lesson, quiz, card, bookmark }

class ProgressRecord {
  const ProgressRecord({
    required this.courseId,
    required this.kind,
    required this.itemId,
    required this.done,
    required this.updatedAt,
    this.score,
    this.total,
    this.dirty = false,
  });

  final String courseId;
  final ProgressKind kind;
  final String itemId;
  final bool done;
  final int? score;
  final int? total;
  final DateTime updatedAt;

  /// Changed on this device and not yet accepted by the server. Never sent on the wire.
  final bool dirty;

  ProgressRecord copyWith({bool? dirty}) => ProgressRecord(
        courseId: courseId,
        kind: kind,
        itemId: itemId,
        done: done,
        score: score,
        total: total,
        updatedAt: updatedAt,
        dirty: dirty ?? this.dirty,
      );

  /// What travels to the server: no local flags.
  Map<String, dynamic> toWire() => {
        'courseId': courseId,
        'kind': kind.name,
        'itemId': itemId,
        'done': done,
        'score': score,
        'total': total,
        'updatedAt': updatedAt.toUtc().toIso8601String(),
      };

  String get key => keyOf(courseId, kind, itemId);

  static String keyOf(String courseId, ProgressKind kind, String itemId) => '$courseId|${kind.name}|$itemId';

  Map<String, dynamic> toJson() => {
        'courseId': courseId,
        'kind': kind.name,
        'itemId': itemId,
        'done': done,
        'score': score,
        'total': total,
        'updatedAt': updatedAt.toUtc().toIso8601String(),
        'dirty': dirty,
      };

  factory ProgressRecord.fromJson(Map<String, dynamic> j) => ProgressRecord(
        courseId: j['courseId'] as String,
        kind: ProgressKind.values.byName(j['kind'] as String),
        itemId: j['itemId'] as String,
        done: j['done'] as bool,
        score: (j['score'] as num?)?.toInt(),
        total: (j['total'] as num?)?.toInt(),
        updatedAt: DateTime.parse(j['updatedAt'] as String),
        dirty: j['dirty'] as bool? ?? false,
      );
}

class ProgressState {
  const ProgressState({
    this.records = const {},
    this.activeDays = const {},
    this.lastCourseId,
    this.lastLessonId,
    this.cursors = const {},
  });

  final Map<String, ProgressRecord> records;

  /// Server cursor of the last successful pull, per signed-in user id.
  final Map<String, int> cursors;

  /// Local days (yyyy-MM-dd) on which something was completed.
  final Set<String> activeDays;
  final String? lastCourseId;
  final String? lastLessonId;

  bool isDone(String courseId, ProgressKind kind, String itemId) =>
      records[ProgressRecord.keyOf(courseId, kind, itemId)]?.done ?? false;

  bool isLessonDone(String courseId, String lessonId) => isDone(courseId, ProgressKind.lesson, lessonId);
  bool isCardKnown(String courseId, String questionId) => isDone(courseId, ProgressKind.card, questionId);
  ProgressRecord? quizResult(String courseId, String itemId) => records[ProgressRecord.keyOf(courseId, ProgressKind.quiz, itemId)];
  bool isBookmarked(String courseId, String lessonId) => isDone(courseId, ProgressKind.bookmark, lessonId);

  int count(String courseId, ProgressKind kind) =>
      records.values.where((r) => r.courseId == courseId && r.kind == kind && r.done).length;

  List<String> bookmarks(String courseId) => [
        for (final r in records.values)
          if (r.courseId == courseId && r.kind == ProgressKind.bookmark && r.done) r.itemId,
      ];

  /// Consecutive active days ending today (or yesterday, so the streak survives until tonight).
  int streak(DateTime now) {
    var day = DateTime(now.year, now.month, now.day);
    if (!activeDays.contains(dayKey(day))) day = day.subtract(const Duration(days: 1));
    var n = 0;
    while (activeDays.contains(dayKey(day))) {
      n++;
      day = DateTime(day.year, day.month, day.day - 1);
    }
    return n;
  }

  static String dayKey(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  ProgressState copyWith({
    Map<String, ProgressRecord>? records,
    Set<String>? activeDays,
    String? lastCourseId,
    String? lastLessonId,
    Map<String, int>? cursors,
  }) =>
      ProgressState(
        records: records ?? this.records,
        activeDays: activeDays ?? this.activeDays,
        lastCourseId: lastCourseId ?? this.lastCourseId,
        lastLessonId: lastLessonId ?? this.lastLessonId,
        cursors: cursors ?? this.cursors,
      );

  List<ProgressRecord> get dirtyRecords => [for (final r in records.values) if (r.dirty) r];
  int cursorFor(String userId) => cursors[userId] ?? 0;

  Map<String, dynamic> toJson() => {
        'records': [for (final r in records.values) r.toJson()],
        'activeDays': activeDays.toList()..sort(),
        'lastCourseId': lastCourseId,
        'lastLessonId': lastLessonId,
        'cursors': cursors,
      };

  factory ProgressState.fromJson(Map<String, dynamic> j) {
    final list = [for (final r in (j['records'] as List? ?? const [])) ProgressRecord.fromJson(r as Map<String, dynamic>)];
    return ProgressState(
      records: {for (final r in list) r.key: r},
      activeDays: {for (final d in (j['activeDays'] as List? ?? const [])) '$d'},
      lastCourseId: j['lastCourseId'] as String?,
      lastLessonId: j['lastLessonId'] as String?,
      cursors: {for (final e in ((j['cursors'] as Map?) ?? const {}).entries) '${e.key}': (e.value as num).toInt()},
    );
  }
}
