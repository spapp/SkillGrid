import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mastery_academy/core/data/preferences.dart';
import 'package:mastery_academy/core/data/progress_store.dart';
import 'package:mastery_academy/core/models/progress.dart';
import 'package:mastery_academy/core/networking/account.dart';
import 'package:mastery_academy/core/networking/api_client.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A tiny fake server: records requests, answers from a script.
class FakeServer implements HttpClientAdapter {
  final requests = <RequestOptions>[];
  final bodies = <dynamic>[];
  int expiredTokenResponses = 0; // how many 401s to give before accepting

  ResponseBody _json(int status, Object body) => ResponseBody.fromString(
        jsonEncode(body),
        status,
        headers: {Headers.contentTypeHeader: ['application/json']},
      );

  @override
  Future<ResponseBody> fetch(RequestOptions o, Stream<Uint8List>? s, Future<void>? c) async {
    requests.add(o);
    bodies.add(o.data);
    final path = o.path.replaceFirst('http://test/v1', '');
    if (path == '/auth/sessions') {
      return _json(201, {
        'data': {
          'user': {'id': 'u1', 'email': 'a@b.c', 'displayName': 'A'},
          'tokens': {'accessToken': 'old', 'refreshToken': 'r1', 'expiresIn': 900},
        }
      });
    }
    if (path == '/auth/sessions/refresh') {
      return _json(200, {'data': {'accessToken': 'new', 'refreshToken': 'r2', 'expiresIn': 900}});
    }
    if (o.headers['Authorization'] == 'Bearer old' && expiredTokenResponses > 0) {
      expiredTokenResponses--;
      return _json(401, {'error': {'code': 'UNAUTHENTICATED', 'message': 'expired'}});
    }
    if (path == '/progress' && o.method == 'PUT') return _json(200, {'data': {'applied': 1, 'stale': 0, 'cursor': 5}});
    if (path == '/progress' && o.method == 'GET') {
      final since = o.queryParameters['since'];
      if (since == 0) {
        return _json(200, {
          'data': [
            // Newer than local: must win.
            {'courseId': 'c', 'kind': 'lesson', 'itemId': 'remote', 'done': true, 'score': null, 'total': null, 'updatedAt': '2026-12-09T10:00:00Z'},
          ],
          'page': {'cursor': 7, 'nextCursor': 7},
        });
      }
      return _json(200, {'data': [], 'page': {'cursor': 7, 'nextCursor': null}});
    }
    return _json(404, {'error': {'code': 'NOT_FOUND', 'message': 'no route $path'}});
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  test('sign in pushes dirty records, pulls pages, merges, and refreshes an expired token once', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final server = FakeServer()..expiredTokenResponses = 1;
    final dio = Dio()..httpClientAdapter = server;
    final tokens = MemoryTokenStore();
    final container = ProviderContainer(overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
      tokenStoreProvider.overrideWithValue(tokens),
      apiClientProvider.overrideWithValue(ApiClient(tokens: tokens, baseUrl: () => 'http://test', dio: dio)),
    ]);
    addTearDown(container.dispose);

    container.read(progressProvider.notifier).setLessonDone('c', 'local', true);
    await container.read(accountProvider.notifier).signIn('a@b.c', 'pw', 'test');

    final acct = container.read(accountProvider);
    expect(acct.user?.id, 'u1');
    expect(acct.sync, isA<Synced>());

    final p = container.read(progressProvider);
    expect(p.isLessonDone('c', 'remote'), isTrue, reason: 'pulled record merged');
    expect(p.isLessonDone('c', 'local'), isTrue);
    expect(p.dirtyRecords, isEmpty, reason: 'server accepted the push');
    expect(p.cursorFor('u1'), 7);

    final refreshes = server.requests.where((r) => r.path.endsWith('/auth/sessions/refresh')).length;
    expect(refreshes, 1, reason: 'one refresh after the 401');
    expect((await tokens.read())?.accessToken, 'new');
    final push = server.requests.indexWhere((r) => r.method == 'PUT');
    expect((server.bodies[push] as Map)['records'], hasLength(1));
    expect(((server.bodies[push] as Map)['records'] as List).first.containsKey('dirty'), isFalse, reason: 'local flags never go on the wire');
  });

  test('a local record that is strictly newer is not overwritten by the server', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final c = ProviderContainer(overrides: [sharedPreferencesProvider.overrideWithValue(prefs)]);
    addTearDown(c.dispose);
    final store = c.read(progressProvider.notifier);
    store.now = () => DateTime.utc(2026, 12, 9, 12);
    store.setLessonDone('c', 'x', true);

    store.merge([
      ProgressRecord(courseId: 'c', kind: ProgressKind.lesson, itemId: 'x', done: false, updatedAt: DateTime.utc(2026, 12, 9, 8)),
    ], cursor: 1, userId: 'u');
    expect(c.read(progressProvider).isLessonDone('c', 'x'), isTrue);
  });
}
