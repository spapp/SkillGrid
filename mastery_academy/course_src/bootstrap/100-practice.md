---
id: bs-practice-problems
title: Practice — 10 Bootstrap drills
level: 3
minutes: 25
module: Part 4: Interactive components
---
Lab exams give you 30 to 45 minutes and a blank editor. These ten drills match the kind of questions set in web-technology practicals. Try each one yourself first, then compare with the solutions below.

## How to work

| Step | What to do |
|---|---|
| 1 | Copy the starter page from lesson 1 (CSS link in `head`, bundle script before `</body>`) |
| 2 | Paste each solution snippet inside `<body>` |
| 3 | Open the file in a browser and resize the window to test phone and laptop widths |

Difficulty: (E) easy, (M) medium, (H) harder.

## Problems

1. (E) Two-column row: photo left, text right from `md` up; stacked on phones. Hint: `row` with two `col-md-6`.
2. (E) A primary button and a danger outline button side by side with a gap. Hint: spacing utility `ms-2`.
3. (E) Striped table of three friends and their hostel room numbers. Hint: `table table-striped`.
4. (M) Navbar with brand and two links, dark theme, working toggler. Hint: `data-bs-theme="dark"`, matching `id`.
5. (M) Row of three course cards, each in `col-lg-4` (the grid replaces the old card-deck). Hint: `row g-4`, `h-100`.
6. (E) Success alert "Payment received". Hint: `alert alert-success` with `role`.
7. (M) Login form: email, password, "Remember me" checkbox. Hint: `form-control`, `form-check`.
8. (E) A "New" badge next to a nav link. Hint: `badge text-bg-danger`.
9. (H) FAQ with two collapse questions that open independently. Hint: two different ids.
10. (H) Viva: why are Bootstrap breakpoints mobile-first, and how do you change the primary colour?

> warn: Common mistake in practicals: copying a Bootstrap 4 snippet from the internet (`card-deck`, `data-toggle`, `navbar-dark`, `text-muted`). These are removed or deprecated in 5.3 and lose marks.

> tip: Test every page at about 375px wide (phone) and 1280px wide (laptop) before you call the examiner. Most layout bugs show up only at one of the two widths.

## Solutions

**1. Photo and text**

```html
<div class="container">
  <div class="row g-3 align-items-center">
    <div class="col-md-6"><img src="campus.jpg" class="img-fluid rounded" alt="Riverside campus" /></div>
    <div class="col-md-6"><h2>Our campus</h2><p>Ten acres, two labs, one big canteen.</p></div>
  </div>
</div>
```

`img-fluid` keeps the photo inside its column at any width.

**2. Two buttons**

```html
<button type="button" class="btn btn-primary">Save</button>
<button type="button" class="btn btn-outline-danger ms-2">Delete</button>
```

**3. Striped table**

```html
<table class="table table-striped">
  <thead><tr><th scope="col">Name</th><th scope="col">Room</th></tr></thead>
  <tbody>
    <tr><td>Ravi</td><td>B-104</td></tr>
    <tr><td>Anita</td><td>G-212</td></tr>
    <tr><td>Imran</td><td>B-118</td></tr>
  </tbody>
</table>
```

**4. Dark navbar**

```html
<nav class="navbar navbar-expand-lg bg-dark" data-bs-theme="dark">
  <div class="container">
    <a class="navbar-brand" href="#">Riverside</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#p4nav" aria-controls="p4nav" aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="p4nav">
      <ul class="navbar-nav">
        <li class="nav-item"><a class="nav-link" href="#">Courses</a></li>
        <li class="nav-item"><a class="nav-link" href="#">Fees</a></li>
      </ul>
    </div>
  </div>
</nav>
```

**5. Three course cards**

```html
<div class="container">
  <div class="row g-4">
    <div class="col-lg-4"><div class="card h-100"><div class="card-body"><h5 class="card-title">HTML</h5><p class="card-text">12 lessons</p></div></div></div>
    <div class="col-lg-4"><div class="card h-100"><div class="card-body"><h5 class="card-title">CSS</h5><p class="card-text">14 lessons</p></div></div></div>
    <div class="col-lg-4"><div class="card h-100"><div class="card-body"><h5 class="card-title">PHP</h5><p class="card-text">18 lessons</p></div></div></div>
  </div>
</div>
```

```output
Three equal-height cards in one row from 992px up; stacked on smaller screens
```

**6. Success alert**

```html
<div class="alert alert-success" role="alert">Payment received</div>
```

```output
Green success alert banner with the message text
```

**7. Login form**

```html
<form style="max-width: 340px">
  <div class="mb-3"><label class="form-label" for="em">Email</label><input class="form-control" id="em" type="email" /></div>
  <div class="mb-3"><label class="form-label" for="pw">Password</label><input class="form-control" id="pw" type="password" /></div>
  <div class="mb-3 form-check"><input class="form-check-input" id="rem" type="checkbox" /><label class="form-check-label" for="rem">Remember me</label></div>
  <button class="btn btn-primary w-100" type="submit">Log in</button>
</form>
```

**8. Badge on a nav link**

```html
<ul class="nav">
  <li class="nav-item"><a class="nav-link" href="#">Results <span class="badge text-bg-danger">New</span></a></li>
</ul>
```

**9. Two independent FAQs**

```html
<button class="btn btn-link" type="button" data-bs-toggle="collapse" data-bs-target="#q1" aria-expanded="false" aria-controls="q1">Hostel curfew?</button>
<div class="collapse" id="q1"><div class="card card-body">Gates close at 9:30 pm.</div></div>
<button class="btn btn-link" type="button" data-bs-toggle="collapse" data-bs-target="#q2" aria-expanded="false" aria-controls="q2">Mess fee?</button>
<div class="collapse" id="q2"><div class="card card-body">Rs 3,200 per month.</div></div>
```

Each button targets its own id, so opening one does not close the other.

**10. Viva answer.** Mobile-first means classes without an infix apply to every width, and `md`, `lg` and so on add rules only from that width upwards (CSS `min-width` media queries). You design the phone layout first and enhance for bigger screens, which matches how most students actually open college sites. To change the primary colour: with Sass, set `$primary` before importing Bootstrap and recompile. With the CDN CSS, override `--bs-primary` and `--bs-primary-rgb` on `:root` (used by utilities like `text-primary` and `bg-primary`), and set the button variables after Bootstrap's link:

```css
:root {
  --bs-primary: #6f42c1;
  --bs-primary-rgb: 111, 66, 193;
}
.btn-primary {
  --bs-btn-bg: #6f42c1;
  --bs-btn-border-color: #6f42c1;
}
```

`#6f42c1` is red 111, green 66, blue 193, so the hex and the rgb triple describe the same purple.

?? alert-success colour? | Red error | Green success* | Grey | Alert names follow theme colours.
?? Bootstrap 5 toggle attribute prefix? | data-toggle | data-bs-toggle* | on-click | The bs namespace was added in v5.
?? What replaced card-deck in Bootstrap 5? | card-group only | The grid: a row with col classes* | It still works | card-deck was removed in v5.

Q: How do you customise Bootstrap's primary colour?
A: With Sass, set $primary before importing Bootstrap and recompile. With the CDN CSS, override --bs-primary and --bs-primary-rgb on :root for utilities, and set .btn-primary variables such as --bs-btn-bg and --bs-btn-border-color in a stylesheet linked after Bootstrap.
T: Practice
