---
id: css-grid
title: CSS Grid basics
level: 2
minutes: 10
module: Part 3: Layout
---
Subject cards on a dashboard, a photo gallery from the college fest, or a page with header, sidebar and footer: these are rows **and** columns at once. CSS Grid builds them without floats or tables. Exam papers now ask about `fr` units and `grid-template-areas`.

## Grid vocabulary

| Term | Meaning |
|---|---|
| Grid container | The parent with `display: grid` |
| Grid item | Each direct child |
| Track | One row or one column |
| `fr` | A fraction of the leftover space |
| `repeat(3, 1fr)` | Three equal columns |
| `minmax(200px, 1fr)` | At least 200px, otherwise share space |
| `gap` | Space between rows and columns |
| `grid-column: span 2` | Item covers two columns |

## Three-column subject cards

```css
.subjects {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 1rem;
}

.subject {
  padding: 1rem;
  background: #e7f5ff;
  border-radius: 8px;
}

.subject.project {
  grid-column: span 2;
}
```

```output
Cards in three equal columns with 1rem gaps
The project card stretches across two columns
```

## Working out 1fr

Container 960px wide, three columns, two gaps of 16px:

1. Gaps use 2 × 16 = 32px.
2. Free space is 960 − 32 = 928px.
3. Each `1fr` column is 928 ÷ 3 ≈ 309.3px.

With `grid-template-columns: 2fr 1fr` instead, one gap of 16px leaves 944px; the columns are about 629.3px and 314.7px.

## Page layout with named areas

```css
.layout {
  display: grid;
  grid-template-columns: 220px 1fr;
  grid-template-areas:
    "header header"
    "sidebar main"
    "footer footer";
  gap: 1rem;
}

.layout header {
  grid-area: header;
}

.layout aside {
  grid-area: sidebar;
}

.layout main {
  grid-area: main;
}

.layout footer {
  grid-area: footer;
}
```

```output
Header across the top, 220px sidebar on the left, main content filling the rest, footer across the bottom
```

The area map reads like a picture of the page, which makes it easy to change later.

> warn: Three fixed columns squeeze each card to about 100px on a 375px phone. Either add a media query (later in this course) or use `repeat(auto-fit, minmax(200px, 1fr))`, which drops to fewer columns automatically.

> tip: Each row of `grid-template-areas` must have the same number of names, and every area must be a rectangle. An L-shaped area makes the whole rule invalid and the layout silently ignored.

?? 1fr in grid-template-columns means? | One pixel | One fraction of the free space* | One row | fr shares leftover space after fixed sizes and gaps.
?? gap in a grid sets? | Border width | Space between rows and columns* | Font size | It replaces margins between cells.
?? grid-column: span 2 makes an item? | Two rows tall | Cover two columns* | Twice as bold | span counts tracks along that axis.

Q: What is grid-template-areas used for?
A: It names regions of the layout, like header, sidebar and main, in a text map. Items are then placed with grid-area, so the page structure is readable at a glance and easy to rearrange in a media query.
T: Grid
