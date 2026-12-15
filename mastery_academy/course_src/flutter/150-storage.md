---
id: fl-storage
title: Saving data on the device
level: 2
minutes: 9
module: Part 5: Navigation and data
---
| Need | Use | Notes |
|---|---|---|
| A few settings, flags | `shared_preferences` | Key-value, also works on the web |
| Tokens and secrets | `flutter_secure_storage` | Keychain on iOS, Keystore on Android |
| Structured, queryable data | `sqflite`, `drift`, `isar` | Real database, migrations needed |
| Files, downloads | `path_provider` + `dart:io` | Not available on the web |

## A tiny persisted store

```dart
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final prefsProvider = Provider<SharedPreferences>((ref) => throw UnimplementedError('override in main'));

class Bookmarks extends Notifier<Set<String>> {
  static const _key = 'bookmarks';

  @override
  Set<String> build() {
    final raw = ref.read(prefsProvider).getString(_key);
    return raw == null ? {} : {...(jsonDecode(raw) as List).cast<String>()};
  }

  void toggle(String id) {
    final next = {...state};
    if (!next.add(id)) next.remove(id);
    state = next;
    ref.read(prefsProvider).setString(_key, jsonEncode(next.toList()));
  }
}

final bookmarksProvider = NotifierProvider<Bookmarks, Set<String>>(Bookmarks.new);
```

The provider reads the saved value once in `build`, then writes on every change. `main` loads `SharedPreferences` before `runApp` and overrides `prefsProvider`, so reading is synchronous everywhere else.

## Things people get wrong

- Storing a token in `shared_preferences`: it is plain text. Use secure storage.
- Saving on every keystroke: debounce or save on blur.
- Changing a saved format without a version. Add a version number so old data can be migrated.

?? Where should an access token be stored? | shared_preferences | A text file | Secure storage* | Secure storage uses the platform's encrypted keychain.
?? Why version your saved data? | It looks tidy | So you can migrate old data when the format changes* | The OS requires it | Without a version you cannot tell old shapes from new ones.

Q: How do you choose between shared preferences, secure storage and a database?
A: Shared preferences for small non-secret settings such as theme or last tab. Secure storage for tokens and other secrets. A database such as SQLite with drift for structured data you query, list or sync. Files for large blobs like images or downloads.
T: Storage
