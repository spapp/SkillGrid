import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mastery_ui/mastery_ui.dart';

import '../../core/search/search_engine.dart';
import '../../core/search/search_provider.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  String query = '';

  @override
  Widget build(BuildContext context) {
    final t = MasteryTheme.of(context);
    final engine = ref.watch(searchEngineProvider);
    return Scaffold(
      body: Column(children: [
        MasteryHero(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Search', style: TextStyle(color: Colors.white70, fontSize: 14, fontWeight: FontWeight.w600, letterSpacing: 1.2)),
            const SizedBox(height: MasterySpace.sm),
            const Text('Find anything', style: TextStyle(color: Colors.white, fontSize: 30, height: 1.1, fontWeight: FontWeight.w800, letterSpacing: -0.5)),
            const SizedBox(height: MasterySpace.lg),
            TextField(
              style: TextStyle(color: t.textPrimary),
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search, color: t.textSecondary),
                hintText: 'Search lessons and questions',
                hintStyle: TextStyle(color: t.textSecondary),
                filled: true,
                fillColor: t.surface,
                contentPadding: const EdgeInsets.symmetric(vertical: MasterySpace.md),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(MasteryRadius.pill), borderSide: BorderSide.none),
              ),
              onChanged: (v) => setState(() => query = v),
            ),
          ]),
        ),
        Expanded(
          child: engine.when(
            loading: () => const Center(child: Column(mainAxisSize: MainAxisSize.min, children: [CircularProgressIndicator(), SizedBox(height: 12), Text('Building the search index')])),
            error: (e, _) => Center(child: Text('$e')),
            data: (e) {
              final hits = e.search(query);
              if (query.trim().isEmpty) {
                return Center(
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    Icon(Icons.manage_search, size: 56, color: t.accent.withValues(alpha: 0.5)),
                    const SizedBox(height: MasterySpace.sm),
                    Text('Search ${e.length} lessons and questions', style: TextStyle(color: t.textSecondary)),
                  ]),
                );
              }
              if (hits.isEmpty) return Center(child: Text('No matches', style: TextStyle(color: t.textSecondary)));
              return ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: MasterySpace.lg, vertical: MasterySpace.sm),
                itemCount: hits.length,
                itemBuilder: (_, i) {
                  final h = hits[i];
                  final lesson = h.kind == SearchKind.lesson;
                  return MasteryListRow(
                    leading: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(color: (lesson ? t.accent : t.warning).withValues(alpha: 0.15), borderRadius: BorderRadius.circular(12)),
                      child: Icon(lesson ? Icons.menu_book_outlined : Icons.help_outline, color: lesson ? t.accent : t.warning, size: 20),
                    ),
                    title: h.title,
                    subtitle: '${h.courseTitle} · ${h.detail}',
                    onTap: () => context.push(lesson ? '/course/${h.courseId}/lesson/${h.itemId}' : '/course/${h.courseId}/questions'),
                  );
                },
              );
            },
          ),
        ),
      ]),
    );
  }
}
