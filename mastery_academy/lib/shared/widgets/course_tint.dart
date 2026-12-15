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
