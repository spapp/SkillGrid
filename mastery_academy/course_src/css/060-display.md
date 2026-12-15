---
id: css-display
title: display — block, inline, flex
level: 1
minutes: 9
module: Part 2: Core styling
---
Why does `width` do nothing on a link? Why do your menu items stack instead of sitting in a row? The answer is the `display` property. It decides how an element takes up space, and it is the switch that turns on flexbox and grid later in this course.

## The main display values

| Value | New line? | width and height? | Typical elements |
|---|---|---|---|
| `block` | Yes | Yes | div, p, h1, ul |
| `inline` | No | Ignored | span, a, strong |
| `inline-block` | No | Yes | Buttons, badges |
| `none` | Removed from layout | Not applicable | Hidden menus |
| `flex` | Yes (container) | Yes | Toolbars, nav bars |
| `grid` | Yes (container) | Yes | Card layouts |

## Horizontal navigation bar

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>College Nav</title>
  <link rel="stylesheet" href="nav.css" />
</head>
<body>
  <nav>
    <ul>
      <li><a href="index.html">Home</a></li>
      <li><a href="fees.html">Fees</a></li>
      <li><a href="results.html">Results</a></li>
    </ul>
  </nav>
  <p>Hostel fee: <span class="badge">Due 15 July</span></p>
</body>
</html>
```

```css
nav ul {
  list-style: none;
  padding: 0;
  margin: 0;
  display: flex;
  gap: 1rem;
}

nav a {
  display: block;
  padding: 0.5rem 0.75rem;
  text-decoration: none;
  color: #1864ab;
}

.badge {
  display: inline-block;
  padding: 0.125rem 0.5rem;
  background: #ffe8cc;
  border-radius: 4px;
}
```

```output
Home, Fees and Results in one row with a gap, no bullets
Each link has a padded clickable area
The badge sits inside the sentence but keeps its padding and rounded box
```

Making each `a` a block means the whole padded area is clickable, which is easier to tap on a phone.

## Hiding things

| Rule | Takes space? | Read by screen readers? |
|---|---|---|
| `display: none` | No | No |
| `visibility: hidden` | Yes, an empty gap stays | No |
| `opacity: 0` | Yes | Yes, still there |

> warn: Setting `width` or `height` on a plain inline element like `span` or `a` does nothing, and vertical padding overlaps nearby lines. Change it to `inline-block` or `block` first.

> note: `display: flex` affects the **children** of the element, not the element itself. Put it on the `ul`, and the `li` items line up in a row.

?? display: flex on a ul makes its items? | A vertical stack only | A row, with gap support* | A table | The default flex direction is row.
?? Which value hides an element and removes its space? | visibility: hidden | display: none* | opacity: 0 | The other two keep the space.
?? To give a span a width and still keep it in the line of text, use? | display: inline | display: inline-block* | display: none | inline-block flows inline but accepts width and height.

Q: Give a use case for inline-block.
A: Small buttons or badges that sit side by side within a line of text but still need their own padding, width and height, such as a "New" tag next to a notice title.
T: Display
