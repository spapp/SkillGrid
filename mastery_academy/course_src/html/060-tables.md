---
id: html-tables
title: Tables for marks and timetables
level: 1
minutes: 10
module: Part 2: Core tags
---
Marks sheets, timetables, fee structures and train schedules are all tabular data. "Create a table of student marks" is one of the most common HTML practical questions, and merged cells with `colspan` and `rowspan` show up in almost every exam.

## Table tags

| Tag | Meaning |
|---|---|
| `table` | The whole table |
| `caption` | Title of the table (first child of table) |
| `thead`, `tbody`, `tfoot` | Header, body and footer row groups |
| `tr` | One row |
| `th` | Header cell; add `scope="col"` or `scope="row"` |
| `td` | Data cell |
| `colspan="2"` | Cell spreads across 2 columns |
| `rowspan="2"` | Cell spreads down 2 rows |

## Unit test marks

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Unit Test Marks</title>
</head>
<body>
  <table>
    <caption>Unit Test 1 marks, BSc Semester 2 (out of 50)</caption>
    <thead>
      <tr><th scope="col">Student</th><th scope="col">Maths</th><th scope="col">Physics</th><th scope="col">Total</th></tr>
    </thead>
    <tbody>
      <tr><th scope="row">Ananya</th><td>42</td><td>38</td><td>80</td></tr>
      <tr><th scope="row">Rohit</th><td>35</td><td>44</td><td>79</td></tr>
    </tbody>
    <tfoot>
      <tr><th scope="row">Class average</th><td>38.5</td><td>41</td><td>79.5</td></tr>
    </tfoot>
  </table>
</body>
</html>
```

```output
Caption above the table
Header row: Student, Maths, Physics, Total
Ananya 42 38 80, Rohit 35 44 79
Footer row: Class average 38.5 41 79.5
```

Check the numbers: Ananya 42 + 38 = 80, Rohit 35 + 44 = 79, Maths average (42 + 35) / 2 = 38.5, Physics average (38 + 44) / 2 = 41.

## Merging cells

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Lab Slots</title>
</head>
<body>
  <table>
    <caption>Monday lab slots</caption>
    <tr><th scope="col">Time</th><th scope="col">Batch A</th><th scope="col">Batch B</th></tr>
    <tr><td>9 to 10</td><td colspan="2">Common lecture in Hall 1</td></tr>
    <tr><td>10 to 11</td><td rowspan="2">Physics lab</td><td>Chemistry lab</td></tr>
    <tr><td>11 to 12</td><td>Maths tutorial</td></tr>
  </table>
</body>
</html>
```

```output
Row 9 to 10: one cell across both batches
Physics lab cell spans the 10 to 11 and 11 to 12 rows for Batch A
```

In the last row there are only two `td` cells, because the `rowspan` cell above already fills Batch A.

> warn: The most common mistake is a wrong cell count after `colspan` or `rowspan`. Count columns in every row: each row must add up to the same total, or the table shifts.

> tip: Use tables only for data. For page layout, use CSS grid or flexbox; layout tables confuse screen readers.

?? th vs td? | th is a header cell, td is a data cell* | They are the same | th only in tbody | Browsers also bold and centre th by default.
?? Which tag makes a row? | td | tr* | table | tr groups the cells of one row.
?? A cell with `colspan="3"` takes the place of? | 3 rows | 3 columns* | 3 tables | colspan spreads across columns.

Q: Why not use a table for the whole page layout?
A: Layout tables make screen readers announce rows and columns that mean nothing, and they are hard to change for mobile. Use CSS grid or flexbox for layout and keep tables for real data.
T: Tables
