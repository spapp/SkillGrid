---
id: bs-typography-buttons
title: Typography, colours and buttons
level: 1
minutes: 9
module: Part 2: Layout and components
---
A result page, a fee receipt or a hostel notice is mostly text and a few buttons. Bootstrap's **utility classes** let you colour, size and space that text in seconds, which is exactly what a timed lab exam needs.

## Theme colours

Bootstrap 5.3 has eight theme colours. The same word works in many class families.

| Colour word | Text class | Background class | Button class |
|---|---|---|---|
| primary (blue) | `text-primary` | `bg-primary` | `btn-primary` |
| success (green) | `text-success` | `bg-success` | `btn-success` |
| danger (red) | `text-danger` | `bg-danger` | `btn-danger` |
| warning (yellow) | `text-warning` | `bg-warning` | `btn-warning` |
| secondary, info, light, dark | `text-info` etc. | `bg-dark` etc. | `btn-dark` etc. |

For softer helper text use **`text-body-secondary`**. In 5.3 it replaces the deprecated `text-muted`, and it adapts automatically to dark mode.

## Exam result actions

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <title>Buttons</title>
</head>
<body class="p-4">
  <h2 class="text-success">Pass</h2>
  <p class="text-body-secondary">Marks of 35 or more in all subjects.</p>
  <button type="button" class="btn btn-primary">Download marksheet</button>
  <button type="button" class="btn btn-outline-secondary ms-2">Share</button>
</body>
</html>
```

```output
Green Pass heading, subdued grey subtitle, solid primary button and an outlined secondary button with left margin ms-2
```

## Text sizes and alignment

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <title>Typography</title>
</head>
<body class="p-4 text-center">
  <h1 class="display-6 fw-bold">Canteen Menu</h1>
  <p class="fs-5">Masala dosa <span class="text-danger fw-semibold">Rs 40</span></p>
  <p class="small text-body-secondary text-uppercase">Prices include GST</p>
  <button type="button" class="btn btn-warning btn-lg">Order now</button>
  <button type="button" class="btn btn-link btn-sm">View full menu</button>
</body>
</html>
```

```output
Centred bold large heading, a size-5 line with a red price, small uppercase grey note, a large yellow button and a small link-style button
```

Useful families: `fw-*` (font weight), `fs-1` to `fs-6` (font size), `text-start` / `text-center` / `text-end`, `display-1` to `display-6` for hero headings, and spacing `m*`/`p*` from 0 to 5 (`ms-2` = margin start, level 2).

> warn: Common mistake: writing `class="btn-primary"` without `btn`. You need both classes: `btn` gives the shape and padding, `btn-primary` gives the colour.

> tip: `btn-lg` and `btn-sm` scale buttons; `w-100` makes a button full width, which looks good on mobile forms.

> note: Old tutorials use `text-muted`. It still exists in 5.3 but is deprecated, so write `text-body-secondary` in new work.

?? btn-outline-secondary looks like? | Filled grey | A secondary-coloured border with transparent fill* | Disabled only | Outline variants have a border, no fill.
?? text-body-secondary means? | Bright red | Subdued grey text* | Bold | Replaces the deprecated text-muted in 5.3.
?? ms-2 adds? | Margin on the start side, level 2* | Font size 2 | Two columns | m = margin, s = start, 2 = spacing step.

Q: How do you combine Bootstrap with your own CSS?
A: Link your own stylesheet after Bootstrap so your rules win, or override Bootstrap's CSS variables. Never edit the Bootstrap file itself, because a CDN update or re-download would wipe your changes.
T: Utilities
