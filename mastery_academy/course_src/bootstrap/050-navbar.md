---
id: bs-navbar
title: Responsive navbar
level: 2
minutes: 10
module: Part 3: Page patterns
---
Every college website project needs a top menu: Home, Courses, Fees, Contact. On a phone that menu must fold into a "hamburger" button. Bootstrap's **navbar** does the folding for you, and examiners love asking how.

## Parts of a navbar

| Class / attribute | Job |
|---|---|
| `navbar` | The bar itself (flex layout) |
| `navbar-expand-lg` | Show links in a row from `lg` (992px) up; fold below it |
| `navbar-brand` | College name or logo on the left |
| `navbar-toggler` | The hamburger button shown when folded |
| `collapse navbar-collapse` + `id` | The part that hides and shows |
| `navbar-nav`, `nav-item`, `nav-link` | The list of links |
| `data-bs-theme="dark"` | Light text and icons for a dark background (5.3 colour modes) |

## A dark college navbar

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <title>Nav</title>
</head>
<body>
  <nav class="navbar navbar-expand-lg bg-dark" data-bs-theme="dark">
    <div class="container">
      <a class="navbar-brand" href="#">Riverside College</a>
      <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#nav" aria-controls="nav" aria-expanded="false" aria-label="Toggle navigation">
        <span class="navbar-toggler-icon"></span>
      </button>
      <div class="collapse navbar-collapse" id="nav">
        <ul class="navbar-nav ms-auto">
          <li class="nav-item"><a class="nav-link active" aria-current="page" href="#">Learn</a></li>
          <li class="nav-item"><a class="nav-link" href="#">Fees</a></li>
          <li class="nav-item"><a class="nav-link" href="#">Hostel</a></li>
        </ul>
      </div>
    </div>
  </nav>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
```

```output
Dark top bar with the brand on the left and links pushed right on laptops; below 992px the links hide behind a hamburger toggler that opens them
```

## How the toggle works, step by step

1. Below `lg`, CSS hides the `collapse` div and shows the toggler button.
2. The bundle script sees `data-bs-toggle="collapse"` on the button.
3. On click it finds the element matching `data-bs-target="#nav"` and adds the `show` class.
4. It also flips `aria-expanded` to `true`, so screen-reader users hear that the menu opened.

The `aria-controls`, `aria-expanded` and `aria-label` attributes are not decoration: without `aria-label` a blind user hears only "button".

## Light navbar

For a light bar simply use `bg-body-tertiary` and leave out `data-bs-theme`, or set `data-bs-theme="light"`.

> warn: Common mistake: copying `navbar-dark` from an old tutorial. In 5.3 `navbar-dark` is deprecated; use `data-bs-theme="dark"` on the navbar instead. Another classic: the toggler's `data-bs-target` says `#menu` but the div's id is `nav`, so nothing opens.

> note: The toggler only works when `bootstrap.bundle.min.js` is loaded before `</body>`. With the CSS alone the menu looks right but the button does nothing.

?? What gives a dark navbar light text in 5.3? | navbar-dark | data-bs-theme="dark"* | text-dark | navbar-dark is deprecated in 5.3; colour modes use data-bs-theme.
?? ms-auto on the ul? | Pushes the links to the right* | Hides the menu | Makes text red | Margin-start auto takes up the free space in a flex row.
?? navbar-expand-lg folds the menu below? | 576px | 992px* | 1400px | lg starts at 992px.

Q: What do data-bs-toggle and data-bs-target do?
A: They connect the toggler button to the collapsible div. Bootstrap's JS reads data-bs-toggle to know the behaviour (collapse) and data-bs-target to find the element by id, so you write no toggle code yourself.
T: Navbar
