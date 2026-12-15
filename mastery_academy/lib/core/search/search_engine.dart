import '../models/course.dart';

enum SearchKind { lesson, question }

class SearchHit {
  const SearchHit({
    required this.kind,
    required this.courseId,
    required this.courseTitle,
    required this.itemId,
    required this.title,
    required this.detail,
  });

  final SearchKind kind;
  final String courseId;
  final String courseTitle;

  /// Lesson id for lessons, question id for questions.
  final String itemId;
  final String title;
  final String detail;
}

class _Entry {
  const _Entry(this.hit, this.title, this.body);
  final SearchHit hit;
  final String title;
  final String body;
}

/// In-memory search. Every word must match; title matches rank first.
/// Port of ios/.../Core/Search/SearchEngine.swift.
class SearchEngine {
  final List<_Entry> _entries = [];

  int get length => _entries.length;

  void add(Course course) {
    for (final m in course.modules) {
      for (final l in m.lessons) {
        _entries.add(_Entry(
          SearchHit(
            kind: SearchKind.lesson,
            courseId: course.id,
            courseTitle: course.title,
            itemId: l.id,
            title: plain(l.title),
            detail: m.title,
          ),
          fold(l.title),
          fold(l.blocks.map(blockText).join(' ')),
        ));
      }
    }
    for (final q in course.questions) {
      _entries.add(_Entry(
        SearchHit(
          kind: SearchKind.question,
          courseId: course.id,
          courseTitle: course.title,
          itemId: q.id,
          title: plain(q.q),
          detail: q.topic,
        ),
        fold(q.q),
        fold('${q.a} ${q.topic}'),
      ));
    }
  }

  List<SearchHit> search(String query, {int limit = 60}) {
    final words = fold(query).split(' ').where((w) => w.isNotEmpty).toList();
    if (words.isEmpty) return const [];
    final scored = <({int score, int order, SearchHit hit})>[];
    for (var order = 0; order < _entries.length; order++) {
      final e = _entries[order];
      var score = 0;
      var all = true;
      for (final w in words) {
        if (e.title.contains(w)) {
          score += 10;
        } else if (e.body.contains(w)) {
          score += 1;
        } else {
          all = false;
          break;
        }
      }
      if (!all) continue;
      if (e.title.startsWith(words.first)) score += 5;
      if (e.hit.kind == SearchKind.lesson) score += 2;
      scored.add((score: score, order: order, hit: e.hit));
    }
    scored.sort((a, b) => a.score != b.score ? b.score.compareTo(a.score) : a.order.compareTo(b.order));
    return [for (final s in scored.take(limit)) s.hit];
  }

  static String fold(String s) => s.toLowerCase().replaceAll(RegExp(r'[`*]'), '');

  static String plain(String s) => s.replaceAll(RegExp(r'[`*]'), '');

  static String blockText(Block b) => switch (b) {
        HeadingBlock(:final text) || TextBlock(:final text) => text,
        CodeBlock(:final code) => code,
        ListBlock(:final items) => items.join(' '),
        CalloutBlock(:final title, :final text) => '$title $text',
        TableBlock(:final rows) => rows.map((r) => r.join(' ')).join(' '),
        TaskBlock(:final prompt) => prompt,
        _ => '',
      };
}
