---
id: html-document-structure
title: Document skeleton — html, head, body
level: 1
minutes: 9
module: Part 1: Start here
---
In every HTML practical exam, the examiner first checks the skeleton: DOCTYPE, `html`, `head` and `body`. Missing pieces cost easy marks, and a missing DOCTYPE can even change how the page looks. Learn this shape once and type it from memory.

## The parts of the skeleton

| Part | What it does |
|---|---|
| `<!DOCTYPE html>` | Tells the browser to use standard HTML5 mode |
| `<html lang="en">` | Root element; `lang` names the page language |
| `<head>` | Information about the page, not shown in the page area |
| `<meta charset="utf-8">` | Text encoding, so Hindi, Tamil and the rupee sign show correctly |
| `<title>` | Text in the browser tab and in bookmarks |
| `<body>` | Everything the user sees |

## Minimal valid page

```html
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <title>Fee Receipt</title>
  </head>
  <body>
    <h1>Lakeview Institute</h1>
    <p>Semester fee paid: Rs 12,500</p>
    <p>Receipt number: 4471</p>
  </body>
</html>
```

```output
Browser tab title: Fee Receipt
Heading: Lakeview Institute
Two paragraphs: the fee paid and the receipt number
```

## How the browser reads it, step by step

1. It sees `<!DOCTYPE html>` and switches to standards mode.
2. It reads `head`: sets the encoding, puts "Fee Receipt" in the tab.
3. It reads `body` from top to bottom and draws each element in order.
4. Indentation does not change the result; it only helps humans read the nesting.

## Parent, child and sibling

Elements nest inside each other like a family tree. `html` is the parent of `head` and `body`. `head` and `body` are siblings. The `h1` and both `p` elements are children of `body`. CSS and JavaScript use this tree, called the **DOM**, so clean nesting matters later.

> warn: If you leave out `<!DOCTYPE html>`, browsers switch to "quirks mode" and copy old, buggy layout rules. The page may look fine on your laptop and odd elsewhere. Always put the DOCTYPE on line 1.

> note: `<meta charset="utf-8">` should be the first thing inside `head`, so the browser knows the encoding before it reads any text.

?? Where does visible page text go? | head | body* | meta | Only body content is drawn in the page area.
?? What sets the browser tab text? | h1 | title inside head* | p | The title element lives in head.
?? What happens without `<!DOCTYPE html>`? | Page will not open | Browser uses quirks mode* | Text turns red | Quirks mode copies old browser bugs.

Q: What does `lang="en"` on the html element help with?
A: Screen readers choose the right pronunciation, search engines know the page language, and browsers can offer translation. Use `lang="hi"` for a Hindi page.
T: Structure

Q: Why is the head not shown on the page?
A: The head holds metadata: title, encoding, links to CSS files and meta tags. The browser uses it to set up the page; only body content is painted.
T: Structure
