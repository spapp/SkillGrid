---
id: css-units
title: px, rem, em, and %
level: 2
minutes: 9
module: Part 3: Layout
---
The same notes page is opened on a 5-inch phone, a hostel laptop and a projector in the seminar hall. Units decide whether your sizes adapt or break. "rem vs em" is a common question, and many students get the arithmetic wrong in exams.

## Unit cheat sheet

| Unit | Relative to | Example at default settings |
|---|---|---|
| `px` | Fixed CSS pixel | `16px` is always 16px |
| `rem` | Root (`html`) font size | `1.5rem` = 24px when the root is 16px |
| `em` | For `font-size`: the parent's font size. For other properties: the element's own font size | `2em` padding on 20px text = 40px |
| `%` | Usually the parent (containing block) | `50%` width inside a 400px parent = 200px |
| `vw` | 1% of viewport width | `50vw` on a 390px phone = 195px |
| `vh` | 1% of viewport height | `100vh` = full screen height |

## Consistent spacing scale

```css
html {
  font-size: 100%;
}

.card {
  padding: 1rem;
  margin-bottom: 1.5rem;
  width: 50%;
}

.card h3 {
  font-size: 1.25rem;
  margin-bottom: 0.5em;
}

.card .btn {
  font-size: 0.875rem;
  padding: 0.5em 1em;
}
```

```output
Root follows the user's browser setting (16px by default)
Card padding 16px, gap below it 24px, half the width of its parent
Heading 20px with 10px below it
Button text 14px, padding 7px top and bottom, 14px left and right
```

## Working it out at the default 16px root

1. `.card` padding: 1 × 16 = 16px. Margin: 1.5 × 16 = 24px.
2. `h3` font size: 1.25 × 16 = 20px.
3. `h3` margin uses **em**, so its own size: 0.5 × 20 = 10px.
4. `.btn` font size: 0.875 × 16 = 14px; padding 0.5 × 14 = 7px and 1 × 14 = 14px.

If a student sets the browser font to 20px, every rem and em value above grows by the same ratio. Fixed px values would not.

## The em compounding trap

```css
.menu {
  font-size: 1.2em;
}
```

```output
A .menu inside a .menu is 1.2 × 1.2 = 1.44 times the outer text size
```

Each nested `em` font size multiplies the parent's, so deep nesting quickly gets huge. `rem` does not compound, which is why it is preferred for font sizes.

> warn: Writing `html { font-size: 16px; }` overrides the student's own browser setting, so rem sizes no longer grow for users who need larger text. Use `100%` or leave the root alone.

> tip: Use rem for font sizes and page spacing, and em for padding inside components like buttons, so the padding grows with the button's own text.

?? At a 16px root, 1.25rem equals? | 18px | 20px* | 25px | 16 times 1.25 is 20.
?? A block with width: 50% inside a 400px-wide parent is? | 50px | 200px* | 400px | Half of the containing block's width.
?? An h3 with font-size 20px and margin-bottom 0.5em has a margin of? | 8px | 10px* | 16px | em on margin uses the element's own font size.

Q: When is vw useful?
A: For things that should scale with the screen width, like a big heading on a fest landing page or a full-bleed banner. Combine it with max-width or clamp() so text does not become unreadably large on wide screens.
T: Units
