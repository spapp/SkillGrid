---
id: css-mini-timetable
title: Mini project — style the HTML timetable
level: 2
minutes: 14
module: Part 3: Layout
---
In the HTML course you built a BCA Year 1 timetable page. Now you style it for a practical submission: a coloured header row, zebra stripes, a highlighted break, a neat banner and a table that scrolls instead of breaking on a phone. This one file uses almost every topic from Parts 2 and 3.

## What each part of the stylesheet does

| Goal | Properties used |
|---|---|
| Clean base font and page spacing | `font-family`, `line-height`, `margin`, `padding` |
| Banner and nav in a row | `display: flex`, `gap`, `list-style: none` |
| Table card in the centre | `max-width`, `margin: auto`, `box-shadow` |
| Readable cells | `border-collapse`, `padding`, `border` |
| Header and row headers | `background`, `color`, `text-align` |
| Zebra rows and break cell | `:nth-child(even)`, a class |
| Phone friendly | `overflow-x: auto` wrapper |

## HTML hooks to add

Add a wrapper div and one class to the page from the HTML course:

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>BCA Year 1 Timetable</title>
  <link rel="stylesheet" href="timetable.css" />
</head>
<body>
  <header><h1>BCA Year 1, Section A</h1></header>
  <nav><ul><li><a href="index.html">Home</a></li><li><a href="syllabus.html">Syllabus</a></li></ul></nav>
  <main>
    <div class="table-wrap">
      <table>
        <caption>Monday to Wednesday, Room 204</caption>
        <thead><tr><th scope="col">Day</th><th scope="col">9 to 10</th><th scope="col">10 to 11</th><th scope="col">11 to 11:30</th><th scope="col">11:30 to 12:30</th></tr></thead>
        <tbody>
          <tr><th scope="row">Mon</th><td>HTML lab</td><td>C programming</td><td class="break" rowspan="3">Break</td><td>Maths</td></tr>
          <tr><th scope="row">Tue</th><td>C programming</td><td>English</td><td>HTML lab</td></tr>
          <tr><th scope="row">Wed</th><td>Maths</td><td>Digital logic</td><td>Library</td></tr>
        </tbody>
      </table>
    </div>
  </main>
</body>
</html>
```

## timetable.css

```css
*,
*::before,
*::after {
  box-sizing: border-box;
}

body {
  font-family: system-ui, sans-serif;
  line-height: 1.5;
  margin: 0;
  padding: 1.5rem;
  background: #f8f9fa;
  color: #212529;
}

header h1 {
  margin: 0 0 0.5rem;
  color: #364fc7;
}

nav ul {
  display: flex;
  gap: 1rem;
  list-style: none;
  padding: 0;
}

.table-wrap {
  max-width: 640px;
  margin: 0 auto;
  overflow-x: auto;
}

table {
  border-collapse: collapse;
  width: 100%;
  background: #fff;
  box-shadow: 0 2px 8px rgb(0 0 0 / 0.08);
}

caption {
  font-weight: 700;
  padding: 0.5rem;
}

th,
td {
  padding: 10px 14px;
  border: 1px solid #dee2e6;
  text-align: left;
}

thead th {
  background: #364fc7;
  color: #fff;
}

tbody tr:nth-child(even) {
  background: #edf2ff;
}

td.break {
  background: #fff3bf;
  text-align: center;
  font-weight: 700;
}
```

```output
Light grey page with a blue heading and nav links in a row
White table card, centred, up to 640px wide, with a soft shadow
Blue header row with white text; Tuesday's row tinted pale blue
Break cell in pale yellow, bold and centred down all three days
On a narrow phone the table scrolls sideways inside its box instead of squashing
```

## Build order

1. Link the stylesheet and set the base `body` styles. Refresh.
2. Style the table and cells; check borders are single lines.
3. Add the header colour, stripes and the break cell.
4. Shrink the browser to phone width and check the sideways scroll.

> warn: A common mistake is fixing the table itself at `width: 640px`. On a 375px phone it then sticks out of the page and the whole page scrolls sideways. Give the wrapper a `max-width` and `overflow-x: auto`, and let the table be `width: 100%` inside it.

> tip: Viva point: the stripe colour is set on the `tr`, while `td.break` colours the cell itself. A cell's own background paints on top of its row's background, so the Break cell stays yellow down all three rows. This is painting order, not a specificity contest, because the two rules target different elements.

?? What colours does the header row use? | Black on white | White text on blue* | Hidden | thead th sets a blue background and white text.
?? Which rows get the pale blue tint? | Every row | Even rows in tbody* | Only the header | tbody tr:nth-child(even) targets rows 2, 4 and so on.
?? What does overflow-x: auto on the wrapper do on a narrow screen? | Hides the table | Lets the table scroll sideways* | Shrinks the text | The wrapper scrolls instead of the whole page breaking.

Q: Where would you keep these rules in a real site?
A: In an external timetable.css (or the site's main stylesheet) linked from every timetable page. The HTML keeps only the semantic table and a few class hooks, so changing the colours means editing one file.
T: Projects
