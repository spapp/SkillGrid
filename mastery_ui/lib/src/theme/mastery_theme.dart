import 'package:flutter/material.dart';

import '../tokens/semantics/semantics.dart';
import '../tokens/theme/themes.dart';

/// Puts the active semantic tokens in the widget tree.
class MasteryTheme extends InheritedWidget {
  const MasteryTheme({super.key, required this.mode, required super.child});

  final MasteryThemeMode mode;

  MasterySemantics get tokens => MasteryThemes.of(mode);

  static MasterySemantics of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<MasteryTheme>();
    assert(scope != null, 'Wrap the app in MasteryTheme');
    return scope!.tokens;
  }

  /// A Material theme whose colours come from the same tokens.
  static ThemeData materialData(MasteryThemeMode mode) {
    final t = MasteryThemes.of(mode);
    return ThemeData(
      useMaterial3: true,
      brightness: t.isDark ? Brightness.dark : Brightness.light,
      scaffoldBackgroundColor: t.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: t.accent,
        brightness: t.isDark ? Brightness.dark : Brightness.light,
        surface: t.surface,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: t.background,
        foregroundColor: t.textPrimary,
        elevation: 0,
      ),
    );
  }

  @override
  bool updateShouldNotify(MasteryTheme old) => mode != old.mode;
}
