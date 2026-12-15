---
id: bs-mini-landing
title: Mini project — college landing section
level: 2
minutes: 14
module: Part 3: Page patterns
---
Internal assessments often ask for "an admission landing page for your college". This mini project joins everything so far: navbar, hero banner, grid, cards and a footer. Build it once and you have a template for any project page.

## Plan before you code

| Section | Bootstrap pieces |
|---|---|
| Top menu | `navbar` with `data-bs-theme="dark"` |
| Hero | `bg-primary text-white text-center py-5`, `display-5`, `lead`, `btn-lg` |
| Info cards | `row g-4` with `col-md-4`, cards with `h-100` |
| Footer | `bg-body-tertiary`, `text-body-secondary`, small text |

## The page

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Riverside BCA</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
  <nav class="navbar navbar-expand-md bg-dark" data-bs-theme="dark">
    <div class="container">
      <a class="navbar-brand" href="#">Riverside College</a>
      <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#mainNav" aria-controls="mainNav" aria-expanded="false" aria-label="Toggle navigation">
        <span class="navbar-toggler-icon"></span>
      </button>
      <div class="collapse navbar-collapse" id="mainNav">
        <ul class="navbar-nav ms-auto">
          <li class="nav-item"><a class="nav-link" href="#fees">Fees</a></li>
          <li class="nav-item"><a class="nav-link" href="#contact">Contact</a></li>
        </ul>
      </div>
    </div>
  </nav>
  <header class="bg-primary text-white text-center py-5">
    <div class="container">
      <h1 class="display-5">BCA Admissions 2026</h1>
      <p class="lead">Apply online, no paper form.</p>
      <a class="btn btn-light btn-lg" href="#">Start application</a>
    </div>
  </header>
  <main class="container py-4" id="fees">
    <div class="row g-4">
      <div class="col-md-4">
        <div class="card h-100"><div class="card-body"><h5 class="card-title">Fees</h5><p class="card-text">Rs 45,000 per year, two instalments.</p></div></div>
      </div>
      <div class="col-md-4">
        <div class="card h-100"><div class="card-body"><h5 class="card-title">Hostel</h5><p class="card-text">Separate application. Mess included.</p></div></div>
      </div>
      <div class="col-md-4">
        <div class="card h-100"><div class="card-body"><h5 class="card-title">Labs</h5><p class="card-text">Two computer labs, open 9 am to 6 pm.</p></div></div>
      </div>
    </div>
  </main>
  <footer class="bg-body-tertiary text-body-secondary text-center small py-3" id="contact">
    Riverside College, Hill Road. Office: 10 am to 4 pm.
  </footer>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
```

```output
Dark navbar, blue hero with white heading, lead text and a light button; three equal-height cards side by side from md up (stacked on phones); a light grey centred footer
```

## Why each choice

- `navbar-expand-md` folds the menu below 768px, matching the cards, which also stack below `md`.
- `h-100` stretches every card to the tallest one in the row, so uneven text does not leave ragged bottoms.
- `py-5` gives the hero generous top and bottom padding; `py-4` and `py-3` keep the rest lighter.
- Links like `href="#fees"` jump to the section with that `id`.

## Extend it

1. Add a fourth card and change each column to `col-md-6 col-lg-3`.
2. Add `card-img-top` images to the cards.
3. Add a success alert above the cards: "Last date to apply: 30 June".

> warn: Common mistake: forgetting `h-100` and then adding fixed `height` values in CSS. Fixed heights cut off text on small screens; `h-100` adapts.

> tip: In a viva, describe the page top to bottom by section (navbar, hero, grid, footer) and name the key class in each. It shows you planned the layout instead of copy-pasting.

?? h-100 on a card? | 100px height | Stretch the card to the row height* | Font size | It gives equal-height cards in a row.
?? display-5 class? | Small text | Large hero heading size* | Hidden | Display headings go from 1 (largest) to 6.
?? Three col-md-4 cards on a phone appear? | Side by side | Stacked one per row* | Hidden | Below md every col-md column is full width.

Q: How would you add a footer with social links?
A: Use a footer with a container, a row and columns, and a nav list of links inside one column. It reuses the same grid patterns as the main section, with bg-body-tertiary for a light background.
T: Projects
