import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/level.dart';
import 'preferences.dart';

/// The level the learner is studying. `null` means all levels. Remembered between launches.
class LevelFilter extends Notifier<Level?> {
  static const _key = 'learn.level';

  @override
  Level? build() {
    final name = ref.read(sharedPreferencesProvider).getString(_key);
    return Level.values.where((l) => l.name == name).firstOrNull;
  }

  void select(Level? level) {
    state = level;
    final prefs = ref.read(sharedPreferencesProvider);
    level == null ? prefs.remove(_key) : prefs.setString(_key, level.name);
  }
}

final levelFilterProvider = NotifierProvider<LevelFilter, Level?>(LevelFilter.new);
