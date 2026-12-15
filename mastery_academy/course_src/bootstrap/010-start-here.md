---
id: bs-start-here
title: Start here — Bootstrap 5 in one CDN link
level: 1
minutes: 8
module: Part 1: Start here
---
Most web-lab practicals and mini projects ask for a page that "works on mobile and desktop". Writing all that CSS by hand eats a whole evening. **Bootstrap** gives you a tested grid, buttons, navbars and cards, so you spend your time on content instead of media queries.

**Bootstrap** is a free CSS and JavaScript toolkit. You keep the HTML you already know and add class names such as `container`, `row`, `btn` and `card`. This course uses **Bootstrap 5.3.3**, loaded from a CDN (a public file server), so there is nothing to install.

## What you add to a page

| Piece | Where it goes | What it gives you |
|---|---|---|
| `bootstrap.min.css` link | inside `<head>` | Grid, colours, spacing, all component styles |
| `bootstrap.bundle.min.js` script | just before `</body>` | Behaviour: navbar toggler, modals, collapse, dropdowns |
| `<meta name="viewport">` | inside `<head>` | Phones show the real width instead of a zoomed-out desktop page |

The bundle file already contains Popper (needed for dropdowns and tooltips), so you need only one script tag.

## Minimal starter

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>BCA Notes</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body class="p-4">
  <h1 class="text-primary">Welcome, Semester 3</h1>
  <p class="lead">The fee receipt portal opens on Monday.</p>
  <p class="text-body-secondary">Riverside College, Department of Computer Applications</p>
  <button type="button" class="btn btn-primary">View timetable</button>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
```

```output
Blue (primary) h1, a larger lead paragraph, a grey secondary line and a solid blue button; p-4 adds padding around the whole page
```

## How it works, step by step

1. The browser downloads the CSS file once and caches it.
2. Every element that has a Bootstrap class picks up ready-made rules (`p-4` means padding level 4, `text-primary` means the theme's primary colour).
3. The script at the end of `body` scans the page for `data-bs-*` attributes and wires up behaviour.

> warn: Common mistake: forgetting the viewport meta tag. Without it, the page looks tiny on a phone and the responsive grid seems "broken" even though your classes are correct.

> tip: Keep the official Bootstrap 5.3 documentation open during labs. Class names must be spelled exactly; `text-primay` silently does nothing.

> note: Many old blog posts show Bootstrap 3 or 4 code. If you see `col-xs-*`, `data-toggle` or `text-muted`, the post is outdated for 5.3.

?? Bootstrap is mainly? | A database | A CSS and JS UI toolkit* | A Python framework | It gives prebuilt responsive styles and components.
?? What does the viewport meta tag do? | Improves printing | Makes phones use the real device width* | Connects to SQL | It lets the responsive grid work on mobile.
?? Which file powers the navbar toggler and modals? | bootstrap.min.css | bootstrap.bundle.min.js* | index.html | Behaviour comes from the JS bundle, styles from the CSS.

Q: Why use Bootstrap instead of writing all the CSS yourself?
A: It saves time and gives a consistent, tested, responsive layout. The trade-off is a generic look, so you add your own stylesheet after Bootstrap when branding matters.
T: Start here
