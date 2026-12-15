import 'package:flutter/material.dart';

/// Turns the three inline marks of content schema v1 (`code`, **bold**, *italic*) into a TextSpan.
/// Port of ios/.../Core/Text/InlineMarkup.swift.
TextSpan inlineSpan(String text, TextStyle base, {required Color codeBackground, String? codeFont}) {
  final spans = <InlineSpan>[];
  final buf = StringBuffer();
  var bold = false, italic = false;

  TextStyle current() => base.copyWith(
        fontWeight: bold ? FontWeight.w700 : base.fontWeight,
        fontStyle: italic ? FontStyle.italic : base.fontStyle,
      );

  void flush() {
    if (buf.isEmpty) return;
    spans.add(TextSpan(text: buf.toString(), style: current()));
    buf.clear();
  }

  var i = 0;
  while (i < text.length) {
    final ch = text[i];
    if (ch == '`') {
      final end = text.indexOf('`', i + 1);
      if (end > i) {
        flush();
        spans.add(TextSpan(
          text: text.substring(i + 1, end),
          style: current().copyWith(
            fontFamily: codeFont ?? 'Menlo',
            fontFamilyFallback: const ['monospace'],
            backgroundColor: codeBackground,
            fontSize: (base.fontSize ?? 16) * 0.92,
          ),
        ));
        i = end + 1;
        continue;
      }
    } else if (ch == '*' && text.startsWith('**', i)) {
      flush();
      bold = !bold;
      i += 2;
      continue;
    } else if (ch == '*') {
      flush();
      italic = !italic;
      i += 1;
      continue;
    }
    buf.write(ch);
    i++;
  }
  flush();
  return TextSpan(children: spans, style: base);
}
