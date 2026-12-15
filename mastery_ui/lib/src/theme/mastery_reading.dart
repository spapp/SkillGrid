import 'package:flutter/widgets.dart';

/// Reading preferences that components need but that are not colours: line height for body text.
class MasteryReading extends InheritedWidget {
  const MasteryReading({super.key, required this.lineHeight, required super.child});

  final double lineHeight;

  static double lineHeightOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<MasteryReading>()?.lineHeight ?? 1.5;

  @override
  bool updateShouldNotify(MasteryReading old) => lineHeight != old.lineHeight;
}
