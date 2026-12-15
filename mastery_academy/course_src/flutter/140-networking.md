---
id: fl-networking
title: Talking to a server: dio, JSON and errors
level: 2
minutes: 13
module: Part 5: Navigation and data
---
## JSON to Dart

```dart
class User {
  const User({required this.id, required this.name, this.email});

  final int id;
  final String name;
  final String? email;

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json['id'] as int,
        name: json['name'] as String,
        email: json['email'] as String?,
      );

  Map<String, dynamic> toJson() => {'id': id, 'name': name, 'email': email};
}
```

Writing `fromJson` by hand teaches you what code generators produce. Later you can switch to `json_serializable` or `freezed`.

## Making requests with dio

```dart
import 'package:dio/dio.dart';

class ApiClient {
  ApiClient(String baseUrl)
      : _dio = Dio(BaseOptions(
          baseUrl: baseUrl,
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 20),
          validateStatus: (_) => true, // read errors ourselves
        ));

  final Dio _dio;

  Future<Map<String, dynamic>> get(String path) async {
    final res = await _dio.get<Map<String, dynamic>>(path);
    final code = res.statusCode ?? 0;
    if (code >= 200 && code < 300) return res.data ?? {};
    throw ApiException(code, 'The server answered $code');
  }
}

class ApiException implements Exception {
  const ApiException(this.status, this.message);

  final int status;
  final String message;

  @override
  String toString() => message;
}
```

## Things a real client must handle

- **Timeouts and no network**: catch `DioException`, show a retry.
- **401 Unauthorized**: refresh the token once, retry the request, and share that one refresh between requests that failed together.
- **Server error envelope**: if the server sends `{ "error": { "code", "message" } }`, turn it into your own exception so screens show a clear message.
- **Cancellation**: cancel requests when the screen goes away.

> warn: Never put a token or API key in your source code. Tokens go in secure storage; keys that must stay secret belong on **your server**, never in the app.

?? Why share a single token refresh between failing requests? | It is faster | Refresh tokens are single-use, so parallel refreshes would invalidate each other* | Dio requires it | If two requests refresh at once, the second token is rejected and the user is signed out.
?? Where must a secret API key live? | In the app's source | In app assets | On your server* | Anything shipped in an app can be extracted.

Q: How do you structure networking in a Flutter app?
A: One API client wraps the HTTP library and handles base URL, timeouts, auth headers, token refresh and error mapping. Repositories call the client and return typed models, and controllers call repositories. Screens never use the HTTP library directly, which keeps networking replaceable and testable.
T: Networking
