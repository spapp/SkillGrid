---
id: bs-grid
title: Container, row and column grid
level: 1
minutes: 10
module: Part 2: Layout and components
---
Almost every lab question says "three boxes side by side on a laptop, one below another on a phone". The Bootstrap **grid** does exactly that with three class names, and it is the most asked Bootstrap topic in viva.

The grid splits the width into **12 columns**. You always nest three levels: `container` → `row` → `col-*`. Columns are **mobile-first**: they stack by default and sit side by side from the breakpoint you name.

## Breakpoints in Bootstrap 5.3

| Infix | Starts at | Typical device |
|---|---|---|
| (none) | 0px | Small phones |
| `sm` | 576px | Large phones |
| `md` | 768px | Tablets |
| `lg` | 992px | Laptops |
| `xl` | 1200px | Desktops |
| `xxl` | 1400px | Large monitors |

So `col-md-4` means "4 of 12 columns from 768px upwards; full width below that".

## Three subject boxes

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <title>Grid</title>
</head>
<body class="p-3">
  <div class="container">
    <div class="row g-3">
      <div class="col-md-4"><div class="border p-3">HTML</div></div>
      <div class="col-md-4"><div class="border p-3">CSS</div></div>
      <div class="col-md-4"><div class="border p-3">C</div></div>
    </div>
  </div>
</body>
</html>
```

```output
Three equal columns at md width and above; stacked full width on small screens; g-3 adds a gutter gap
```

## Mixing breakpoints

One element can carry several column classes. Here the timetable is full width on phones, half on tablets and two-thirds on laptops, while the notice box fills the rest.

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <title>Mixed grid</title>
</head>
<body class="p-3">
  <div class="container">
    <div class="row g-2">
      <div class="col-12 col-md-6 col-lg-8"><div class="bg-primary-subtle p-3">Timetable</div></div>
      <div class="col-12 col-md-6 col-lg-4"><div class="bg-warning-subtle p-3">Notices</div></div>
    </div>
  </div>
</body>
</html>
```

```output
Phone: two full-width rows; tablet: 6 + 6 columns; laptop: 8 + 4 columns
```

Columns in a row should add up to 12. If they add up to more, the extra column wraps to a new line.

> warn: Common mistake: putting `col-*` directly inside `container` without a `row`, or putting text directly inside `row`. Columns must be direct children of `row`, and `row` must sit inside a container.

> tip: Use plain `col` (no number) when you want equal widths without counting: three `col` divs share the row equally at every size.

?? col-md-4 spans? | 4 pixels | 4 of 12 columns from md up* | 4 rows | The grid is twelve columns wide.
?? g-3 controls? | Text size | Gutters between columns* | Colours | g sets horizontal and vertical gutters.
?? Below 768px a col-md-6 is? | Half width | Full width (stacked)* | Hidden | Mobile-first: it only becomes half from md up.

Q: What is the difference between container and container-fluid?
A: container has a fixed max-width at each breakpoint and is centred; container-fluid always spans 100% of the viewport. Use fluid for edge-to-edge banners.
T: Grid
