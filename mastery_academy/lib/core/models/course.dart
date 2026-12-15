/// Mirrors ios/.../Core/Models/ContentModels.swift (Course, CourseModule, Lesson, Block).
class Course {
  const Course({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.modules,
    this.questions = const [],
  });

  final String id;
  final String title;
  final String subtitle;
  final List<CourseModule> modules;
  final List<QAItem> questions;

  List<Lesson> get allLessons => [for (final m in modules) ...m.lessons];

  Lesson? lesson(String id) {
    for (final l in allLessons) {
      if (l.id == id) return l;
    }
    return null;
  }

  /// Next lesson in course order, crossing module boundaries.
  Lesson? lessonAfter(String id) {
    final all = allLessons;
    final i = all.indexWhere((l) => l.id == id);
    return (i >= 0 && i + 1 < all.length) ? all[i + 1] : null;
  }

  factory Course.fromJson(Map<String, dynamic> j) => Course(
        id: j['id'] as String,
        title: j['title'] as String,
        subtitle: (j['subtitle'] as String?) ?? '',
        modules: [for (final m in j['modules'] as List) CourseModule.fromJson(m as Map<String, dynamic>)],
        questions: [for (final q in (j['questions'] as List? ?? const [])) QAItem.fromJson(q as Map<String, dynamic>)],
      );
}

/// Interview question with a model answer. Used by Questions and Flashcards.
class QAItem {
  const QAItem({required this.id, required this.topic, required this.q, required this.a, this.level = ''});

  final String id;
  final String topic;
  final String level;
  final String q;
  final String a;

  factory QAItem.fromJson(Map<String, dynamic> j) => QAItem(
        id: j['id'] as String,
        topic: (j['topic'] as String?) ?? '',
        level: (j['level'] as String?) ?? '',
        q: j['q'] as String? ?? '',
        a: j['a'] as String? ?? '',
      );
}

class QuizQuestion {
  const QuizQuestion({required this.q, required this.options, required this.answer, required this.why});

  final String q;
  final List<String> options;
  final int answer;
  final String why;

  factory QuizQuestion.fromJson(Map<String, dynamic> j) => QuizQuestion(
        q: j['q'] as String? ?? '',
        options: [for (final o in (j['options'] as List? ?? const [])) '$o'],
        answer: (j['answer'] as num?)?.toInt() ?? 0,
        why: j['why'] as String? ?? '',
      );
}

class CourseModule {
  const CourseModule({required this.id, required this.title, required this.summary, required this.lessons});

  final String id;
  final String title;
  final String summary;
  final List<Lesson> lessons;

  factory CourseModule.fromJson(Map<String, dynamic> j) => CourseModule(
        id: j['id'] as String,
        title: j['title'] as String,
        summary: (j['summary'] as String?) ?? '',
        lessons: [for (final l in j['lessons'] as List) Lesson.fromJson(l as Map<String, dynamic>)],
      );
}

class Lesson {
  const Lesson({
    required this.id,
    required this.title,
    required this.minutes,
    required this.blocks,
    this.quiz = const [],
  });

  final String id;
  final String title;
  final int minutes;
  final List<Block> blocks;
  final List<QuizQuestion> quiz;

  factory Lesson.fromJson(Map<String, dynamic> j) => Lesson(
        id: j['id'] as String,
        title: j['title'] as String,
        minutes: (j['minutes'] as num?)?.toInt() ?? 0,
        blocks: [for (final b in j['blocks'] as List) Block.fromJson(b as Map<String, dynamic>)],
        quiz: [for (final q in (j['quiz'] as List? ?? const [])) QuizQuestion.fromJson(q as Map<String, dynamic>)],
      );
}

/// One piece of a lesson. Unknown types become [UnknownBlock] so newer content never breaks the app.
sealed class Block {
  const Block();

  factory Block.fromJson(Map<String, dynamic> j) {
    final type = j['type'] as String? ?? '';
    List<String> strings(Object? v) => [for (final s in (v as List? ?? const [])) '$s'];
    switch (type) {
      case 'heading':
        return HeadingBlock(j['text'] as String? ?? '');
      case 'text':
        return TextBlock(j['text'] as String? ?? '');
      case 'code':
        return CodeBlock(j['code'] as String? ?? '', j['language'] as String? ?? '', j['caption'] as String?);
      case 'list':
        return ListBlock(j['ordered'] as bool? ?? false, strings(j['items']));
      case 'callout':
        return CalloutBlock(j['style'] as String? ?? 'note', j['title'] as String? ?? '', j['text'] as String? ?? '');
      case 'table':
        return TableBlock(strings(j['headers']), [for (final r in (j['rows'] as List? ?? const [])) strings(r)]);
      case 'links':
        return LinksBlock([
          for (final l in (j['links'] as List? ?? const []))
            LinkItem((l as Map)['title'] as String? ?? '', l['url'] as String? ?? ''),
        ]);
      case 'diagram':
        return DiagramBlock(Diagram.fromJson((j['diagram'] as Map).cast<String, dynamic>()));
      case 'task':
        return TaskBlock(j['prompt'] as String? ?? '');
      default:
        return UnknownBlock(type);
    }
  }
}

