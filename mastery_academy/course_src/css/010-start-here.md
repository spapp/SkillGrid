---
id: css-start-here
title: Start here — CSS paints the page
level: 1
minutes: 8
module: Part 1: Start here
---
A plain HTML page looks like a typed exam answer: black text, blue links, no layout. CSS turns it into the college site you actually want to use. Web designing practicals almost always ask you to "style the page using an external stylesheet", and the word "cascading" is a favourite viva question.

**CSS** (Cascading Style Sheets) controls **how** HTML looks: colours, fonts, spacing and layout. HTML is the skeleton; CSS is the skin and furniture.

## Anatomy of a rule

```
selector { property: value; }
h1       { color: navy;     }
```

- The **selector** picks which elements to style.
- Each **declaration** is a property and a value, ending with a semicolon.
- Declarations sit inside curly braces `{ }`.

## Three ways to add CSS

| Method | Where it goes | When to use |
|---|---|---|
| External file | `<link rel="stylesheet" href="styles.css">` in `head` | Real projects; one file styles every page |
| Internal | `<style>` element in `head` | Single-page demos |
| Inline | `style=""` attribute on one tag | Quick test only |

## Page and stylesheet together

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Canteen Menu</title>
  <link rel="stylesheet" href="styles.css" />
</head>
<body>
  <h1>Sunrise College Canteen</h1>
  <p>Masala dosa: Rs 40</p>
  <p>Veg thali: Rs 70</p>
</body>
</html>
```

```css
body {
  font-family: system-ui, sans-serif;
  line-height: 1.5;
  color: #1a1a1a;
  margin: 2rem;
}

h1 {
  color: #b45309;
}
```

```output
Page uses the system font with comfortable line spacing and a 2rem margin
Heading in dark orange; menu lines in near-black text
```

Save the CSS as `styles.css` in the same folder as the HTML file. Refresh the browser after each change.

## How the browser applies it

1. It reads the HTML and finds the `link` tag.
2. It downloads `styles.css`.
3. For every element, it collects all rules whose selector matches.
4. If two rules set the same property, the cascade picks a winner (more in the specificity lesson).

> warn: A missing semicolon breaks the next declaration too. `color: red background: yellow;` is read as one invalid value, so neither property applies. End every declaration with `;`.

> tip: If a style does not show, check the `href` path first, then open the browser's DevTools (F12) and look at the Styles panel to see which rules matched.

?? CSS mainly controls? | Database | Presentation* | Server routing | CSS handles look and layout.
?? Best practice for a site with many pages? | Inline styles only | One external stylesheet* | A style attribute on every word | One CSS file is reused by every page.
?? In `h1 { color: navy; }`, what is `color`? | Selector | Property* | Value | color is the property; navy is its value.

Q: What does "cascading" mean in CSS?
A: Styles can come from the browser's defaults, your stylesheets and inline styles. When several rules set the same property on an element, the cascade decides the winner using origin and importance, specificity, and finally source order.
T: Start here
