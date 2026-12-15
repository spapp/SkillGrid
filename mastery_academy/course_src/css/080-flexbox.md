---
id: css-flexbox
title: Flexbox layout
level: 2
minutes: 10
module: Part 3: Layout
---
Centring a login box, spacing out a navigation bar, or putting a fee amount at the far right of a row used to need ugly tricks. Flexbox does it in three lines. It is the layout tool you will use most, and "justify-content vs align-items" is a standard viva question.

## Two axes

- The **main axis** runs along `flex-direction` (a row, left to right, by default).
- The **cross axis** runs across it (top to bottom for a row).
- `justify-content` aligns items on the **main** axis; `align-items` on the **cross** axis.

| Container property | Common values | Effect |
|---|---|---|
| `display` | `flex` | Turns on flexbox for the children |
| `flex-direction` | `row`, `column` | Direction of the main axis |
| `justify-content` | `flex-start`, `center`, `space-between` | Spread along the main axis |
| `align-items` | `stretch`, `center`, `flex-start` | Position across the axis |
| `flex-wrap` | `nowrap`, `wrap` | Allow items onto new lines |
| `gap` | `1rem` | Space between items |

| Item property | Example | Effect |
|---|---|---|
| `flex` | `1` | Grow to share the free space |
| `flex-shrink` | `0` | Do not shrink below its size |
| `order` | `-1` | Change visual order (not reading order) |

## Centre a login card

```css
.page {
  min-height: 100vh;
  display: flex;
  justify-content: center;
  align-items: center;
  background: #f1f3f5;
}

.login {
  width: 320px;
  padding: 1.5rem;
  background: #fff;
  border-radius: 8px;
}
```

```output
Card centred horizontally and vertically on a full-height grey page
```

## A fee row with the amount pushed right

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Fee Summary</title>
  <link rel="stylesheet" href="fees.css" />
</head>
<body>
  <ul class="fees">
    <li class="fee-row"><span>Tuition</span><span>Rs 30,000</span></li>
    <li class="fee-row"><span>Hostel</span><span>Rs 40,000</span></li>
    <li class="fee-row total"><span>Total</span><span>Rs 70,000</span></li>
  </ul>
</body>
</html>
```

```css
.fees {
  list-style: none;
  padding: 0;
  max-width: 320px;
}

.fee-row {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 0.5rem 0;
  border-bottom: 1px solid #dee2e6;
}

.fee-row.total {
  font-weight: 700;
}
```

```output
Each row: label on the left, amount on the far right
Rows separated by thin lines; Total row in bold (30,000 + 40,000 = 70,000)
```

`space-between` puts the first item at the start, the last at the end, and shares the leftover space between them.

> warn: `align-items: center` only centres vertically if the container is taller than its items. On `.page`, that is why `min-height: 100vh` is there; without a height, there is nothing to centre within.

> tip: Use `gap` instead of margins on each item. It only adds space **between** items, so there is no extra space after the last one to remove.

?? With the default row direction, justify-content: center centres items? | Vertically | Horizontally* | Both ways | It works on the main axis, which is horizontal for a row.
?? min-height: 100vh means? | 100 pixels | At least the full viewport height* | Font height | 1vh is 1% of the viewport height.
?? Which value places the first and last items at the two ends? | center | space-between* | stretch | Leftover space goes between the items.

Q: When should you prefer grid over flex?
A: Use grid for two-dimensional layouts where rows and columns must line up together, like a gallery or a page with header, sidebar and main. Use flex for one-dimensional rows or columns such as toolbars, nav bars or centring a single box.
T: Flexbox
