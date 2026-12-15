---
id: bs-cards
title: Cards, badges and alerts
level: 2
minutes: 9
module: Part 3: Page patterns
---
Course tiles, faculty profiles, event posters: a **card** is the box you will reuse most in projects. **Badges** add small labels like "Free" or "3 new", and **alerts** show notices such as "Lab fee due Friday".

## Parts of a card

| Class | Holds |
|---|---|
| `card` | The outer bordered box |
| `card-img-top` | An `<img>` placed at the very top, before the body |
| `card-header` | A title strip or nav tabs above the body |
| `card-body` | Main padded area |
| `card-title`, `card-text` | Heading and paragraph inside the body |
| `card-footer` | A strip at the bottom (dates, small links) |

Images go in `card-img-top`, not in the header. The header is for a short title strip or tabs.

## Course tile with image, badge and alert

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <title>Card</title>
</head>
<body class="p-4">
  <div class="card" style="max-width: 18rem">
    <img src="c-course.png" class="card-img-top" alt="C programming lab" />
    <div class="card-body">
      <h5 class="card-title">C Programming <span class="badge text-bg-primary">Free</span></h5>
      <p class="card-text">24 lessons with labs.</p>
      <a href="#" class="btn btn-primary">Open</a>
    </div>
    <div class="card-footer text-body-secondary">Updated this week</div>
  </div>
  <div class="alert alert-warning mt-3" role="alert">Lab fee due Friday.</div>
</body>
</html>
```

```output
Card with an image on top, a title with a blue Free badge, a button and a grey footer; a yellow warning alert below with margin-top
```

## Header strip and alert variants

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <title>Alerts</title>
</head>
<body class="p-4">
  <div class="card mb-3" style="max-width: 22rem">
    <div class="card-header fw-semibold">Hostel notices <span class="badge rounded-pill text-bg-danger">3</span></div>
    <div class="card-body">
      <p class="card-text">Mess timings change from Monday.</p>
    </div>
  </div>
  <div class="alert alert-success" role="alert">Fee of Rs 45,000 received.</div>
  <div class="alert alert-danger" role="alert">Attendance below 75 percent.</div>
  <div class="alert alert-info" role="alert">Library open till 8 pm during exams.</div>
</body>
</html>
```

```output
Card whose header strip shows a title and a red pill badge 3; then green, red and light-blue alerts stacked
```

`text-bg-primary` (added in 5.2) sets a background and a readable text colour together, which is the recommended way to colour badges in 5.3.

> warn: Common mistake: putting the image inside `card-header` or inside `card-body`. Use `<img class="card-img-top">` as the first child of `card` so its corners match the card's rounded top.

> tip: Add `role="alert"` to important alerts so screen readers announce them, and always give images an `alt` text.

?? badge text-bg-primary inside a title? | Hides the title | Shows a small coloured label* | Inserts an image | Badges are inline labels.
?? alert-warning colour? | Green | Yellow caution* | Blue | Alerts use the theme colour names.
?? Where does a card's top image go? | card-header | An img with card-img-top* | card-footer | Headers are for title strips or tabs.

Q: What is the difference between card-header and card-body?
A: card-header is a separate strip at the top for a short title or nav tabs. card-body is the padded main area for the title, text and buttons. Images use card-img-top, not the header.
T: Components
