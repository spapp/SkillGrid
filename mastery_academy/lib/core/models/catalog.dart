/// Mirrors ios/.../Core/Models/ContentModels.swift (Catalog, CourseSummary).
class Catalog {
  const Catalog({required this.courses});

  final List<CourseSummary> courses;

  factory Catalog.fromJson(Map<String, dynamic> json) => Catalog(
        courses: [for (final c in json['courses'] as List) CourseSummary.fromJson(c as Map<String, dynamic>)],
      );

  static const freeStudentsGroup = 'Free for students';

  /// Group names with [freeStudentsGroup] first, then first-seen order from the catalog.
  Map<String, List<CourseSummary>> get byGroup {
    final out = <String, List<CourseSummary>>{};
    for (final c in courses) {
      out.putIfAbsent(c.group, () => []).add(c);
    }
    if (out.containsKey(freeStudentsGroup)) {
      final ordered = <String, List<CourseSummary>>{freeStudentsGroup: out[freeStudentsGroup]!};
      for (final e in out.entries) {
        if (e.key != freeStudentsGroup) ordered[e.key] = e.value;
      }
      return ordered;
    }
    return out;
  }
}

class CourseSummary {
  const CourseSummary({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.tint,
    required this.group,
    required this.status,
    required this.version,
    required this.lessonCount,
    required this.questionCount,
    required this.quizCount,
    required this.minutes,
    this.web,
    this.artifactURL,
    this.free = false,
    this.icon = '',
  });

  final String id;
  final String title;
  final String subtitle;
  final String tint;
  final String group;
  final String status;
  final String version;
  final int lessonCount;
  final int questionCount;
  final int quizCount;
  final int minutes;
  final String? web;

  /// External "original course page" link (claude.ai artifact); iOS opens it when [web] is null.
  final String? artifactURL;
  final bool free;

  /// SF Symbol name from the catalog; see `CourseIcon.iconData`.
  final String icon;

  bool get isAvailable => status == 'available';

  factory CourseSummary.fromJson(Map<String, dynamic> j) => CourseSummary(
        id: j['id'] as String,
        title: j['title'] as String,
        subtitle: (j['subtitle'] as String?) ?? '',
        tint: (j['tint'] as String?) ?? '#3B4CCA',
        group: (j['group'] as String?) ?? 'Other',
        status: (j['status'] as String?) ?? 'planned',
        version: (j['version'] as String?) ?? '',
        lessonCount: (j['lessonCount'] as num?)?.toInt() ?? 0,
        questionCount: (j['questionCount'] as num?)?.toInt() ?? 0,
        quizCount: (j['quizCount'] as num?)?.toInt() ?? 0,
        minutes: (j['minutes'] as num?)?.toInt() ?? 0,
        web: j['web'] as String?,
        artifactURL: j['artifactURL'] as String?,
        free: j['free'] as bool? ?? false,
        icon: (j['icon'] as String?) ?? '',
      );
}
