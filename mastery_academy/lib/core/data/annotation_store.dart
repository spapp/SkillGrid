import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/course.dart';
import 'preferences.dart';

/// A highlight and/or note on one block of a lesson. Port of ios/.../Core/Reading/AnnotationStore.swift.
class Annotation {
  const Annotation({
    required this.courseId,
    required this.lessonId,
    required this.blockIndex,
    required this.excerpt,
    this.note = '',
    this.highlighted = false,
    required this.updatedAt,
  });

  final String courseId;
  final String lessonId;
  final int blockIndex;
  final String excerpt;
  final String note;
  final bool highlighted;
  final DateTime updatedAt;

  String get key => Annotation.keyFor(courseId, lessonId, blockIndex);
  bool get isEmpty => !highlighted && note.isEmpty;

  static String keyFor(String courseId, String lessonId, int blockIndex) => '$courseId|$lessonId|$blockIndex';

  Annotation copyWith({String? note, bool? highlighted, DateTime? updatedAt}) => Annotation(
        courseId: courseId,
        lessonId: lessonId,
        blockIndex: blockIndex,
        excerpt: excerpt,
        note: note ?? this.note,
        highlighted: highlighted ?? this.highlighted,
        updatedAt: updatedAt ?? this.updatedAt,
      );

  Map<String, dynamic> toJson() => {
        'courseId': courseId,
        'lessonId': lessonId,
        'blockIndex': blockIndex,
        'excerpt': excerpt,
        'note': note,
        'highlighted': highlighted,
        'updatedAt': updatedAt.toIso8601String(),
      };

  factory Annotation.fromJson(Map<String, dynamic> j) => Annotation(
        courseId: j['courseId'] as String,
        lessonId: j['lessonId'] as String,
        blockIndex: j['blockIndex'] as int,
        excerpt: j['excerpt'] as String? ?? '',
        note: j['note'] as String? ?? '',
        highlighted: j['highlighted'] as bool? ?? false,
        updatedAt: DateTime.tryParse(j['updatedAt'] as String? ?? '') ?? DateTime.now(),
      );
}

/// Highlights and notes, kept on this device only.
class AnnotationStore extends Notifier<Map<String, Annotation>> {
  static const _key = 'reading.annotations.v1';

  @override
  Map<String, Annotation> build() {
    final raw = ref.read(sharedPreferencesProvider).getString(_key);
    if (raw == null) return const {};
    try {
      final list = (jsonDecode(raw) as List).map((e) => Annotation.fromJson(e as Map<String, dynamic>));
      return {for (final a in list) a.key: a};
    } catch (_) {
      return const {};
    }
  }

  void toggleHighlight(String courseId, String lessonId, int blockIndex, Block block) {
    final current = _current(courseId, lessonId, blockIndex, block);
    _put(current.copyWith(highlighted: !current.highlighted, updatedAt: DateTime.now()));
  }

  void setNote(String courseId, String lessonId, int blockIndex, Block block, String note) {
    final current = _current(courseId, lessonId, blockIndex, block);
    _put(current.copyWith(note: note.trim(), updatedAt: DateTime.now()));
  }

  void remove(Annotation a) => _save({...state}..remove(a.key));

  void resetAll() => _save(const {});

  Annotation _current(String courseId, String lessonId, int blockIndex, Block block) =>
      state[Annotation.keyFor(courseId, lessonId, blockIndex)] ??
      Annotation(courseId: courseId, lessonId: lessonId, blockIndex: blockIndex, excerpt: block.excerpt, updatedAt: DateTime.now());

  void _put(Annotation a) {
    final next = {...state};
    if (a.isEmpty) {
      next.remove(a.key);
    } else {
      next[a.key] = a;
    }
    _save(next);
  }

  void _save(Map<String, Annotation> next) {
    state = next;
    ref.read(sharedPreferencesProvider).setString(_key, jsonEncode(next.values.map((a) => a.toJson()).toList()));
  }
}

final annotationProvider = NotifierProvider<AnnotationStore, Map<String, Annotation>>(AnnotationStore.new);

extension AnnotationQueries on Map<String, Annotation> {
  Annotation? at(String courseId, String lessonId, int blockIndex) => this[Annotation.keyFor(courseId, lessonId, blockIndex)];

  /// Newest first.
  List<Annotation> forCourse(String courseId) =>
      values.where((a) => a.courseId == courseId).toList()..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));

  int countFor(String courseId) => values.where((a) => a.courseId == courseId).length;

  /// Highlights and notes grouped by lesson in course order.
  String markdown(Course course) {
    final items = forCourse(course.id);
    final out = StringBuffer('# ${course.title}: highlights and notes\n');
    for (final lesson in course.allLessons) {
      final mine = items.where((a) => a.lessonId == lesson.id).toList()..sort((a, b) => a.blockIndex.compareTo(b.blockIndex));
      if (mine.isEmpty) continue;
      out.write('\n## ${lesson.title}\n');
      for (final a in mine) {
        out.write('\n> ${a.excerpt.replaceAll('\n', '\n> ')}\n');
        if (a.note.isNotEmpty) out.write('\n${a.note}\n');
      }
    }
    return out.toString();
  }
}

extension BlockAnnotation on Block {
  bool get isAnnotatable => switch (this) {
        HeadingBlock() || TextBlock() || CodeBlock() || ListBlock() || CalloutBlock() || TableBlock() => true,
        _ => false,
      };

  /// Plain text of the block, cut to 240 characters.
  String get excerpt {
    final text = switch (this) {
      HeadingBlock(:final text) => text,
      TextBlock(:final text) => text,
      CodeBlock(:final code) => code,
      ListBlock(:final items) => items.join('\n'),
      CalloutBlock(:final title, :final text) => [if (title.isNotEmpty) title, text].join('\n'),
      TableBlock(:final headers, :final rows) => [headers.join(' | '), ...rows.map((r) => r.join(' | '))].join('\n'),
      _ => '',
    };
    final plain = this is CodeBlock ? text.trim() : _stripMarkdown(text).trim();
    return plain.length > 240 ? '${plain.substring(0, 240)}…' : plain;
  }
}

String _stripMarkdown(String s) => s
    .replaceAllMapped(RegExp(r'\[([^\]]+)\]\([^)]+\)'), (m) => m[1]!)
    .replaceAll('**', '')
    .replaceAll('`', '');
