import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'preferences.dart';

enum HomeLayout { grid, list }

/// Grid or list on Learn. Remembered between launches.
class HomeLayoutStore extends Notifier<HomeLayout> {
  static const _key = 'learn.layout';

  @override
  HomeLayout build() => ref.read(sharedPreferencesProvider).getString(_key) == 'list' ? HomeLayout.list : HomeLayout.grid;

  void select(HomeLayout layout) {
    state = layout;
    ref.read(sharedPreferencesProvider).setString(_key, layout.name);
  }
}

final homeLayoutProvider = NotifierProvider<HomeLayoutStore, HomeLayout>(HomeLayoutStore.new);
