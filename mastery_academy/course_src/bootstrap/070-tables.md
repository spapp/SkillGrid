---
id: bs-tables
title: Tables and list groups
level: 2
minutes: 9
module: Part 3: Page patterns
---
Marks statements, fee breakups and attendance sheets are tables. Notifications and syllabus topics are lists. Bootstrap styles both with a few classes, and a clean marks table is a common practical question.

## Table classes

| Class | Effect |
|---|---|
| `table` | Base styling: padding, horizontal lines (always required) |
| `table-striped` | Alternate row shading (zebra rows) |
| `table-bordered` | Borders on every cell |
| `table-hover` | Row highlight under the mouse |
| `table-sm` | Tighter padding |
| `table-dark` on `thead` | Dark header row |
| `table-responsive` on a wrapper `div` | Horizontal scroll on small screens |

## Marks table

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <title>Table</title>
</head>
<body class="p-4">
  <div class="table-responsive">
    <table class="table table-striped table-bordered table-hover">
      <caption>Semester 2 marks, roll 101</caption>
      <thead class="table-dark">
        <tr><th scope="col">Subject</th><th scope="col" class="text-end">Marks</th></tr>
      </thead>
      <tbody>
        <tr><td>Maths</td><td class="text-end">42</td></tr>
        <tr><td>Physics</td><td class="text-end">38</td></tr>
        <tr class="table-danger"><td>Chemistry</td><td class="text-end">29</td></tr>
      </tbody>
      <tfoot>
        <tr class="fw-bold"><td>Total</td><td class="text-end">109</td></tr>
      </tfoot>
    </table>
  </div>
</body>
</html>
```

```output
Dark header row, striped and bordered body, Chemistry row shaded red, right-aligned marks, a bold Total row of 109 and a caption below the table
```

Check the maths: 42 + 38 + 29 = 109. Row colour classes (`table-success`, `table-danger`, `table-warning`) highlight one row, here the subject below the pass mark of 35.

## List groups

A **list group** is a styled `ul` for notices, menus or syllabus topics.

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <title>List group</title>
</head>
<body class="p-4">
  <div class="list-group" style="max-width: 22rem">
    <a href="#" class="list-group-item list-group-item-action active" aria-current="true">Unit 1: Arrays</a>
    <a href="#" class="list-group-item list-group-item-action d-flex justify-content-between">Unit 2: Strings <span class="badge text-bg-secondary">4</span></a>
    <a href="#" class="list-group-item list-group-item-action">Unit 3: Pointers</a>
  </div>
</body>
</html>
```

```output
Three clickable rows; Unit 1 highlighted as active in blue; Unit 2 shows a grey badge 4 on the right
```

> warn: Common mistake: writing `table-striped` without `table`. The base `table` class must always be present, or the modifiers do nothing useful.

> note: Use `<th scope="col">` for header cells and a `<caption>` for the title. Screen readers use them to describe the table, and some examiners check for semantic HTML.

?? table-striped adds? | Sorting | Alternating row background* | Borders only | Zebra rows improve readability.
?? text-end on the marks column? | Left align | Right align* | Centre | Numbers line up better on the right.
?? Wrapping a table in table-responsive gives? | Bigger font | Horizontal scroll on small screens* | Sorting | Columns are not squashed on phones.

Q: What does list-group-item-action do?
A: It makes list rows behave like clickable items with hover and focus styles. Use it on a or button elements for settings menus, notifications and syllabus links.
T: Tables
