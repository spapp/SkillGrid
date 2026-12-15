import 'package:flutter/material.dart';

import '../../theme/mastery_reading.dart';
import '../../tokens/foundations/scale.dart';
import '../../tokens/semantics/semantics.dart';
import '../../utils/inline_markup.dart';
import '../themed_component.dart';

/// Body text with inline marks.
class MasteryRichText extends MasteryThemedComponent {
  const MasteryRichText(this.text, {super.key, this.size = MasteryFontSize.body, this.secondary = false, this.bold = false});

  final String text;
  final double size;
  final bool secondary;
  final bool bold;

  @override
  Widget buildThemed(BuildContext context, MasterySemantics t) {
    final base = TextStyle(
      color: secondary ? t.textSecondary : t.textPrimary,
      fontSize: size,
      height: MasteryReading.lineHeightOf(context),
      fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
    );
    return Text.rich(inlineSpan(text, base, codeBackground: t.border.withValues(alpha: 0.6)));
  }
}
