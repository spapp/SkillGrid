import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mastery_ui/mastery_ui.dart';

import '../../core/data/annotation_store.dart';
import '../../core/models/course.dart';
import 'blocks/block_view.dart';

/// A lesson block that can be highlighted, noted or copied with a long press.
class AnnotatedBlock extends ConsumerWidget {
  const AnnotatedBlock({super.key, required this.courseId, required this.lessonId, required this.index, required this.block});

  final String courseId;
  final String lessonId;
  final int index;
  final Block block;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!block.isAnnotatable) return BlockView(block);
    final t = MasteryTheme.of(context);
    final a = ref.watch(annotationProvider).at(courseId, lessonId, index);
    final highlighted = a?.highlighted ?? false;
    final note = a?.note ?? '';

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      GestureDetector(
        behavior: HitTestBehavior.opaque,
        onLongPress: () {
          HapticFeedback.mediumImpact();
          _showMenu(context, ref, highlighted: highlighted, hasNote: note.isNotEmpty);
        },
        child: Container(
          padding: highlighted ? const EdgeInsets.all(6) : EdgeInsets.zero,
          decoration: highlighted
              ? BoxDecoration(color: Colors.yellow.withValues(alpha: 0.28), borderRadius: BorderRadius.circular(8))
              : null,
          child: BlockView(block),
        ),
      ),
      if (note.isNotEmpty)
        InkWell(
          onTap: () => _editNote(context, ref, note),
          borderRadius: BorderRadius.circular(6),
          child: Padding(
            padding: const EdgeInsets.only(top: MasterySpace.xs, left: MasterySpace.xs),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Icon(Icons.sticky_note_2_outlined, size: 14, color: t.textSecondary),
              const SizedBox(width: MasterySpace.xs),
              Expanded(
                child: Text(note, style: TextStyle(color: t.textSecondary, fontSize: 13, fontStyle: FontStyle.italic)),
              ),
            ]),
          ),
        ),
    ]);
  }

  void _showMenu(BuildContext context, WidgetRef ref, {required bool highlighted, required bool hasNote}) {
    final store = ref.read(annotationProvider.notifier);
    showModalBottomSheet<void>(
      context: context,
      useRootNavigator: true,
      showDragHandle: true,
      builder: (sheet) => SafeArea(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          ListTile(
            leading: Icon(highlighted ? Icons.highlight_off : Icons.highlight),
            title: Text(highlighted ? 'Remove highlight' : 'Highlight'),
            onTap: () {
              Navigator.pop(sheet);
              store.toggleHighlight(courseId, lessonId, index, block);
            },
          ),
          ListTile(
            leading: const Icon(Icons.sticky_note_2_outlined),
            title: Text(hasNote ? 'Edit note' : 'Add note'),
            onTap: () {
              Navigator.pop(sheet);
              _editNote(context, ref, ref.read(annotationProvider).at(courseId, lessonId, index)?.note ?? '');
            },
          ),
          ListTile(
            leading: const Icon(Icons.copy),
            title: const Text('Copy'),
            onTap: () {
              Navigator.pop(sheet);
              Clipboard.setData(ClipboardData(text: block.excerpt));
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Copied')));
            },
          ),
        ]),
      ),
    );
  }

  void _editNote(BuildContext context, WidgetRef ref, String existing) {
    showModalBottomSheet<void>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _NoteEditor(
        excerpt: block.excerpt,
        initial: existing,
        onSave: (text) => ref.read(annotationProvider.notifier).setNote(courseId, lessonId, index, block, text),
      ),
    );
  }
}

class _NoteEditor extends StatefulWidget {
  const _NoteEditor({required this.excerpt, required this.initial, required this.onSave});

  final String excerpt;
  final String initial;
  final ValueChanged<String> onSave;

  @override
  State<_NoteEditor> createState() => _NoteEditorState();
}

class _NoteEditorState extends State<_NoteEditor> {
  late final _controller = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _finish(String text) {
    widget.onSave(text);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final t = MasteryTheme.of(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(
          MasterySpace.lg, 0, MasterySpace.lg, MediaQuery.of(context).viewInsets.bottom + MasterySpace.lg),
      child: SafeArea(
        top: false,
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          MasteryRichText(widget.initial.isEmpty ? 'Add note' : 'Edit note', size: MasteryFontSize.title, bold: true),
          const SizedBox(height: MasterySpace.sm),
          Text(widget.excerpt, maxLines: 4, overflow: TextOverflow.ellipsis, style: TextStyle(color: t.textSecondary)),
          const SizedBox(height: MasterySpace.md),
          TextField(
            controller: _controller,
            autofocus: true,
            minLines: 3,
            maxLines: 6,
            decoration: const InputDecoration(labelText: 'Your note', border: OutlineInputBorder()),
          ),
          const SizedBox(height: MasterySpace.md),
          MasteryButton(label: 'Save', icon: Icons.check, onPressed: () => _finish(_controller.text)),
          if (widget.initial.isNotEmpty) ...[
            const SizedBox(height: MasterySpace.sm),
            MasteryButton(
              label: 'Delete note',
              icon: Icons.delete_outline,
              variant: MasteryButtonVariant.ghost,
              onPressed: () => _finish(''),
            ),
          ],
        ]),
      ),
    );
  }
}
