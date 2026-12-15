---
id: bs-forms
title: Bootstrap forms
level: 1
minutes: 10
module: Part 2: Layout and components
---
Admission enquiry, hostel request, library book renewal: most college mini projects start with a form. Bootstrap makes labels and inputs line up neatly and shows red or green validation messages with almost no CSS.

## The form classes you need

| Class | Put it on | Effect |
|---|---|---|
| `mb-3` | wrapper `div` | Space below each field |
| `form-label` | `<label>` | Consistent label spacing |
| `form-control` | `<input>`, `<textarea>` | Full-width, rounded text box |
| `form-select` | `<select>` | Styled dropdown |
| `form-check`, `form-check-input`, `form-check-label` | checkbox or radio | Aligned box and text |
| `is-invalid` / `is-valid` | input | Red or green border |
| `invalid-feedback` | `div` after the input | Error text, shown only when the input is invalid |

## Admission enquiry

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <title>Form</title>
</head>
<body class="p-4">
  <form class="mx-auto" style="max-width: 360px">
    <div class="mb-3">
      <label class="form-label" for="name">Student name</label>
      <input class="form-control" id="name" type="text" required />
    </div>
    <div class="mb-3">
      <label class="form-label" for="course">Course</label>
      <select class="form-select" id="course">
        <option>BCA</option>
        <option>BSc CS</option>
      </select>
    </div>
    <div class="mb-3 form-check">
      <input class="form-check-input" id="hostel" type="checkbox" />
      <label class="form-check-label" for="hostel">I need a hostel seat</label>
    </div>
    <button class="btn btn-success w-100" type="submit">Apply</button>
  </form>
</body>
</html>
```

```output
Stacked labelled fields, a styled dropdown, an aligned checkbox and a full-width green Apply button inside a narrow centred form
```

## Showing a validation message

Your PHP or JavaScript decides a field is wrong; Bootstrap only displays it. Add `is-invalid` to the input and the next `invalid-feedback` div becomes visible.

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <title>Validation</title>
</head>
<body class="p-4">
  <form style="max-width: 360px">
    <div class="mb-3">
      <label class="form-label" for="mobile">Mobile number</label>
      <input class="form-control is-invalid" id="mobile" type="tel" value="98765" />
      <div class="invalid-feedback">Enter a 10-digit mobile number.</div>
    </div>
    <div class="form-floating mb-3">
      <input class="form-control is-valid" id="email" type="email" placeholder="name@example.com" value="ravi@riverside.edu" />
      <label for="email">College email</label>
    </div>
  </form>
</body>
</html>
```

```output
Mobile box with red border and red error text below it; a floating-label email box with a green border
```

A `form-floating` wrapper puts the label inside the box. The input must come before the label and must have a `placeholder`, or the label will not float correctly.

> warn: Common mistake: trusting the browser's `required` and `is-valid` as security. Anyone can bypass the browser, so the server (PHP) must validate every field again.

> tip: Always link `for` on the label to the input's `id`. Clicking the label then focuses the field, and screen readers read the label aloud.

?? form-select styles? | textarea | A dropdown select* | checkbox | It gives the native select a Bootstrap look.
?? w-100 on a button? | Small text | Full width* | Hidden | Common on mobile forms.
?? When is invalid-feedback text visible? | Always | When the input before it has is-invalid* | Only in dark mode | Bootstrap hides it until the input is marked invalid.

Q: What are floating labels in Bootstrap 5?
A: A form-floating wrapper places the label inside the input, and it shrinks upward when you type. The input needs a placeholder and must come before its label. It suits compact login screens.
T: Forms
