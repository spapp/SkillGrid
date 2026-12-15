import '../foundations/palette.dart';
import '../semantics/semantics.dart';

enum MasteryThemeMode { light, dark, sepia }

/// Shelf 3: each theme maps the semantic names onto palette values.
abstract final class MasteryThemes {
  static const light = MasterySemantics(
    background: MasteryPalette.paper,
    surface: MasteryPalette.white,
    border: MasteryPalette.line,
    textPrimary: MasteryPalette.ink,
    textSecondary: MasteryPalette.slate,
    accent: MasteryPalette.indigo,
    onAccent: MasteryPalette.white,
    success: MasteryPalette.green,
    warning: MasteryPalette.amber,
    danger: MasteryPalette.red,
    heroStart: MasteryPalette.indigo,
    heroEnd: MasteryPalette.violet,
    isDark: false,
  );

  static const dark = MasterySemantics(
    background: MasteryPalette.night,
    surface: MasteryPalette.nightRaised,
    border: MasteryPalette.nightLine,
    textPrimary: MasteryPalette.paper,
    textSecondary: MasteryPalette.mist,
    accent: MasteryPalette.indigoLight,
    onAccent: MasteryPalette.night,
    success: MasteryPalette.greenLight,
    warning: MasteryPalette.amberLight,
    danger: MasteryPalette.redLight,
    heroStart: MasteryPalette.deepIndigo,
    heroEnd: MasteryPalette.deepViolet,
    isDark: true,
  );

  static const sepia = MasterySemantics(
    background: MasteryPalette.parchment,
    surface: MasteryPalette.parchmentRaised,
    border: MasteryPalette.parchmentLine,
    textPrimary: MasteryPalette.brown,
    textSecondary: MasteryPalette.brownSoft,
    accent: MasteryPalette.sienna,
    onAccent: MasteryPalette.parchmentRaised,
    success: MasteryPalette.green,
    warning: MasteryPalette.amber,
    danger: MasteryPalette.red,
    heroStart: MasteryPalette.sienna,
    heroEnd: MasteryPalette.copper,
    isDark: false,
  );

  static MasterySemantics of(MasteryThemeMode mode) => switch (mode) {
        MasteryThemeMode.light => light,
        MasteryThemeMode.dark => dark,
        MasteryThemeMode.sepia => sepia,
      };
}
