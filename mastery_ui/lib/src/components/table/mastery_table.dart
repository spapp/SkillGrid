import 'package:flutter/material.dart';

import '../../tokens/foundations/scale.dart';
import '../../tokens/semantics/semantics.dart';
import '../rich_text/mastery_rich_text.dart';
import '../themed_component.dart';

/// Scrolls sideways; each column is at least 140 wide so text stays readable on a phone.
class MasteryTable extends MasteryThemedComponent {
  const MasteryTable({super.key, required this.headers, required this.rows});

  final List<String> headers;
  final List<List<String>> rows;

  @override
  Widget buildThemed(BuildContext context, MasterySemantics t) {
    Widget cell(String s, {bool head = false}) => ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 140, maxWidth: 260),
          child: Padding(
            padding: const EdgeInsets.all(MasterySpace.sm),
            child: MasteryRichText(s, size: MasteryFontSize.caption + 1, bold: head),
          ),
        );
    return ClipRRect(
      borderRadius: BorderRadius.circular(MasteryRadius.md),
      child: Container(
        decoration: BoxDecoration(border: Border.all(color: t.border), borderRadius: BorderRadius.circular(MasteryRadius.md)),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Table(
            defaultColumnWidth: const IntrinsicColumnWidth(),
            border: TableBorder(horizontalInside: BorderSide(color: t.border)),
            children: [
              TableRow(
                decoration: BoxDecoration(color: t.accent.withValues(alpha: 0.10)),
                children: [for (final h in headers) cell(h, head: true)],
              ),
              for (final r in rows)
                TableRow(children: [
                  for (var i = 0; i < headers.length; i++) cell(i < r.length ? r[i] : ''),
                ]),
            ],
          ),
        ),
      ),
    );
  }
}
