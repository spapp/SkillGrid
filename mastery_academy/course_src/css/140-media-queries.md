---
id: css-media-queries
title: Responsive design with media queries
level: 2
minutes: 10
module: Part 3: Layout
---
Most students open the results page on a phone over mobile data, while the office staff use a desktop. One stylesheet has to serve both. Media queries let CSS change the layout at chosen screen widths, and "mobile-first" is a term every web exam now expects you to explain.

## Media query parts

| Part | Example | Meaning |
|---|---|---|
| At-rule | `@media` | Start a conditional block |
| Feature | `(min-width: 600px)` | Viewport is 600px or wider |
| Feature | `(max-width: 599px)` | Viewport is 599px or narrower |
| Feature | `(orientation: landscape)` | Wider than tall |
| Media type | `print` | When printing the page |
| Combine | `(min-width: 600px) and (max-width: 899px)` | Both must be true |

## Mobile-first vs desktop-first

| Approach | Base styles for | Queries use | Why |
|---|---|---|---|
| Mobile-first | Phones | `min-width` | Phones load the simplest CSS; larger screens add to it |
| Desktop-first | Desktops | `max-width` | Common in older sites |

## Subject cards: 1, 2, then 3 columns

```css
.subjects {
  display: grid;
  grid-template-columns: 1fr;
  gap: 1rem;
  padding: 1rem;
}

@media (min-width: 600px) {
  .subjects {
    grid-template-columns: repeat(2, 1fr);
  }
}

@media (min-width: 900px) {
  .subjects {
    grid-template-columns: repeat(3, 1fr);
    padding: 2rem;
  }
}
```

```output
Below 600px: one card per row
600px to 899px: two columns
900px and wider: three columns with more padding
```

## Print-friendly results page

```css
@media print {
  nav,
  .help {
    display: none;
  }

  body {
    color: #000;
    background: #fff;
  }
}
```

```output
When printed, the navigation and help button disappear; text is black on white to save ink
```

## Which rules apply at 700px?

1. The base rule sets one column.
2. `min-width: 600px` is true at 700px, so two columns override it.
3. `min-width: 900px` is false, so it is skipped.
4. Result: two columns. Order matters: keep smaller breakpoints first so larger ones can override them.

> warn: Media queries seem "not to work" on a real phone if the HTML is missing `<meta name="viewport" content="width=device-width, initial-scale=1">`. Without it, the phone pretends to be about 980px wide, so your 600px query fires and the phone gets the desktop layout shrunk down.

> tip: Pick breakpoints where your design breaks, not from a list of phone models. Test at around 360px to 390px wide, since that is what most budget phones report.

?? `@media (min-width: 600px)` applies styles when the viewport is? | Narrower than 600px | 600px or wider* | Exactly 600px | min-width sets the lower limit.
?? Mobile-first CSS starts with? | Desktop layout | Base styles for small screens* | Print styles | Then min-width queries enhance upward.
?? At a 950px-wide viewport, how many columns does the sample show? | One | Two | Three* | Both queries are true; the later 900px rule wins.

Q: What is a breakpoint?
A: A viewport width at which the layout rules change because the design stops working well, for example cards getting too narrow. It is chosen from the content, not from device names.
T: Responsive
