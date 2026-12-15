---
id: html-forms-basic
title: Forms — input, label, button
level: 1
minutes: 11
module: Part 2: Core tags
---
Admission forms, hostel leave requests and feedback forms are the main way a website talks to students. In the PHP course you will process these forms on a server, so the HTML has to be correct first. Labels and input types are frequent viva questions.

## Key form pieces

| Piece | Purpose |
|---|---|
| `form action="..." method="post"` | Where and how the data is sent |
| `label for="id"` | Visible caption tied to one control |
| `input type="text"` | Single-line text |
| `input type="email"`, `"tel"`, `"number"`, `"date"` | Typed input with phone keyboards and checks |
| `input type="radio"` with the same `name` | Pick one option |
| `input type="checkbox"` | Tick any number of options |
| `select` + `option` | Drop-down list |
| `textarea` | Multi-line text |
| `fieldset` + `legend` | Group related controls with a title |
| `button type="submit"` | Send the form |

## Hostel admission enquiry

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Hostel Enquiry</title>
</head>
<body>
  <h1>Hostel admission enquiry</h1>
  <form action="/enquiry" method="post">
    <p>
      <label for="name">Student name</label>
      <input id="name" name="name" type="text" required />
    </p>
    <p>
      <label for="email">Email</label>
      <input id="email" name="email" type="email" required />
    </p>
    <p>
      <label for="year">Year of study</label>
      <input id="year" name="year" type="number" min="1" max="4" />
    </p>
    <fieldset>
      <legend>Room type</legend>
      <input id="single" name="room" type="radio" value="single" />
      <label for="single">Single (Rs 60,000 per year)</label>
      <input id="shared" name="room" type="radio" value="shared" checked />
      <label for="shared">Shared (Rs 40,000 per year)</label>
    </fieldset>
    <p>
      <label for="city">Home city</label>
      <select id="city" name="city">
        <option>Nagpur</option>
        <option>Indore</option>
        <option>Other</option>
      </select>
    </p>
    <p>
      <input id="mess" name="mess" type="checkbox" value="yes" />
      <label for="mess">I want the mess plan</label>
    </p>
    <button type="submit">Send enquiry</button>
  </form>
</body>
</html>
```

```output
Labelled fields for name, email and year
"Room type" box with two radio buttons, Shared selected
City drop-down, a mess plan checkbox and a Send enquiry button
Submitting with an empty name or a bad email shows a browser warning
```

## What reaches the server

Each control sends `name=value`. Here the server gets `name`, `email`, `year`, `room` (only the chosen radio), `city`, and `mess` only if the box is ticked. A control without a `name` is not sent at all.

> warn: `method="get"` puts every field in the URL, like `?name=Asha&email=...`. That is fine for a search box, but never for passwords or personal data. Use `post` for those.

> note: `id` pairs the label with the control; `name` is the key the server sees. They are often the same text, but they do different jobs. Radio buttons share one `name` but each has its own `id`.

?? What links a label to its input? | label for equal to the input id* | name equal to class | href | Clicking the label then focuses the input.
?? What does the required attribute do? | Hides the field | Browser blocks submit while it is empty* | Emails the server | It is an HTML5 client-side check.
?? Radio buttons in one group must share the same? | id | name* | value | A shared name makes them one pick-one group.

Q: Explain GET vs POST in one line each.
A: GET appends the fields to the URL, so it can be bookmarked but is visible and limited in size; POST sends the fields in the request body, which suits passwords, personal data and large inputs.
T: Forms

Q: Is HTML validation with required enough to keep bad data out?
A: No. Users can switch it off or send requests directly. It is a convenience; the server (PHP later) must validate everything again.
T: Forms
