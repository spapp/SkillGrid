---
id: css-position
title: position and z-index
level: 2
minutes: 9
module: Part 3: Layout
---
A "New" badge on the corner of a notice card, a header that stays visible while you scroll the timetable, a chat button fixed at the bottom of the screen: all of these use `position`. Exams ask you to compare the five values, especially fixed vs absolute.

## The five position values

| Value | In normal flow? | Offsets (`top`, `left`...) measured from | Example |
|---|---|---|---|
| `static` (default) | Yes | Offsets ignored | Normal paragraphs |
| `relative` | Yes, space kept | Its own normal spot | Small nudge; anchor for children |
| `absolute` | No | Nearest positioned ancestor | Badge on a card corner |
| `fixed` | No | The viewport | Help button on screen |
| `sticky` | Yes, always (space kept) | Scroll container, once `top` is reached | Table header while scrolling |

"Positioned" means any value other than `static`.

## Badge on a notice card

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Notices</title>
  <link rel="stylesheet" href="position.css" />
</head>
<body>
  <article class="card">
    <span class="badge">New</span>
    <h2>Library timings changed</h2>
    <p>Open 8 am to 8 pm during exams.</p>
  </article>
  <a class="help" href="help.html">Help</a>
</body>
</html>
```

```css
.card {
  position: relative;
  padding: 1rem;
  border: 1px solid #dee2e6;
  border-radius: 8px;
}

.badge {
  position: absolute;
  top: -10px;
  right: 12px;
  padding: 2px 8px;
  background: #e03131;
  color: #fff;
  border-radius: 999px;
}

.help {
  position: fixed;
  right: 1rem;
  bottom: 1rem;
  z-index: 10;
  padding: 0.75rem 1rem;
  background: #1971c2;
  color: #fff;
  border-radius: 999px;
}

h2.section {
  position: sticky;
  top: 0;
  background: #fff;
}
```

```output
Red "New" pill sitting on the top-right edge of the card
Blue Help button stays at the bottom-right corner while the page scrolls
(The h2.section rule makes section headings stick on a longer page; this short page has none.)
```

## How the badge finds its place

1. `.badge` is absolute, so it leaves the normal flow.
2. The browser looks up the tree for the nearest positioned ancestor.
3. `.card` is `position: relative`, so offsets are measured from the card.
4. Without that, the badge would be measured from the page and fly to the top-right of the whole screen.

> warn: `position: sticky` silently fails if you forget `top` (or another offset), or if an ancestor has `overflow: hidden`. Check both before blaming the browser.

> note: `z-index` only works on positioned elements (and flex or grid items). A higher value paints on top, but only within the same stacking context. Keep a small scale, like 1 for sticky headers, 10 for floating buttons, 100 for modals.

?? position: sticky needs? | position fixed as well | An offset such as top: 0* | A float | The offset is the threshold where it starts to stick.
?? z-index controls? | Font size | Stacking order* | Width | Higher values paint on top within the same stacking context.
?? An absolute element is positioned relative to? | The body always | Its nearest positioned ancestor* | The previous sibling | If none exists, it uses the initial containing block.

Q: What is the difference between fixed and absolute?
A: fixed is measured from the viewport, so it stays in the same spot on screen while the page scrolls. absolute is measured from the nearest positioned ancestor, so it scrolls along with that ancestor.
T: Position
