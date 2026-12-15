---
id: html-mini-timetable
title: Mini project — weekly timetable page
level: 2
minutes: 14
module: Part 3: Semantics and layout
---
A class timetable page is one of the most common HTML practical files and mini projects. It brings together everything so far: skeleton, semantic landmarks, a data table with merged cells, links and a footer. In the CSS course you will style this exact page, so build it carefully.

## What the finished page needs

| Requirement | HTML used |
|---|---|
| Correct skeleton and tab title | DOCTYPE, `html lang`, `head`, `title` |
| Page banner and links | `header`, `nav`, `ul` |
| Timetable with a title | `table`, `caption`, `thead`, `tbody` |
| Header cells that screen readers understand | `th scope="col"` and `scope="row"` |
| A lunch break across all days | `rowspan` |
| Contact details | `footer` |

## The complete page

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>BCA Year 1 Timetable</title>
</head>
<body>
  <header>
    <h1>BCA Year 1, Section A</h1>
    <p>Hillside College of Computer Studies</p>
  </header>
  <nav>
    <ul>
      <li><a href="index.html">Home</a></li>
      <li><a href="syllabus.html">Syllabus</a></li>
    </ul>
  </nav>
  <main>
    <h2>Weekly timetable</h2>
    <table>
      <caption>Monday to Wednesday, Room 204</caption>
      <thead>
        <tr><th scope="col">Day</th><th scope="col">9 to 10</th><th scope="col">10 to 11</th><th scope="col">11 to 11:30</th><th scope="col">11:30 to 12:30</th></tr>
      </thead>
      <tbody>
        <tr><th scope="row">Mon</th><td>HTML lab</td><td>C programming</td><td rowspan="3">Break</td><td>Maths</td></tr>
        <tr><th scope="row">Tue</th><td>C programming</td><td>English</td><td>HTML lab</td></tr>
        <tr><th scope="row">Wed</th><td>Maths</td><td>Digital logic</td><td>Library</td></tr>
      </tbody>
    </table>
    <p>Lab sessions are in Computer Lab 2.</p>
  </main>
  <footer>
    <p>Class coordinator: Ms. Kavya Rao, room 110</p>
  </footer>
</body>
</html>
```

```output
Header with the class and college name, then Home and Syllabus links
Table with caption "Monday to Wednesday, Room 204"
Five columns; the Break cell stretches down Mon, Tue and Wed
Footer with the coordinator's name
```

## Build it step by step

1. Type the skeleton and check the tab title in the browser.
2. Add `header`, `nav` and `footer`, then `main` with the `h2`.
3. Write the header row first and count the columns: five.
4. Fill Monday with all five cells, using `rowspan="3"` on Break.
5. Tuesday and Wednesday get only **four** cells each, because Break already fills that column.
6. Open the page and check every row lines up.

> warn: The most common error here is writing five cells in the Tuesday and Wednesday rows. The last cell of each of those rows is pushed into a sixth column that does not exist. After a `rowspan`, leave that cell out of the rows below.

> note: The viewport meta tag is included so the page is readable on a phone; lesson 12 explains it. In the CSS course you will centre this table, colour the header row and stripe the rows.

?? Which tag gives the table a title that assistive technology reads? | h2 | caption* | nav | caption names the data table.
?? Which landmarks does this page use? | None | header, nav, main and footer* | Only table | Landmarks give the page a clear outline.
?? With `rowspan="3"` on Monday's Break cell, how many cells does Tuesday's row hold? | Five | Four* | Three | The Break cell already fills that column for Tuesday.

Q: What would you add before publishing this page on the internet?
A: Working links, a shared CSS file, a favicon, a meta description, alt text for any images, and a quick check in the W3C validator and on a phone.
T: Projects
