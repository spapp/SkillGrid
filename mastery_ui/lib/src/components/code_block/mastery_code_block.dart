import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../tokens/foundations/scale.dart';
import '../../tokens/semantics/semantics.dart';
import '../themed_component.dart';
import 'code_highlighter.dart';

/// Monospace code with syntax colours, horizontal scroll and a copy button.
class MasteryCodeBlock extends MasteryThemedComponent {
  const MasteryCodeBlock({super.key, required this.code, this.language = '', this.caption});

  final String code;
  final String language;
  final String? caption;

  @override
  Widget buildThemed(BuildContext context, MasterySemantics t) {
    final bg = t.isDark ? const Color(0xFF0A0C10) : t.textPrimary.withValues(alpha: 0.06);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(MasteryRadius.md),
            border: Border.all(color: t.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: MasterySpace.md, top: MasterySpace.xs),
                child: Row(children: [
                  Text(
                    language == 'output' ? 'Output' : language,
                    style: TextStyle(color: t.textSecondary, fontSize: MasteryFontSize.caption),
                  ),
                  const Spacer(),
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    tooltip: 'Copy',
                    icon: Icon(Icons.copy_rounded, size: 18, color: t.textSecondary),
                    onPressed: () => Clipboard.setData(ClipboardData(text: code)),
                  ),
                ]),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.fromLTRB(MasterySpace.md, 0, MasterySpace.md, MasterySpace.md),
                child: Text.rich(CodeHighlighter.span(code, language,
                    dark: t.isDark,
                    base: TextStyle(
                        color: t.textPrimary,
                        fontFamily: 'Menlo',
                        fontFamilyFallback: const ['monospace'],
                        fontSize: 13,
                        height: 1.45))),
              ),
            ],
          ),
        ),
        if (caption != null && caption!.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: MasterySpace.xs),
            child: Text(caption!, style: TextStyle(color: t.textSecondary, fontSize: MasteryFontSize.caption)),
          ),
      ],
    );
  }
}
