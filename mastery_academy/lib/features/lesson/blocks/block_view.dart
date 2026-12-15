import 'package:flutter/material.dart';
import 'package:mastery_ui/mastery_ui.dart';

import '../../../core/models/course.dart';
import '../diagram_view.dart';

/// Maps one content block to its widget. Mirrors ios/.../Features/Lesson/BlockViews.swift.
class BlockView extends StatelessWidget {
  const BlockView(this.block, {super.key});

  final Block block;

  @override
  Widget build(BuildContext context) {
    final t = MasteryTheme.of(context);
    return switch (block) {
      HeadingBlock(:final text) => Padding(
          padding: const EdgeInsets.only(top: MasterySpace.md),
          child: MasteryRichText(text, size: MasteryFontSize.title, bold: true),
        ),
      TextBlock(:final text) => MasteryRichText(text),
      CodeBlock(:final code, :final language, :final caption) =>
        MasteryCodeBlock(code: code, language: language, caption: caption),
      ListBlock(:final ordered, :final items) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var i = 0; i < items.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: MasterySpace.xs),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 28,
                      child: Text(ordered ? '${i + 1}.' : '•', style: TextStyle(color: t.textSecondary, fontSize: 16, height: 1.5)),
                    ),
                    Expanded(child: MasteryRichText(items[i])),
                  ],
                ),
              ),
          ],
        ),
      CalloutBlock(:final style, :final title, :final text) =>
        MasteryCallout(style: MasteryCallout.parse(style), title: title, text: text),
      TableBlock(:final headers, :final rows) => MasteryTable(headers: headers, rows: rows),
      LinksBlock(:final links) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final l in links)
              Padding(
                padding: const EdgeInsets.only(bottom: MasterySpace.xs),
                child: Text(l.title, style: TextStyle(color: t.accent, decoration: TextDecoration.underline)),
              ),
          ],
        ),
      DiagramBlock(:final diagram) => DiagramView(diagram),
      TaskBlock(:final prompt) => MasteryCallout(style: MasteryCalloutStyle.question, title: 'Task', text: prompt),
      UnknownBlock() => const SizedBox.shrink(),
    };
  }
}
