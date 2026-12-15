---
id: css-selectors
title: Selectors — who gets the style
level: 1
minutes: 9
module: Part 1: Start here
---
Every CSS rule begins with a selector, and most "my style is not working" problems in the lab are really selector problems. Examiners like to ask the difference between a class and an id, and between `nav a` and `nav > a`.

## Selector types

| Selector | Example | Matches |
|---|---|---|
| Type | `p` | Every `p` element |
| Class | `.notice` | Elements with `class="notice"` |
| Id | `#header` | The one element with `id="header"` |
| Descendant | `nav a` | Any `a` inside `nav`, at any depth |
| Child | `nav > ul` | `ul` that is a direct child of `nav` |
| Group | `h1, h2` | Both h1 and h2 |
| Attribute | `input[type="email"]` | Email inputs only |
| Combined | `p.notice` | A `p` that also has class notice |
| Universal | `*` | Every element (use sparingly) |

## Notice board markup

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Notices</title>
  <link rel="stylesheet" href="notices.css" />
</head>
<body>
  <h1 id="page-title">Exam notices</h1>
  <p class="notice">Hall tickets: collect from <strong>Room 12</strong>.</p>
  <p class="notice urgent">Practical exam moved to <strong>Friday</strong>.</p>
  <p>General information for all years.</p>
</body>
</html>
```

## Styling it

```css
#page-title {
  text-align: center;
}

.notice {
  background: #fff3cd;
  padding: 0.75rem;
  border-radius: 8px;
}

.notice strong {
  color: #b45309;
}

.notice.urgent {
  border-left: 6px solid #c92a2a;
}
```

```output
Centred heading
Both notices in yellow-tint boxes with rounded corners; bold words in amber-brown
Only the urgent notice gets a red bar on its left
The last paragraph stays plain
```

Note the difference: `.notice.urgent` (no space) means one element with **both** classes; `.notice .urgent` (with a space) means an `.urgent` element **inside** a `.notice`.

> warn: Do not style everything with ids. An id can be used only once per page, and its high specificity makes it hard to override later. Use classes for anything reusable.

> tip: Class names are case-sensitive. `.Notice` will not match `class="notice"`. Use lowercase names with hyphens, like `fee-card`.

?? `.notice` selects? | The element with id notice | Elements with class notice* | All strong elements | A leading dot means class.
?? Which selector has higher specificity? | .notice | #main* | p | Id beats class, and class beats element.
?? `.notice.urgent` with no space matches? | An urgent element inside a notice | One element with both classes* | Any notice | Joined selectors must all match the same element.

Q: What is the difference between the descendant selector `nav a` and the child selector `nav > a`?
A: `nav a` matches every link anywhere inside nav, even inside a ul and li. `nav > a` matches only links that are direct children of nav, so a link inside nav > ul > li is not matched.
T: Selectors
