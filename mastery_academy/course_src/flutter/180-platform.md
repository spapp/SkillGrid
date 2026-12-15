---
id: fl-platform
title: Plugins, permissions and platform channels
level: 2
minutes: 9
module: Part 6: Polish
---
Flutter draws the UI, but some things only the phone knows: camera, location, notifications, biometrics, the share sheet.

## Packages first

Search pub.dev before writing native code. Check the popularity and pub points, the last update, and that the platforms you need are listed. Common ones: `url_launcher`, `share_plus`, `path_provider`, `permission_handler`, `flutter_local_notifications`, `local_auth`.

## Permissions

Declare what you use in `AndroidManifest.xml` and `Info.plist` (with a plain-language reason string on iOS), then ask at the moment it is needed, not at launch. If the user says no, the feature must still fail gracefully.

## Platform channels

When no package exists, Dart can call native code over a **MethodChannel**.

```dart
import 'package:flutter/services.dart';

class Battery {
  static const _channel = MethodChannel('app.example/battery');

  static Future<int?> level() => _channel.invokeMethod<int>('getLevel');
}
```

The matching Swift or Kotlin code handles `getLevel` and returns an int. Values travel as a small set of types (numbers, strings, lists, maps), so keep messages simple.

## Differences per platform

Check the platform when behaviour must differ: `defaultTargetPlatform`, `kIsWeb`. Avoid `dart:io` in code that also builds for the web; it does not exist there.

> warn: Do not pass a deep link or state through shared preferences from Flutter to native. Use the channel or the intent so the data has one clear path.

?? When should you ask for a permission? | At first launch | Right when the feature needs it* | Never | Users grant permission when the reason is obvious.
?? How does Dart call native code without a package? | A platform channel* | A cron job | An HTTP call | A MethodChannel sends named calls to Swift or Kotlin.

Q: How does a Flutter app call native code?
A: First look for a package on pub.dev. Otherwise use a MethodChannel: Dart calls invokeMethod with a name and simple arguments, and Swift or Kotlin handles the call and returns a result. Use EventChannel for streams from native, and keep the message types simple.
T: Platform
