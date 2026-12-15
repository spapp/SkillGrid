---
id: html-links-images
title: Links and images
level: 1
minutes: 9
module: Part 2: Core tags
---
Links join pages into a website; images make notices and portfolios readable. Practical exams nearly always ask for a "home page with a link and an image", and the alt attribute is a favourite viva question. Getting paths right is the most common lab problem.

## Anchor and image attributes

| Element | Attribute | Purpose |
|---|---|---|
| `a` | `href` | Where the link goes |
| `a` | `target="_blank"` | Open in a new tab (use sparingly) |
| `img` | `src` | Path of the image file |
| `img` | `alt` | Text read aloud, and shown if the image fails |
| `img` | `width`, `height` | Reserve space so the page does not jump while loading |

`img` is a **void element**: it has no closing tag and no content.

## Link to the syllabus and show the logo

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>BCA Department</title>
</head>
<body>
  <img src="images/logo.png" alt="Lakeview Institute logo" width="120" height="40" />
  <h1>BCA Department</h1>
  <p><a href="https://example.edu/bca-syllabus.pdf">Download BCA syllabus (PDF)</a></p>
  <p><a href="fees.html">Fee structure</a> | <a href="../index.html">College home</a></p>
  <p><a href="mailto:office@example.edu">Email the office</a></p>
  <p><a href="#contact">Jump to contact</a></p>
  <h2 id="contact">Contact</h2>
  <p>Room 12, Admin block</p>
</body>
</html>
```

```output
Logo image, or its alt text if images/logo.png is missing
Heading: BCA Department
Four links: syllabus PDF, fee page, college home, email office
A "Jump to contact" link that scrolls to the Contact heading
```

## Kinds of paths

- **Absolute URL**: full address with scheme and host, `https://example.edu/bca-syllabus.pdf`.
- **Relative path**: from the current file. `fees.html` is in the same folder; `images/logo.png` is in a sub-folder; `../index.html` is one folder up.
- **Fragment**: `#contact` jumps to the element with `id="contact"` on the same page.
- **mailto:** opens the email app with the address filled in.

> warn: Paths are case-sensitive on most web servers. `Logo.PNG` and `logo.png` are different files there, even if Windows treats them as the same. Keep file names lowercase with no spaces.

> tip: Write `alt` as if you were describing the image on the phone. For a purely decorative image, use an empty `alt=""` so screen readers skip it; for an informative image, never leave it empty.

?? Which attribute holds a link's destination? | src | href* | link | Anchors use href; images use src.
?? Why add alt to img? | Faster load | Accessibility and fallback text* | Only for SEO | Screen readers read alt, and it shows if the image breaks.
?? `../index.html` means? | Same folder | One folder up* | Root of the internet | `..` is the parent folder.

Q: What is the difference between a relative and an absolute URL?
A: An absolute URL includes the scheme and host, like `https://example.edu/fees.html`, and works from anywhere. A relative URL is resolved from the current page's location, like `fees.html` or `../index.html`, so it keeps working when you move the whole site folder.
T: Links
