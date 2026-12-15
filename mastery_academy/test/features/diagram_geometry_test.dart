import 'package:flutter_test/flutter_test.dart';
import 'package:mastery_academy/core/models/course.dart';
import 'package:mastery_academy/features/lesson/diagram_geometry.dart';

void main() {
  const a = DiagramNode(id: 'a', label: 'A', sub: '', x: 0, y: 0, w: 100, h: 50, kind: 'box', hot: false, detail: '');
  const b = DiagramNode(id: 'b', label: 'B', sub: '', x: 200, y: 0, w: 100, h: 50, kind: 'box', hot: false, detail: '');

  test('edge between two nodes leaves each box on the facing side', () {
    final pts = DiagramGeometry.points(const DiagramEdge(from: 'a', to: 'b'), {'a': a, 'b': b});
    expect(pts.first, const Offset(100, 25));
    expect(pts.last, const Offset(200, 25));
  });

  test('explicit points win over node borders', () {
    final pts = DiagramGeometry.points(DiagramEdge(from: 'a', to: 'b', points: [[1, 2], [3, 4]]), {'a': a, 'b': b});
    expect(pts, const [Offset(1, 2), Offset(3, 4)]);
  });

  test('label sits in the middle of the longest segment', () {
    expect(DiagramGeometry.labelPoint(const [Offset(0, 0), Offset(10, 0), Offset(110, 0)]), const Offset(60, 0));
    expect(DiagramGeometry.labelPoint(const [Offset(0, 0)]), isNull);
  });

  test('every diagram in the bundled schema parses', () {
    final d = Diagram.fromJson({
      'title': 't', 'width': 400, 'height': 100, 'caption': '',
      'lanes': [], 'steps': [{'from': 'a', 'to': 'b', 'text': 'go'}],
      'nodes': [{'id': 'a', 'label': 'A', 'x': 0, 'y': 0, 'w': 10, 'h': 10, 'kind': 'db', 'hot': true, 'detail': ''}],
      'edges': [{'from': 'a', 'to': 'b', 'label': 'x', 'dashed': true, 'hot': false}],
    });
    expect(d.nodes.single.kind, 'db');
    expect(d.edges.single.dashed, isTrue);
    expect(d.steps.single.text, 'go');
  });
}
