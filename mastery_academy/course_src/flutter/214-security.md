---
id: fl-security
title: Security: secrets, tokens and traffic
level: 3
minutes: 9
module: Part 7: Advanced
---
Everything shipped in an app can be read by someone with the app file. Plan for that.

## Rules that cover most apps

| Topic | Do | Do not |
|---|---|---|
| API secrets | Keep them on your server; the app calls your server | Put a paid API key in Dart code or `.env` assets |
| Tokens | `flutter_secure_storage` (Keychain, Keystore) | Shared preferences in plain text |
| Traffic | HTTPS only; consider certificate pinning for sensitive apps | Allow plain HTTP in release |
| Logs | Redact tokens and personal data | Print request headers |
| Input | Validate on the server too | Trust anything the app sends |
| Build | `--obfuscate --split-debug-info` for release | Ship debug builds |

```dart
// nocheck
final storage = FlutterSecureStorage();
await storage.write(key: 'refresh_token', value: token);
final saved = await storage.read(key: 'refresh_token');
```

## Tokens

Use a short-lived access token and a longer refresh token. When a call returns 401, refresh once, retry the call, and sign out if the refresh fails. Make sure several calls failing at once trigger one refresh, not ten.

## Obfuscation is not protection

Obfuscation makes reverse engineering slower, not impossible. Anything the app knows, an attacker can learn. Security lives on the server: checks, rate limits, and permissions per user.

> tip: Search your repo for keys before every release. A secret committed once stays in the git history.

?? Where should a paid third-party API key live? | In the Dart code | On your server* | In shared preferences | The app calls your server, which calls the third party.
?? Where should the app keep a refresh token? | Shared preferences | Secure storage backed by Keychain or Keystore* | A global variable | Secure storage encrypts it with the platform.

Q: How do you protect an API key in a Flutter app?
A: You cannot fully protect a key shipped in the app, so do not ship it. Keep it on your backend and have the app call the backend with a user token. Store user tokens in secure storage, use HTTPS, and enforce limits and permissions on the server.
T: Security
