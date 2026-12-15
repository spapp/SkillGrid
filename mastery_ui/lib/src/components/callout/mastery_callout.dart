import 'package:flutter/material.dart';

import '../../tokens/foundations/scale.dart';
import '../../tokens/semantics/semantics.dart';
import '../rich_text/mastery_rich_text.dart';
import '../themed_component.dart';

enum MasteryCalloutStyle { tip, warn, question, note }

/// `question` callouts hide the answer until the learner asks (interview checks).
class MasteryCallout extends MasteryThemedComponent {
  const MasteryCallout({super.key, required this.style, required this.title, required this.text});

  final MasteryCalloutStyle style;
  final String title;
  final String text;

  static MasteryCalloutStyle parse(String s) =>
      MasteryCalloutStyle.values.firstWhere((e) => e.name == s, orElse: () => MasteryCalloutStyle.note);

  @override
  Widget buildThemed(BuildContext context, MasterySemantics t) {
    final color = switch (style) {
      MasteryCalloutStyle.tip => t.success,
      MasteryCalloutStyle.warn => t.warning,
      MasteryCalloutStyle.question => t.accent,
      MasteryCalloutStyle.note => t.textSecondary,
    };
    final icon = switch (style) {
      MasteryCalloutStyle.tip => Icons.lightbulb_outline,
      MasteryCalloutStyle.warn => Icons.warning_amber_rounded,
      MasteryCalloutStyle.question => Icons.help_outline,
      MasteryCalloutStyle.note => Icons.info_outline,
    };
    return Container(
      padding: const EdgeInsets.all(MasterySpace.md),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(MasteryRadius.md),
        border: Border(left: BorderSide(color: color, width: 3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Icon(icon, size: 18, color: color),
            const SizedBox(width: MasterySpace.sm),
            Expanded(child: MasteryRichText(title.isEmpty ? style.name : title, size: MasteryFontSize.body, bold: true)),
          ]),
          if (text.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: MasterySpace.sm),
              child: style == MasteryCalloutStyle.question ? _Reveal(text: text, color: color) : MasteryRichText(text),
            ),
        ],
      ),
    );
  }
}

class _Reveal extends StatefulWidget {
  const _Reveal({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  State<_Reveal> createState() => _RevealState();
}

class _RevealState extends State<_Reveal> {
  bool shown = false;

  @override
  Widget build(BuildContext context) {
    if (shown) return MasteryRichText(widget.text);
    return TextButton(
      onPressed: () => setState(() => shown = true),
      style: TextButton.styleFrom(foregroundColor: widget.color, padding: EdgeInsets.zero, alignment: Alignment.centerLeft),
      child: const Text('Show answer'),
    );
  }
}
