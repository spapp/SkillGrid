---
id: bs-modal-collapse
title: Modal and collapse (bundle JS)
level: 3
minutes: 11
module: Part 4: Interactive components
---
An FAQ page where answers open on click, or a "Confirm fee payment?" pop-up, makes a project feel finished. Bootstrap gives both with HTML attributes only: no JavaScript file of your own.

## Two interactive components

| Component | What it does | Trigger attributes |
|---|---|---|
| **Collapse** | Shows or hides a block in place | `data-bs-toggle="collapse"` and `data-bs-target="#id"` |
| **Modal** | Opens a dialog over the page with a dark backdrop | `data-bs-toggle="modal"` and `data-bs-target="#id"` |
| Close button inside a modal | Closes it | `data-bs-dismiss="modal"` |

Both need `bootstrap.bundle.min.js`. The CSS alone draws them, but nothing opens or closes.

## FAQ with collapse

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <title>Collapse</title>
</head>
<body class="p-4">
  <p>
    <button class="btn btn-primary" type="button" data-bs-toggle="collapse" data-bs-target="#faq1" aria-expanded="false" aria-controls="faq1">
      Fee deadline?
    </button>
  </p>
  <div class="collapse" id="faq1">
    <div class="card card-body">Pay by 15 July to avoid a late fine of Rs 500.</div>
  </div>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
```

```output
A blue button; clicking it slides open a card with the fee deadline, clicking again hides it
```

## Confirm payment with a modal

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <title>Modal</title>
</head>
<body class="p-4">
  <button type="button" class="btn btn-success" data-bs-toggle="modal" data-bs-target="#payModal">Pay hostel fee</button>
  <div class="modal fade" id="payModal" tabindex="-1" aria-labelledby="payTitle" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
      <div class="modal-content">
        <div class="modal-header">
          <h1 class="modal-title fs-5" id="payTitle">Confirm payment</h1>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
        <div class="modal-body">Pay Rs 18,000 for Semester 3 hostel?</div>
        <div class="modal-footer">
          <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
          <button type="button" class="btn btn-success">Pay now</button>
        </div>
      </div>
    </div>
  </div>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
```

```output
A green button; clicking it fades in a centred dialog with a title, close X, message and Cancel / Pay now buttons over a dark backdrop
```

## Modal structure, outside in

1. `modal fade` with an `id`: the hidden wrapper (`fade` adds the animation).
2. `modal-dialog`: sets width and position (`modal-dialog-centered` centres it vertically).
3. `modal-content`: the white box.
4. `modal-header`, `modal-body`, `modal-footer`: the three strips.

Put the modal markup near the end of `body`, not inside a navbar or a card, so its positioning is not affected by parent styles.

> warn: Common mistake: mixing Bootstrap 4 code. Bootstrap 4 used `data-toggle` and `data-target`; Bootstrap 5 needs `data-bs-toggle` and `data-bs-target`, or nothing happens.

> tip: `aria-labelledby` on the modal should point to the title's `id`, and `aria-label="Close"` describes the X button. These small attributes earn accessibility marks.

?? data-bs-target points to? | The button id | The id of the panel or modal to open* | A CSS file | It is a selector such as #faq1.
?? Without the bundle script? | Nothing renders | The page looks right but toggles do not run* | Page is blank | JS powers the behaviour, CSS the looks.
?? Which attribute closes a modal from a button inside it? | data-bs-close | data-bs-dismiss="modal"* | onclick="close" | dismiss tells Bootstrap which component to hide.

Q: Should you learn full JavaScript before using Bootstrap JS components?
A: It helps but is not required at syllabus level. Understand the data-bs attributes first; learn JavaScript later when you need custom logic such as opening a modal after a form check.
T: Interactive
