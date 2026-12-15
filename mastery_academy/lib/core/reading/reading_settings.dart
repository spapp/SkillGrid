import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mastery_ui/mastery_ui.dart';

import '../data/preferences.dart';

/// Mirrors ios/.../Core/Reading/ReadingSettings.swift.
enum ReadingTheme { auto, light, dark, sepia }

enum ReadingLineSpacing {
  compact(1.3),
  normal(1.5),
  relaxed(1.8);

  const ReadingLineSpacing(this.height);
  final double height;
}

enum ReadingWidth {
  narrow(560),
  normal(760),
  wide(1100);

  const ReadingWidth(this.maxWidth);
  final double maxWidth;
}

class ReadingSettings {
  const ReadingSettings({
    this.textScale = 1.0,
    this.lineSpacing = ReadingLineSpacing.normal,
    this.width = ReadingWidth.normal,
    this.theme = ReadingTheme.auto,
  });

  static const minScale = 0.85;
  static const maxScale = 1.5;

  final double textScale;
  final ReadingLineSpacing lineSpacing;
  final ReadingWidth width;
  final ReadingTheme theme;

  MasteryThemeMode resolveMode(bool platformIsDark) => switch (theme) {
        ReadingTheme.auto => platformIsDark ? MasteryThemeMode.dark : MasteryThemeMode.light,
        ReadingTheme.light => MasteryThemeMode.light,
        ReadingTheme.dark => MasteryThemeMode.dark,
        ReadingTheme.sepia => MasteryThemeMode.sepia,
      };

  ReadingSettings copyWith({double? textScale, ReadingLineSpacing? lineSpacing, ReadingWidth? width, ReadingTheme? theme}) =>
      ReadingSettings(
        textScale: textScale ?? this.textScale,
        lineSpacing: lineSpacing ?? this.lineSpacing,
        width: width ?? this.width,
        theme: theme ?? this.theme,
      );
}

class ReadingSettingsStore extends Notifier<ReadingSettings> {
  static const _scale = 'reading.textScale';
  static const _spacing = 'reading.lineSpacing';
  static const _width = 'reading.width';
  static const _theme = 'reading.theme';

  @override
  ReadingSettings build() {
    final p = ref.read(sharedPreferencesProvider);
    T pick<T extends Enum>(List<T> values, String key, T fallback) {
      final name = p.getString(key);
      return values.firstWhere((v) => v.name == name, orElse: () => fallback);
    }

    return ReadingSettings(
      textScale: (p.getDouble(_scale) ?? 1.0).clamp(ReadingSettings.minScale, ReadingSettings.maxScale),
      lineSpacing: pick(ReadingLineSpacing.values, _spacing, ReadingLineSpacing.normal),
      width: pick(ReadingWidth.values, _width, ReadingWidth.normal),
      theme: pick(ReadingTheme.values, _theme, ReadingTheme.auto),
    );
  }

  void setTextScale(double v) {
    state = state.copyWith(textScale: v.clamp(ReadingSettings.minScale, ReadingSettings.maxScale));
    ref.read(sharedPreferencesProvider).setDouble(_scale, state.textScale);
  }

  void setLineSpacing(ReadingLineSpacing v) {
    state = state.copyWith(lineSpacing: v);
    ref.read(sharedPreferencesProvider).setString(_spacing, v.name);
  }

  void setWidth(ReadingWidth v) {
    state = state.copyWith(width: v);
    ref.read(sharedPreferencesProvider).setString(_width, v.name);
  }

  void setTheme(ReadingTheme v) {
    state = state.copyWith(theme: v);
    ref.read(sharedPreferencesProvider).setString(_theme, v.name);
  }
}

final readingSettingsProvider = NotifierProvider<ReadingSettingsStore, ReadingSettings>(ReadingSettingsStore.new);
