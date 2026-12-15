import 'package:flutter/widgets.dart';

import '../theme/mastery_theme.dart';
import '../tokens/semantics/semantics.dart';

/// Base for every component: resolves the active tokens once and hands them over.
abstract class MasteryThemedComponent extends StatelessWidget {
  const MasteryThemedComponent({super.key});

  Widget buildThemed(BuildContext context, MasterySemantics tokens);

  @override
  Widget build(BuildContext context) => buildThemed(context, MasteryTheme.of(context));
}
