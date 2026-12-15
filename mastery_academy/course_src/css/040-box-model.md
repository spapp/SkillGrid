---
id: css-box-model
title: The box model
level: 1
minutes: 10
module: Part 2: Core styling
---
"Explain the CSS box model with a diagram" appears in almost every web designing exam. It is also why your two "50% wide" boxes refuse to sit side by side in the lab. Once you can do the width arithmetic in your head, layout stops being guesswork.

## Four layers of every box

```
┌ margin ───────────────────┐
│ ┌ border ───────────────┐ │
│ │ ┌ padding ──────────┐ │ │
│ │ │     content       │ │ │
│ │ └───────────────────┘ │ │
│ └───────────────────────┘ │
└───────────────────────────┘
```

| Layer | What it is | Has background colour? |
|---|---|---|
| Content | Text or image | Yes |
| Padding | Space inside the border | Yes, same as content |
| Border | Line around the padding | Its own colour |
| Margin | Space outside, pushing other boxes away | No, always transparent |

## Worked example: how wide is the card?

Settings: `width: 280px`, `padding: 16px`, `border: 2px`.

| box-sizing | Content width | Total width on screen |
|---|---|---|
| `content-box` (default) | 280px | 280 + 16 + 16 + 2 + 2 = 316px |
| `border-box` | 280 − 32 − 4 = 244px | 280px |

With the default, padding and border are **added** to the width. With `border-box`, they are taken **from inside** it.

## Fee card styles

```css
*,
*::before,
*::after {
  box-sizing: border-box;
}

.card {
  width: 280px;
  padding: 16px;
  border: 2px solid #dee2e6;
  margin: 12px auto;
  background: #f8f9fa;
}

.card h2 {
  margin: 0 0 8px;
}
```

```output
Every element uses border-box sizing
The card is exactly 280px wide on screen, centred, with a grey border
Its heading has no top margin and 8px below it
```

## Shorthand order

Margin and padding shorthands go **clockwise from the top**: top, right, bottom, left.

- `margin: 10px;` all four sides.
- `margin: 10px 20px;` top and bottom 10, left and right 20.
- `margin: 0 0 8px;` top 0, left and right 0, bottom 8.
- `margin: 1px 2px 3px 4px;` top 1, right 2, bottom 3, left 4.

> warn: Exam trick question: with the default `content-box`, `width: 280px` plus padding and border gives a box wider than 280px. Two "50%" boxes with padding then overflow and wrap onto a new line. Set `box-sizing: border-box` to avoid it.

> note: Vertical margins between two stacked blocks **collapse**: a 20px bottom margin above a 30px top margin leaves a 30px gap, not 50px. Horizontal margins never collapse.

?? With border-box, a width of 280px includes? | Only content | Content, padding and border* | Margin too | Margin is always outside the width.
?? What does `margin: 12px auto` do to a block with a set width? | Left aligns it | Centres it horizontally* | Hides it | Equal auto margins on left and right centre the block.
?? content-box, width 200px, padding 10px, border 1px: total width? | 200px | 222px* | 211px | 200 + 10 + 10 + 1 + 1 = 222px.

Q: What are collapsing margins?
A: When two vertical margins of block elements touch, they merge into one margin equal to the larger of the two (for positive values). So 20px and 30px give a 30px gap. Horizontal margins do not collapse.
T: Box model
