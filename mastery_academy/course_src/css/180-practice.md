---
id: css-practice-problems
title: Practice — 10 styling drills
level: 3
minutes: 30
module: Part 4: Advanced CSS
---
These ten drills match what CSS practical exams and lab records ask for. Use any small page from the HTML course, link one external stylesheet, and try each drill before reading the solution. Check every result in the browser at desktop width and at phone width.

## Self-check for every drill

| Check | How |
|---|---|
| Rule applied? | DevTools Styles panel: is your rule listed and not struck through? |
| Works on a phone? | DevTools device toolbar at about 375px wide |
| Keyboard friendly? | Tab through: is focus still visible? |
| Readable? | Text contrast at least 4.5:1 |

## Problems

1. Centre the `h1` text on the page. Hint: a text property, not margin.
2. A class `.fee` that shows text in red and bold. Hint: `color` and `font-weight`.
3. A `.card` at most 400px wide, centred, with padding that does not make it wider. Hint: `margin: auto` and `box-sizing`.
4. Remove the bullets and lay the nav links in a row. Hint: flex on the `ul`.
5. Table header with a dark background and white text, single cell borders. Hint: `border-collapse`.
6. Links that are not underlined until hovered, with a visible keyboard focus. Hint: `:hover` and `:focus-visible`.
7. A two-column grid on desktop that becomes one column under 500px. Hint: mobile-first with `min-width: 500px`.
8. A notice bar that sticks to the bottom of the screen while you scroll a long page. Hint: `position: sticky` with `bottom`.
9. Define `--accent` on `:root` and use it for button backgrounds. Hint: `var()`.
10. Viva: explain the box model and calculate the total width of a box with `width: 300px; padding: 20px; border: 5px` in both box-sizing modes.

> warn: The most common practical mistake is writing the CSS correctly but linking it wrongly, such as `href="style.css"` when the file is `styles.css`. If nothing at all changes, check the link before the rules.

> tip: Comment each block in your lab record with the drill number, for example a `/* Drill 4 */` line, so the examiner can match code to question quickly.

?? margin: 0 auto on a block with a set width centres it? | Vertically | Horizontally* | On both axes | Auto left and right margins share the free space.
?? list-style: none on a ul removes? | The numbers in an ol | The bullet markers* | The border | The li items stay; only markers go.
?? content-box, width 300px, padding 20px, border 5px: total width? | 300px | 350px* | 325px | 300 + 20 + 20 + 5 + 5 = 350px.

Q: Why is !important discouraged in team projects?
A: It jumps over normal specificity, so the next person who needs to override it must also use !important. Styles become hard to predict and theme changes get painful. Fix the selector or rule order instead.
T: Practice

## Solutions

**1. Centre the heading.** `text-align` centres the text inside the block, which is full width by default.

```css
h1 {
  text-align: center;
}
```

```output
The heading text sits in the middle of the page
```

**2. Fee class.** Use it as `<span class="fee">Rs 12,500 due</span>`.

```css
.fee {
  color: #c92a2a;
  font-weight: 700;
}
```

```output
Text with class fee shows in dark red and bold
```

**3. Centred card.** `max-width` lets it shrink on phones; `border-box` keeps padding inside the 400px.

```css
.card {
  box-sizing: border-box;
  max-width: 400px;
  margin: 1rem auto;
  padding: 1.5rem;
  border: 1px solid #dee2e6;
  border-radius: 8px;
}
```

```output
Card is never wider than 400px, centred, padding included in that width
```

**4. Row of nav links.**

```css
nav ul {
  display: flex;
  gap: 1rem;
  list-style: none;
  padding: 0;
  margin: 0;
}
```

```output
Nav links in one horizontal row with 1rem between them, no bullets
```

**5. Dark table header.** White on `#212529` has a contrast ratio far above 4.5:1.

```css
table {
  border-collapse: collapse;
}

th,
td {
  border: 1px solid #adb5bd;
  padding: 8px 12px;
}

thead th {
  background: #212529;
  color: #fff;
}
```

```output
Single grid lines; header row dark grey with white text
```

**6. Underline on hover, visible focus.** Colour alone already marks links here; the underline appears as extra feedback.

```css
a {
  color: #1864ab;
  text-decoration: none;
}

a:hover {
  text-decoration: underline;
}

a:focus-visible {
  outline: 3px solid #fab005;
  outline-offset: 2px;
}
```

```output
Links plain blue; underline appears on hover; gold ring on keyboard focus
```

**7. Responsive grid.** Base is one column; at 500px and wider, two columns.

```css
.grid {
  display: grid;
  grid-template-columns: 1fr;
  gap: 1rem;
}

@media (min-width: 500px) {
  .grid {
    grid-template-columns: 1fr 1fr;
  }
}
```

```output
Under 500px: one column. 500px and wider: two equal columns
```

**8. Sticky notice bar.** Place the bar as the last child of `body`. Sticky with `bottom: 0` keeps it at the bottom of the screen while the page above scrolls, then it settles into its normal place at the end.

```css
.notice-bar {
  position: sticky;
  bottom: 0;
  padding: 0.75rem 1rem;
  background: #fff3bf;
  border-top: 2px solid #fab005;
}
```

```output
Yellow notice bar stays visible at the bottom of the screen while scrolling a long page
```

**9. Accent variable.**

```css
:root {
  --accent: #e8590c;
}

button {
  background: var(--accent);
  color: #fff;
  border: none;
  padding: 0.5rem 1rem;
  border-radius: 6px;
}
```

```output
Buttons use the orange accent; change one line in :root to recolour them all
```

**10. Box model viva.** Content, then padding, then border, then margin, from inside out. For `width: 300px; padding: 20px; border: 5px`:

| box-sizing | Content width | Width on screen |
|---|---|---|
| content-box | 300px | 300 + 20 + 20 + 5 + 5 = 350px |
| border-box | 300 − 40 − 10 = 250px | 300px |

Margin is never part of either number; it adds space outside the box.

```css
.box-a {
  box-sizing: content-box;
  width: 300px;
  padding: 20px;
  border: 5px solid #495057;
}

.box-b {
  box-sizing: border-box;
  width: 300px;
  padding: 20px;
  border: 5px solid #495057;
}
```

```output
.box-a measures 350px wide in DevTools; .box-b measures 300px with a 250px content area
```
