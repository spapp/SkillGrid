import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'api_error.dart';

class Tokens {
  const Tokens(this.accessToken, this.refreshToken);
  final String accessToken;
  final String refreshToken;

  factory Tokens.fromJson(Map<String, dynamic> j) => Tokens(j['accessToken'] as String, j['refreshToken'] as String);
}

/// Where tokens live. Secure storage on devices; tests use an in-memory one.
abstract class TokenStore {
  Future<Tokens?> read();
  Future<void> write(Tokens? tokens);
}

class SecureTokenStore implements TokenStore {
  SecureTokenStore([FlutterSecureStorage? storage]) : _s = storage ?? const FlutterSecureStorage();
  final FlutterSecureStorage _s;

  @override
  Future<Tokens?> read() async {
    final a = await _s.read(key: 'accessToken'), r = await _s.read(key: 'refreshToken');
    return (a == null || r == null) ? null : Tokens(a, r);
  }

  @override
  Future<void> write(Tokens? t) async {
    if (t == null) {
      await _s.delete(key: 'accessToken');
      await _s.delete(key: 'refreshToken');
    } else {
      await _s.write(key: 'accessToken', value: t.accessToken);
      await _s.write(key: 'refreshToken', value: t.refreshToken);
    }
  }
}

class MemoryTokenStore implements TokenStore {
  Tokens? _t;
  @override
  Future<Tokens?> read() async => _t;
  @override
  Future<void> write(Tokens? t) async => _t = t;
}

/// Talks to the Mastery Academy API. Adds the bearer token, refreshes it once on 401 (one refresh at a time)
/// and turns the error envelope into [ApiError]. Port of ios/.../Core/Networking/APIClient.swift.
class ApiClient {
  ApiClient({required this.tokens, required this.baseUrl, Dio? dio}) : _dio = dio ?? Dio();

  static const basePath = '/v1';
  static const defaultServerUrl = 'http://localhost:8000';
  static const serverUrlKey = 'serverURL';

  final TokenStore tokens;
  final String Function() baseUrl;
  final Dio _dio;
  Future<Tokens>? _refreshing;

  Future<bool> get hasSession async => (await tokens.read()) != null;

  /// Unwraps the `{data: ...}` envelope.
  Future<dynamic> send(String method, String path, {bool auth = false, Map<String, dynamic>? query, Object? body}) async {
    if (auth && await tokens.read() == null) throw const ApiError.notSignedIn();
    var res = await _transport(method, path, query, body, auth ? (await tokens.read())?.accessToken : null);
    if (res.statusCode == 401 && auth) {
      final fresh = await _refreshedTokens();
      res = await _transport(method, path, query, body, fresh.accessToken);
    }
    return _check(res);
  }

  Future<Response<dynamic>> _transport(String method, String path, Map<String, dynamic>? query, Object? body, String? token) async {
    final base = baseUrl().trim();
    final uri = Uri.tryParse('$base$basePath$path');
    if (uri == null || !(uri.scheme == 'http' || uri.scheme == 'https')) throw const ApiError.badServerUrl();
    try {
      return await _dio.request<dynamic>(
        uri.toString(),
        data: body,
        queryParameters: query,
        options: Options(
          method: method,
          // Read the error envelope ourselves instead of letting Dio throw on 4xx.
          validateStatus: (_) => true,
          sendTimeout: const Duration(seconds: 20),
          receiveTimeout: Duration(seconds: path.startsWith('/ai/') ? 90 : 20),
          headers: {
            'Accept': 'application/json',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );
    } on DioException catch (e) {
      throw ApiError.unreachable(e.message ?? e.type.name);
    }
  }

  dynamic _check(Response<dynamic> res) {
    final code = res.statusCode ?? 0;
    if (code >= 200 && code < 300) return res.data;
    final err = (res.data is Map) ? (res.data as Map)['error'] : null;
    if (err is Map) {
      throw ApiError.server(code, '${err['code']}', '${err['message']}');
    }
    throw ApiError.server(code, 'INTERNAL', 'The server answered $code.');
  }

  /// Refresh tokens are single-use, so concurrent 401s must share one refresh call.
  Future<Tokens> _refreshedTokens() {
    return _refreshing ??= _doRefresh().whenComplete(() => _refreshing = null);
  }

  Future<Tokens> _doRefresh() async {
    final current = await tokens.read();
    if (current == null) throw const ApiError.notSignedIn();
    try {
      final res = await _transport('POST', '/auth/sessions/refresh', null, {'refreshToken': current.refreshToken}, null);
      final data = _check(res);
      final fresh = Tokens.fromJson((data as Map)['data'] as Map<String, dynamic>);
      await tokens.write(fresh);
      return fresh;
    } on ApiError catch (e) {
      // The server refused the refresh token: the session is over. A network failure keeps the tokens.
      if (e.status == 401) await tokens.write(null);
      rethrow;
    }
  }
}
