---
id: html-text-headings
title: Headings, paragraphs and emphasis
level: 1
minutes: 8
module: Part 2: Core tags
---
Headings are how a blind student's screen reader jumps through a page, and how search engines understand it. Board and university papers often ask "difference between strong and b" or "how many h1 tags". Getting headings right is also the base for good CSS later.

## The core text tags

| Tag | Meaning | Default look |
|---|---|---|
| `h1` | Main title of the page (one per page) | Largest, bold |
| `h2` to `h6` | Sub-sections, each level inside the one above | Smaller each level |
| `p` | A paragraph | Space above and below |
| `strong` | Important text | Bold |
| `em` | Stressed text (changes meaning when read aloud) | Italic |
| `br` | Line break inside text, like an address | No box |
| `hr` | Change of topic | Horizontal line |

## Cricket score update

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Inter-house Final</title>
</head>
<body>
  <h1>Inter-house Final</h1>
  <h2>First innings</h2>
  <p>House <strong>Blue</strong> scored <em>187</em> runs in 20 overs.</p>
  <h2>Second innings</h2>
  <p>House Green chased it down with 2 balls left.</p>
  <hr />
  <p>Ground office<br />Riverside College<br />Pune</p>
</body>
</html>
```

```output
Large heading: Inter-house Final
Two smaller h2 headings, each followed by a paragraph
"Blue" in bold, "187" in italic
A line, then the address on three lines
```

## Build an outline, not a font size chart

Think of headings like the contents page of a textbook:

- `h1` Inter-house Final
- `h2` First innings
- `h2` Second innings

Do not jump from `h1` to `h4` because `h4` "looks the right size". Pick the level by meaning; change the size with CSS.

> warn: Using `<br>` again and again to make space between paragraphs is a common mistake. Use separate `p` elements and set spacing with CSS margin.

> note: Viva answer: `strong` means the text is important and screen readers may stress it; `b` only makes text bold with no extra meaning. Likewise `em` means stress and `i` is just italic style.

?? How many h1 elements should one page ideally have? | Many | One main h1* | Zero | One h1 gives a clear main title for screen readers and search engines.
?? Which tag marks a paragraph? | div | p* | span | p is the paragraph element.
?? A heading after h2 that belongs inside that section should be? | h1 | h3* | h5 | Go one level deeper; do not skip levels.

Q: Why not use h1 just because it looks big?
A: Headings define the document outline that screen readers and search engines use. If you need big text, use the correct heading level and change its size with CSS.
T: Text
