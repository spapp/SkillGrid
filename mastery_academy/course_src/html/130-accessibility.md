---
id: html-accessibility
title: Accessibility essentials
level: 3
minutes: 11
module: Part 4: Quality and practice
---
In any class there may be a student who is blind and uses a screen reader, one with low vision who zooms to 200%, and one who cannot use a mouse. **Accessibility** (a11y) means your page works for all of them. Exams and project reviews now mention WCAG, the Web Content Accessibility Guidelines: contrast, labels and keyboard order.

## Quick checklist

| Check | Why it matters | How |
|---|---|---|
| `lang` on `html` | Screen reader picks the right voice | `<html lang="en">` |
| Text alternatives | Blind users hear what images show | `alt` on every informative `img` |
| Labels on inputs | Field name is announced | `label for` matching `id` |
| Real buttons and links | Work with Tab, Enter and Space | `button`, `a href` |
| Logical headings | Users jump by heading | `h1` then `h2`, no skipped levels |
| Contrast | Readable in sunlight and with low vision | At least 4.5:1 for normal text (WCAG AA) |
| Visible focus | Keyboard users see where they are | Never remove the focus outline without a replacement |
| Skip link | Jump past repeated menus | First focusable element in `body` |

## Keyboard-friendly fee page

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Fee Portal</title>
</head>
<body>
  <a href="#main">Skip to content</a>
  <header>
    <nav>
      <ul>
        <li><a href="index.html">Home</a></li>
        <li><a href="results.html">Results</a></li>
        <li><a href="hostel.html">Hostel</a></li>
      </ul>
    </nav>
  </header>
  <main id="main">
    <h1>Fee portal</h1>
    <img src="fee-chart.png" alt="Bar chart: tuition Rs 30,000, hostel Rs 40,000, exam fee Rs 2,000" width="300" height="180" />
    <form action="/pay" method="post">
      <label for="roll">Roll number</label>
      <input id="roll" name="roll" type="text" autocomplete="off" required />
      <button type="submit">Pay fees</button>
    </form>
  </main>
</body>
</html>
```

```output
First Tab press focuses "Skip to content"; Enter jumps to the main area
Next Tab goes to the Roll number field, then the Pay fees button
Screen reader reads the chart's alt text and says "Roll number, edit text, required"
```

## Test it yourself in five minutes

1. Put the mouse away and press Tab through the page. Can you reach and use everything?
2. Zoom the browser to 200%. Is all text still readable without sideways scrolling?
3. Turn on your phone's built-in screen reader and listen to the page once.
4. Check that every image, field and button is announced with a sensible name.

> warn: A `div` with a click handler is not a button. It cannot be reached with Tab and does nothing on Enter unless you add `tabindex`, a role and key handlers yourself. Use a real `button` element.

> tip: The first rule of ARIA is "do not use ARIA if a native HTML element does the job". `<button>` already has the right role, focus and keyboard behaviour built in.

?? A skip link helps users to? | Improve SEO only | Bypass repeated navigation* | Download faster | It jumps straight to the main content.
?? Why use a real button instead of a div with onclick? | They are always the same | button has built-in keyboard support and role* | div is better | Native elements come with focus, Enter and Space handling.
?? Minimum WCAG AA contrast for normal body text? | 2:1 | 4.5:1* | 10:1 | Large text may use 3:1; normal text needs 4.5:1.

Q: What is ARIA used for?
A: ARIA attributes such as `aria-label` or `aria-expanded` describe a role or state when HTML alone cannot express it, for example a custom tab panel. Use native HTML elements first and add ARIA only when needed.
T: Accessibility

Q: Why must the skip link be the first focusable element?
A: Keyboard users press Tab from the top of the page. If the skip link comes after the menu, they have already tabbed through every menu link before reaching it, which defeats its purpose.
T: Accessibility
