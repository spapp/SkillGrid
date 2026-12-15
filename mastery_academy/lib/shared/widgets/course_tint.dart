import 'package:flutter/material.dart';

import '../../core/models/catalog.dart';

extension CourseTint on CourseSummary {
  Color get color => Color(int.parse('FF${tint.replaceFirst('#', '')}', radix: 16));

  /// A darker shade of the course colour, for gradients.
  Color get deepColor {
    final hsl = HSLColor.fromColor(color);
    return hsl.withLightness((hsl.lightness - 0.12).clamp(0.0, 1.0)).toColor();
  }
}

/// Square gradient tile with the course initial. Used on Learn, Practice and the course header.
class CourseTile extends StatelessWidget {
  const CourseTile({super.key, required this.course, this.size = 56});

  final CourseSummary course;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [course.color, course.deepColor]),
        borderRadius: BorderRadius.circular(size * 0.28),
        boxShadow: [BoxShadow(color: course.color.withValues(alpha: 0.35), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Text(course.title.characters.first.toUpperCase(), style: TextStyle(color: Colors.white, fontSize: size * 0.46, fontWeight: FontWeight.w800)),
    );
  }
}

const _icons = <String, IconData>{
  'apps.iphone': Icons.apps_rounded,
  'arrow.triangle.branch': Icons.call_split_rounded,
  'arrow.triangle.pull': Icons.merge_type_rounded,
  'atom': Icons.science_outlined,
  'bird': Icons.flutter_dash,
  'brain': Icons.psychology_outlined,
  'briefcase': Icons.work_outline_rounded,
  'chart.bar.xaxis': Icons.bar_chart_rounded,
  'chart.line.uptrend.xyaxis': Icons.trending_up_rounded,
  'checklist': Icons.checklist_rounded,
  'chevron.left.forwardslash.chevron.right': Icons.code_rounded,
  'cloud': Icons.cloud_outlined,
  'cpu': Icons.memory_rounded,
  'cylinder.split.1x2': Icons.storage_rounded,
  'desktopcomputer': Icons.desktop_windows_outlined,
  'doc.richtext': Icons.article_outlined,
  'function': Icons.functions_rounded,
  'gearshape.2': Icons.settings_suggest_outlined,
  'globe': Icons.language_rounded,
  'keyboard': Icons.keyboard_outlined,
  'link': Icons.link_rounded,
  'network': Icons.lan_outlined,
  'paintbrush': Icons.brush_outlined,
  'paintpalette': Icons.palette_outlined,
  'point.3.connected.trianglepath.dotted': Icons.hub_outlined,
  'rectangle.on.rectangle.angled': Icons.flip_to_front_rounded,
  'server.rack': Icons.dns_outlined,
  'square.3.layers.3d': Icons.layers_outlined,
  'square.grid.2x2': Icons.grid_view_rounded,
  'square.stack.3d.up': Icons.view_in_ar_outlined,
  'swift': Icons.rocket_launch_outlined,
  'terminal': Icons.terminal_rounded,
  'text.bubble': Icons.chat_bubble_outline_rounded,
  'wand.and.stars': Icons.auto_fix_high_outlined,
};

extension CourseIcon on CourseSummary {
  /// Material stand-in for the catalog's SF Symbol name.
  IconData get iconData => _icons[icon] ?? Icons.menu_book_outlined;
}
