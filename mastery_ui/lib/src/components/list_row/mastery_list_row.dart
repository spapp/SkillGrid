import 'package:flutter/material.dart';

import '../../tokens/foundations/scale.dart';
import '../../tokens/semantics/semantics.dart';
import '../themed_component.dart';

class MasteryListRow extends MasteryThemedComponent {
  const MasteryListRow({super.key, required this.title, this.subtitle, this.leading, this.trailing, this.onTap});

  final String title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget buildThemed(BuildContext context, MasterySemantics t) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: MasterySpace.md),
        child: Row(
          children: [
            if (leading != null) ...[leading!, const SizedBox(width: MasterySpace.md)],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: TextStyle(
                          color: t.textPrimary, fontSize: MasteryFontSize.body, fontWeight: FontWeight.w600)),
                  if (subtitle != null)
                    Padding(
                      padding: const EdgeInsets.only(top: MasterySpace.xs),
                      child: Text(subtitle!,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: t.textSecondary, fontSize: MasteryFontSize.caption + 1)),
                    ),
                ],
              ),
            ),
            if (trailing != null) ...[const SizedBox(width: MasterySpace.md), trailing!],
          ],
        ),
      ),
    );
  }
}
