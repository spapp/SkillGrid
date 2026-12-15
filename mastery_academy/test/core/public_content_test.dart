import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Guards the store build: the bundled content must not name an employer's private code or tools.
/// Fix a failure with: python3 tool/prepare_content.py --public
void main() {
  final flagged = RegExp(r'bigbasket|big basket|harmonix|bbinstant|bbdaily|bbnow|snowplow|moengage|nudgecore|bb_flutter|\blumen\b', caseSensitive: false);

  test('assets/content has no employer names', () {
    final dir = Directory('assets/content');
    final offenders = <String>[];
    for (final f in dir.listSync().whereType<File>().where((f) => f.path.endsWith('.json'))) {
      if (flagged.hasMatch(f.readAsStringSync())) offenders.add(f.uri.pathSegments.last);
    }
    expect(offenders, isEmpty, reason: 'Run: python3 tool/prepare_content.py --public');
  });

  test('every lesson has a level', () {
    final levels = (jsonDecode(File('assets/content/levels.json').readAsStringSync()) as Map).cast<String, num>();
    var lessons = 0;
    for (final f in Directory('assets/content').listSync().whereType<File>().where((f) => f.path.contains('course-'))) {
      final c = jsonDecode(f.readAsStringSync()) as Map<String, dynamic>;
      for (final m in c['modules'] as List) {
        for (final l in (m as Map)['lessons'] as List) {
          lessons++;
          expect(levels.containsKey('${c['id']}|${(l as Map)['id']}'), isTrue, reason: '${c['id']}|${l['id']}');
        }
      }
    }
    expect(lessons, greaterThan(1000));
  });
}
