---
id: css-lists-tables
title: Style lists and tables
level: 1
minutes: 8
module: Part 2: Core styling
---
A raw HTML marks table has double borders and cramped cells; nobody wants to read it. Practical exams often ask you to "style the result table with borders, padding and alternate row colours". Lists need styling too, from custom bullets to clean menus.

## Useful properties

| Property | Applies to | Example |
|---|---|---|
| `border-collapse: collapse` | table | One shared line between cells |
| `border-spacing: 4px` | table (separate mode) | Gap between cell borders |
| `padding` | th, td | Breathing room inside cells |
| `text-align: right` | td | Line up numbers |
| `:nth-child(even)` | tr | Zebra stripes |
| `list-style-type` | ul, ol | disc, circle, square, decimal, lower-roman |
| `list-style: none` | ul | Remove markers |

## Marks table

```css
table {
  border-collapse: collapse;
  width: 100%;
  max-width: 360px;
}

caption {
  font-weight: 700;
  margin-bottom: 0.5rem;
}

th,
td {
  border: 1px solid #ced4da;
  padding: 8px 12px;
  text-align: left;
}

th {
  background: #e7f5ff;
}

td.marks {
  text-align: right;
}

tbody tr:nth-child(even) {
  background: #f8f9fa;
}
```

```output
Single grey grid lines; full width up to 360px; bold caption
Light blue header row; marks column right-aligned
Every second body row lightly shaded
```

Right-aligning numbers makes 9, 42 and 100 line up by their last digit, so totals are easy to compare.

## Styled lists

```css
ol.steps {
  list-style-type: lower-roman;
  padding-left: 1.5rem;
}

ul.checklist {
  list-style: none;
  padding-left: 0;
}

ul.checklist li::before {
  content: "✓ ";
  color: #2b8a3e;
}
```

```output
Lab steps numbered i, ii, iii
Checklist items with a green tick instead of a bullet
```

> warn: Without `border-collapse: collapse`, putting a border on both `table` and each cell gives double lines with gaps. That is the most common "my table looks ugly" mistake.

> tip: If the header row is not inside a `thead`, the browser puts it in the same `tbody` as the data rows, and it counts as row 1 for `nth-child`. Put header rows in `thead` and stripe `tbody tr`, so the stripes start with the first data row.

?? What does `border-collapse: collapse` do? | Doubles the borders | Merges cell borders into single lines* | Rounds the cells | Adjacent borders share one line.
?? Which selector shades every second row? | tr:first-child | tr:nth-child(even)* | tr:last-child | nth-child(even) matches rows 2, 4, 6 and so on.
?? list-style: none on a ul removes? | The items | The bullet markers* | The text colour | Items stay, markers go.

Q: How does zebra-striping help?
A: Alternating row backgrounds guide the eye along a wide row, so a student scanning a long marks sheet does not slip to the wrong line. Use `tbody tr:nth-child(even)` with a very light colour.
T: Tables
