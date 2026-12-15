---
id: html-div-span
title: div, span and grouping
level: 2
minutes: 8
module: Part 3: Semantics and layout
---
Sometimes no semantic tag fits: you just need a box to colour, or a single word to highlight. That is what `div` and `span` are for. "Block vs inline elements" is a classic two-mark question, and `class` and `id` are what CSS and JavaScript hook onto.

## Block vs inline

| | Block (`div`, `p`, `h1`, `ul`, `table`) | Inline (`span`, `a`, `strong`, `em`, `img`) |
|---|---|---|
| Starts on a new line | Yes | No, flows inside text |
| Default width | Full width of the parent | Only as wide as its content |
| Can contain | div: block and inline elements; p and h1–h6: only text and inline elements | Text and other inline elements |
| Typical use | Sections, cards, wrappers | Words or phrases inside a sentence |

## class and id

- `class` can be shared by many elements, and one element can have several: `class="notice urgent"`.
- `id` must be **unique** on the page. Use it for link targets (`#results`) and one-off hooks.

## A notice board

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Notice Board</title>
</head>
<body>
  <h1>Notice board</h1>
  <div class="notice urgent">
    <p>Semester exam on <span class="date">12 December</span> in Hall A.</p>
    <p>Reporting time: <span class="time">9:30 am</span>.</p>
  </div>
  <div class="notice" id="library">
    <p>Library closes at <span class="time">6 pm</span> this week.</p>
  </div>
  <p><a href="#library">Go to the library notice</a></p>
</body>
</html>
```

```output
Two notice blocks stacked one below the other
Dates and times look like normal text for now; CSS will colour the spans
The link scrolls to the library notice
```

Without CSS, `div` and `span` change nothing you can see. They only group content so that a rule like `.urgent { border: 2px solid red; }` can style it in the next course.

## Decision list

1. Is there a semantic tag for it (`nav`, `article`, `strong`, `time`)? Use that.
2. Is it a box around blocks, only for styling? Use `div`.
3. Is it a few words inside a sentence, only for styling? Use `span`.

> warn: Do not nest a block inside an inline element, like `<span><div>...</div></span>`. It is invalid and browsers may move things around. Also avoid "div soup": ten wrapper divs where one or a semantic tag would do.

> note: Viva tip: `div` and `span` have no meaning of their own. That is exactly why they are useful as neutral hooks, and why they should be your last choice, not your first.

?? span is? | A block container | An inline container* | A heading | span groups text inside a line.
?? The class attribute is used for? | JavaScript only | Hooks for CSS and JavaScript* | Encryption | Style sheets and scripts select elements by class.
?? How many elements may share one id on a page? | Any number | Only one* | Two | ids must be unique within a page.

Q: What is the difference between a block and an inline element?
A: A block element starts on a new line and stretches across the full width of its parent, like p or div. An inline element sits inside a line of text and is only as wide as its content, like span, a or em.
T: Layout
