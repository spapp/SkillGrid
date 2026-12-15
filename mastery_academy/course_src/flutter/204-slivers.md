---
id: fl-slivers
title: Slivers: scrolling screens with headers that collapse
level: 3
minutes: 10
module: Part 7: Advanced
---
A `ListView` is one scrollable list. When a screen needs a collapsing header, a grid and a list in the same scroll, use a `CustomScrollView` with **slivers**: pieces of a scroll view that lay themselves out lazily.

```dart
import 'package:flutter/material.dart';

class Catalog extends StatelessWidget {
  const Catalog({super.key, required this.items});
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        const SliverAppBar.large(title: Text('Catalog'), pinned: true),
        SliverPadding(
          padding: const EdgeInsets.all(16),
          sliver: SliverGrid.count(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            children: [for (final i in items.take(4)) Card(child: Center(child: Text(i)))],
          ),
        ),
        SliverList.builder(
          itemCount: items.length,
          itemBuilder: (context, index) => ListTile(title: Text(items[index])),
        ),
      ],
    );
  }
}
```

| Sliver | Does |
|---|---|
| `SliverAppBar` | App bar that collapses, floats or stays pinned |
| `SliverList.builder` | Lazy list |
| `SliverGrid` | Lazy grid |
| `SliverToBoxAdapter` | Puts one normal widget into the scroll |
| `SliverPadding` | Padding around a sliver |
| `SliverFillRemaining` | Fills what is left, good for empty states |

## Rules

- Everything inside `slivers:` must be a sliver; wrap a plain widget in `SliverToBoxAdapter`.
- Do not put a `ListView` inside a `Column` inside a scroll view; that builds every row. Make it one `CustomScrollView`.
- `NestedScrollView` is for tabs under a collapsing header, where each tab has its own list.

?? How do you put a normal Container into a CustomScrollView? | Directly | Wrap it in SliverToBoxAdapter* | Use a Column | Children of slivers must be slivers.
?? Why prefer SliverList.builder over many SliverToBoxAdapter rows? | It is shorter | It builds rows lazily as they scroll in* | It adds dividers | Lazy building keeps long lists fast.

Q: When would you use CustomScrollView instead of ListView?
A: When one scroll contains several kinds of content, such as a collapsing app bar, a grid and a list, or a header plus a lazy list. Slivers keep everything lazy and in one scroll position, instead of nesting scroll views or building a long Column.
T: Scrolling
