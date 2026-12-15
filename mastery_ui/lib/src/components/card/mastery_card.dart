import 'package:flutter/material.dart';

import '../../tokens/semantics/semantics.dart';
import '../themed_component.dart';
import 'card_tokens.dart';

class MasteryCard extends MasteryThemedComponent {
  const MasteryCard({super.key, required this.child, this.onTap});

  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget buildThemed(BuildContext context, MasterySemantics t) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(MasteryCardTokens.radius),
      side: BorderSide(color: t.border),
    );
    return Material(
      color: t.surface,
      shape: shape,
      child: InkWell(
        customBorder: shape,
        onTap: onTap,
        child: Padding(padding: const EdgeInsets.all(MasteryCardTokens.padding), child: child),
      ),
    );
  }
}
