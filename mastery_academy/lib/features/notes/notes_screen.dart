import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mastery_ui/mastery_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/data/annotation_store.dart';
import '../../core/data/content_repository.dart';
import '../../shared/widgets/motion.dart';
import '../../core/models/course.dart';

/// Every highlight and note in one course, newest first. Mirrors iOS NotesView.
class NotesScreen extends ConsumerWidget {
  const NotesScreen({super.key, required this.courseId});

  final String courseId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final course = ref.watch(courseProvider(courseId));
    final annotations = ref.watch(annotationProvider);
    final items = annotations.forCourse(courseId);
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Notes and highlights',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          if (items.isNotEmpty && course.hasValue) ...[
            Builder(
              builder: (context) => IconButton(
                tooltip: 'Share as Markdown',
                icon: const Icon(Icons.ios_share),
                onPressed: () {
                  // sharePositionOrigin anchors the share sheet's popover on iPad.
                  final box = context.findRenderObject() as RenderBox?;
                  SharePlus.instance.share(
                    ShareParams(
                      text: annotations.markdown(course.value!),
                      subject: 'Notes — ${course.value!.title}',
                      sharePositionOrigin: box == null
                          ? null
                          : box.localToGlobal(Offset.zero) & box.size,
                    ),
                  );
                },
              ),
            ),
            IconButton(
              tooltip: 'Copy as Markdown',
              icon: const Icon(Icons.copy_all),
              onPressed: () {
                Clipboard.setData(
                  ClipboardData(text: annotations.markdown(course.value!)),
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Copied as Markdown')),
                );
              },
            ),
          ],
        ],
      ),
      body: course.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (c) =>
            items.isEmpty ? const _Empty() : _List(course: c, items: items),
      ),
    );
  }
}

class _List extends ConsumerWidget {
  const _List({required this.course, required this.items});

  final Course course;
  final List<Annotation> items;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = MasteryTheme.of(context);
    final titles = {for (final l in course.allLessons) l.id: l.title};
    return ListView.separated(
      padding: const EdgeInsets.all(MasterySpace.lg),
      itemCount: items.length,
      separatorBuilder: (_, _) => const SizedBox(height: MasterySpace.md),
      itemBuilder: (_, i) {
        final a = items[i];
        return Entrance(
          index: i,
          child: Dismissible(
            key: ValueKey(a.key),
            direction: DismissDirection.endToStart,
            background: Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: MasterySpace.xl),
              decoration: BoxDecoration(
                color: t.danger,
                borderRadius: BorderRadius.circular(MasteryRadius.md),
              ),
              child: const Icon(Icons.delete_outline, color: Colors.white),
            ),
            onDismissed: (_) => ref.read(annotationProvider.notifier).remove(a),
            child: MasteryCard(
              onTap: () =>
                  context.push('/course/${course.id}/lesson/${a.lessonId}'),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    titles[a.lessonId] ?? a.lessonId,
                    style: TextStyle(
                      color: t.textSecondary,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: MasterySpace.sm),
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Container(
                          width: 3,
                          decoration: BoxDecoration(
                            color: a.highlighted
                                ? Colors.yellow.shade600
                                : t.border,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        const SizedBox(width: MasterySpace.sm),
                        Expanded(
                          child: Text(
                            a.excerpt,
                            maxLines: 4,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(color: t.textPrimary),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (a.note.isNotEmpty) ...[
                    const SizedBox(height: MasterySpace.sm),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.sticky_note_2_outlined,
                          size: 16,
                          color: t.accent,
                        ),
                        const SizedBox(width: MasterySpace.xs),
                        Expanded(
                          child: Text(
                            a.note,
                            style: TextStyle(
                              color: t.textPrimary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _Empty extends StatelessWidget {
  const _Empty();

  @override
  Widget build(BuildContext context) {
    final t = MasteryTheme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(MasterySpace.xxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.sticky_note_2_outlined,
              size: 48,
              color: t.textSecondary,
            ),
            const SizedBox(height: MasterySpace.md),
            MasteryRichText(
              'No notes yet',
              size: MasteryFontSize.title,
              bold: true,
            ),
            const SizedBox(height: MasterySpace.sm),
            Text(
              'Touch and hold a paragraph in a lesson to highlight it or add a note.',
              textAlign: TextAlign.center,
              style: TextStyle(color: t.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}
