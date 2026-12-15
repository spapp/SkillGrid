---
id: fl-layout
title: Layout: Row, Column, Stack and constraints
level: 1
minutes: 13
module: Part 3: Building screens
---
Most layout bugs come from one rule: **constraints go down, sizes go up, the parent sets the position.** A parent tells each child how big it may be, the child picks a size inside that, and the parent places it.

## The widgets you use constantly

| Widget | What it does |
|---|---|
| `Row` / `Column` | Lay children out horizontally / vertically |
| `Expanded` / `Flexible` | Share leftover space inside a Row or Column |
| `Stack` + `Positioned` | Put widgets on top of each other |
| `Padding` | Add space around a child |
| `SizedBox` | A fixed size, or a gap |
| `Container` | Padding, colour, border and size in one |
| `Center` / `Align` | Position a child inside the parent |
| `ListView` | A scrolling list |

```dart
import 'package:flutter/material.dart';

class ProfileRow extends StatelessWidget {
  const ProfileRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          const CircleAvatar(radius: 24, child: Text('A')),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Asha Rao', style: TextStyle(fontWeight: FontWeight.bold)),
                Text('Flutter learner', maxLines: 1, overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
          IconButton(onPressed: () {}, icon: const Icon(Icons.chevron_right)),
        ],
      ),
    );
  }
}
```

`Expanded` makes the text take whatever width is left, so a long name is cut with an ellipsis instead of overflowing.

## Main axis and cross axis

In a `Row` the main axis is horizontal and the cross axis is vertical; in a `Column` it is the other way round. `mainAxisAlignment` spaces children along the main axis; `crossAxisAlignment` aligns them across.

## The famous errors

- **"RenderFlex overflowed by N pixels"**: a Row or Column has more content than space. Wrap long children in `Expanded`, or make the area scrollable.
- **"Vertical viewport was given unbounded height"**: a `ListView` inside a `Column`. Wrap the list in `Expanded`.
- **"RenderBox was not laid out"**: usually follows one of the two above.

> tip: Open Flutter DevTools and turn on the Widget Inspector. Click any widget on screen to see its size and constraints. It answers most layout questions in seconds.

?? A long text overflows its Row. What is the usual fix? | Use a smaller font only | Wrap the text in Expanded* | Use a Stack | `Expanded` gives the text the remaining width, so it can wrap or truncate.
?? You put a ListView directly inside a Column and get an unbounded height error. What fixes it? | Wrap the ListView in Expanded* | Remove the Column's children | Add a Padding | A Column gives children unlimited height; Expanded gives the list a bounded share.

Q: Explain how Flutter's layout works in one sentence.
A: Constraints go down the tree from parent to child, sizes go back up from child to parent, and then the parent decides where to position each child.
T: Layout