class HeadingBlock extends Block {
  const HeadingBlock(this.text);
  final String text;
}

class TextBlock extends Block {
  const TextBlock(this.text);
  final String text;
}

class CodeBlock extends Block {
  const CodeBlock(this.code, this.language, this.caption);
  final String code;
  final String language;
  final String? caption;
}

class ListBlock extends Block {
  const ListBlock(this.ordered, this.items);
  final bool ordered;
  final List<String> items;
}

class CalloutBlock extends Block {
  const CalloutBlock(this.style, this.title, this.text);
  final String style;
  final String title;
  final String text;
}

class TableBlock extends Block {
  const TableBlock(this.headers, this.rows);
  final List<String> headers;
  final List<List<String>> rows;
}

class LinkItem {
  const LinkItem(this.title, this.url);
  final String title;
  final String url;
}

class LinksBlock extends Block {
  const LinksBlock(this.links);
  final List<LinkItem> links;
}

class DiagramBlock extends Block {
  const DiagramBlock(this.diagram);
  final Diagram diagram;
}

/// Mirrors the `Diagram` type in ios/.../Core/Models/ContentModels.swift.
class Diagram {
  const Diagram({
    required this.title,
    required this.width,
    required this.height,
    required this.caption,
    required this.lanes,
    required this.nodes,
    required this.edges,
    required this.steps,
  });

  final String title;
  final double width;
  final double height;
  final String caption;
  final List<DiagramLane> lanes;
  final List<DiagramNode> nodes;
  final List<DiagramEdge> edges;
  final List<DiagramStep> steps;

  factory Diagram.fromJson(Map<String, dynamic> j) {
    List<T> list<T>(String key, T Function(Map<String, dynamic>) f) =>
        [for (final e in (j[key] as List? ?? const [])) f((e as Map).cast<String, dynamic>())];
    return Diagram(
      title: j['title'] as String? ?? '',
      width: (j['width'] as num?)?.toDouble() ?? 600,
      height: (j['height'] as num?)?.toDouble() ?? 300,
      caption: j['caption'] as String? ?? '',
      lanes: list('lanes', DiagramLane.fromJson),
      nodes: list('nodes', DiagramNode.fromJson),
      edges: list('edges', DiagramEdge.fromJson),
      steps: list('steps', DiagramStep.fromJson),
    );
  }
}

class DiagramLane {
  const DiagramLane(this.label, this.y, this.h);
  final String label;
  final double y;
  final double h;

  factory DiagramLane.fromJson(Map<String, dynamic> j) => DiagramLane(
        j['label'] as String? ?? '',
        (j['y'] as num?)?.toDouble() ?? 0,
        (j['h'] as num?)?.toDouble() ?? 0,
      );
}

class DiagramNode {
  const DiagramNode({
    required this.id,
    required this.label,
    required this.sub,
    required this.x,
    required this.y,
    required this.w,
    required this.h,
    required this.kind,
    required this.hot,
    required this.detail,
  });

  final String id;
  final String label;
  final String sub;
  final double x;
  final double y;
  final double w;
  final double h;
  final String kind;
  final bool hot;
  final String detail;

  factory DiagramNode.fromJson(Map<String, dynamic> j) => DiagramNode(
        id: j['id'] as String? ?? '',
        label: j['label'] as String? ?? '',
        sub: j['sub'] as String? ?? '',
        x: (j['x'] as num?)?.toDouble() ?? 0,
        y: (j['y'] as num?)?.toDouble() ?? 0,
        w: (j['w'] as num?)?.toDouble() ?? 120,
        h: (j['h'] as num?)?.toDouble() ?? 48,
        kind: j['kind'] as String? ?? 'box',
        hot: j['hot'] as bool? ?? false,
        detail: j['detail'] as String? ?? '',
      );
}

class DiagramEdge {
  const DiagramEdge({this.from, this.to, this.points, this.label = '', this.dashed = false, this.hot = false});

  final String? from;
  final String? to;

  /// Explicit polyline in diagram coordinates; when absent the edge runs between the two node borders.
  final List<List<double>>? points;
  final String label;
  final bool dashed;
  final bool hot;

  factory DiagramEdge.fromJson(Map<String, dynamic> j) => DiagramEdge(
        from: j['from'] as String?,
        to: j['to'] as String?,
        points: (j['points'] as List?)
            ?.map((p) => [for (final v in (p as List)) (v as num).toDouble()])
            .toList(),
        label: j['label'] as String? ?? '',
        dashed: j['dashed'] as bool? ?? false,
        hot: j['hot'] as bool? ?? false,
      );
}

class DiagramStep {
  const DiagramStep(this.from, this.to, this.text);
  final String from;
  final String to;
  final String text;

  factory DiagramStep.fromJson(Map<String, dynamic> j) =>
      DiagramStep(j['from'] as String? ?? '', j['to'] as String? ?? '', j['text'] as String? ?? '');
}

class TaskBlock extends Block {
  const TaskBlock(this.prompt);
  final String prompt;
}

class UnknownBlock extends Block {
  const UnknownBlock(this.type);
  final String type;
}
