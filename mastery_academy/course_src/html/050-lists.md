---
id: html-lists
title: Ordered and unordered lists
level: 1
minutes: 8
module: Part 2: Core tags
---
Lists are everywhere on college sites: exam-day checklists, lab steps, menu items and the navigation bar itself. Examiners like to ask which list type fits a situation and how to nest one list inside another. Choosing the right list also helps screen readers say "list, 3 items".

## Three list types

| List | Tags | Use when | Example |
|---|---|---|---|
| Unordered | `ul` + `li` | Order does not matter | Things to carry to the exam hall |
| Ordered | `ol` + `li` | Order matters | Steps to compile a C program |
| Description | `dl` + `dt` + `dd` | Term and its meaning | Glossary of HTML terms |

Useful `ol` attributes: `start="5"` begins counting at 5, `reversed` counts down, and `type="a"` or `type="i"` uses letters or Roman numerals.

## Exam day checklist and lab steps

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Exam Checklist</title>
</head>
<body>
  <h2>Carry to the exam hall</h2>
  <ul>
    <li>Hall ticket</li>
    <li>College ID card</li>
    <li>Two blue pens
      <ul>
        <li>One spare refill</li>
      </ul>
    </li>
  </ul>

  <h2>Lab steps for Practical 3</h2>
  <ol>
    <li>Open VS Code</li>
    <li>Save the file as <code>marks.html</code></li>
    <li>Open it in a browser</li>
  </ol>

  <h2>Glossary</h2>
  <dl>
    <dt>Tag</dt>
    <dd>A name in angle brackets, such as &lt;p&gt;.</dd>
    <dt>Attribute</dt>
    <dd>Extra information inside an opening tag.</dd>
  </dl>
</body>
</html>
```

```output
Bulleted list of three items; the pens item has an indented sub-bullet
Numbered list 1, 2, 3 of lab steps
Glossary: each term with its meaning indented below it
```

## How nesting works

1. Open the outer `li` for "Two blue pens".
2. Inside that same `li`, open a new `ul`.
3. Close the inner `ul`, then close the outer `li`.

The inner list must sit **inside an `li`**, never directly inside the outer `ul`.

> warn: Putting text or a `p` directly inside `ul` or `ol` without an `li` is invalid. The only children allowed in `ul` and `ol` are `li` elements (plus script and template).

> tip: Navigation bars are usually a `ul` of links inside `nav`. In the CSS course you will remove the bullets and lay the items in a row.

?? ul shows items with? | Numbers | Bullets* | Table borders | ul is an unordered, bulleted list.
?? Which element is a valid direct child of ul? | p | li* | div | Only li items belong directly inside ul or ol.
?? To number a list starting from 5, use? | `<ol start="5">`* | `<ul start="5">` | `<li value="first">` | The start attribute sets the first number of an ol.

Q: When should you use ol instead of ul?
A: When the order carries meaning: steps of a procedure, rankings in a quiz, or numbered questions. If you could shuffle the items without changing the meaning, use ul.
T: Lists

Q: What is a description list used for?
A: For pairs of a term and its description, such as a glossary, an FAQ, or student details like "Roll number: 21BCA07". dt holds the term and dd holds the description.
T: Lists
