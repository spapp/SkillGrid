import 'package:flutter/material.dart';

import '../../tokens/foundations/scale.dart';
import '../../tokens/semantics/semantics.dart';
import '../themed_component.dart';
import 'button_enums.dart';
import 'button_tokens.dart';

class MasteryButton extends MasteryThemedComponent {
  const MasteryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = MasteryButtonVariant.primary,
    this.icon,
  });

  final String label;
  final VoidCallback? onPressed;
  final MasteryButtonVariant variant;
  final IconData? icon;

  @override
  Widget buildThemed(BuildContext context, MasterySemantics t) {
    final k = MasteryButtonTokens.resolve(t, variant);
    final enabled = onPressed != null;
    return Opacity(
      opacity: enabled ? 1 : 0.5,
      child: Material(
        color: k.background,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(MasteryButtonTokens.radius),
          side: BorderSide(color: k.border),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(MasteryButtonTokens.radius),
          onTap: onPressed,
          child: SizedBox(
            height: MasteryButtonTokens.height,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: MasterySpace.xl),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: 20, color: k.foreground),
                    const SizedBox(width: MasterySpace.sm),
                  ],
                  Text(label,
                      style: TextStyle(
                          color: k.foreground, fontSize: MasteryFontSize.body, fontWeight: FontWeight.w600)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
