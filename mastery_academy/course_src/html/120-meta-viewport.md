---
id: html-meta-viewport
title: Meta tags, charset and viewport
level: 2
minutes: 9
module: Part 3: Semantics and layout
---
Most students open college sites on a phone. Without one meta tag, your page shows up tiny and zoomed out on mobile. Other meta tags decide whether Hindi text shows correctly and what appears when someone shares your link in a class chat group.

## Common head tags

| Tag | What it does |
|---|---|
| `<meta charset="utf-8">` | Unicode text: Hindi, Tamil, the rupee sign ₹, emoji |
| `<meta name="viewport" content="width=device-width, initial-scale=1">` | Phone uses its real width instead of pretending to be a 980px desktop |
| `<meta name="description" content="...">` | One-line summary that search results may show |
| `<link rel="stylesheet" href="styles.css">` | Connects your CSS file |
| `<link rel="icon" href="favicon.png">` | Small icon in the browser tab |
| `<meta property="og:title" content="...">` | Title in link previews on social and chat apps |

## Mobile-friendly head

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Free HTML Notes | Riverside College</title>
  <meta name="description" content="Free HTML notes and practice questions for BCA and BSc students." />
  <meta property="og:title" content="Free HTML Notes" />
  <meta property="og:description" content="Notes and practice questions for first-year students." />
  <meta property="og:image" content="https://example.edu/images/notes-cover.png" />
  <link rel="icon" href="favicon.png" />
  <link rel="stylesheet" href="styles.css" />
</head>
<body>
  <h1>HTML notes</h1>
  <p>हिंदी में भी नोट्स उपलब्ध हैं। Fee for printed copy: ₹50.</p>
</body>
</html>
```

```output
Text is readable on a phone without pinching
Hindi sentence and the ₹ sign display correctly
Tab shows the favicon and the title
A shared link shows the og:title, description and image in the preview card
```

## What the viewport tag changes

1. Without it, a phone lays the page out about 980px wide, then shrinks it to fit the screen, so text looks tiny.
2. With `width=device-width`, the layout width equals the phone's own width (for example 390 CSS pixels).
3. `initial-scale=1` starts at 100% zoom.
4. Your CSS media queries in the next course only work properly once this is in place.

> warn: Do not add `maximum-scale=1` or `user-scalable=no` to stop zooming. Students with low vision need to pinch-zoom, and blocking it is an accessibility failure.

> tip: Keep the description to one honest sentence, around 150 characters. Stuffing it with keywords does not help and looks bad in search results.

?? The viewport meta tag mainly fixes? | Printer layout | Scaling on mobile screens* | SQL injection | width=device-width makes phones use their real width.
?? charset utf-8 allows? | Only English letters | Unicode text including Hindi and the ₹ sign* | Running .exe files | UTF-8 covers almost every script in use.
?? Which tags control a link's preview card in chat apps? | Open Graph og tags* | h1 tags | alt text | og:title, og:description and og:image build the preview.

Q: Why are Open Graph tags useful?
A: They control the title, description and image shown when someone shares your page link on social media or chat apps. Without them, the app guesses and the preview may look broken.
T: Meta
