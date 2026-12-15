---
id: db-sql-joins
title: SQL JOIN — combine tables
level: 2
minutes: 12
module: Part 3: SQL
---
Real data lives in **multiple tables**. **JOIN** matches rows on a key — usually a foreign key. Lab exams and placement tests both ask "find students who have not paid" or "show name with marks", and both need a join.

## Student name with marks

```sql
CREATE TABLE student (roll INTEGER PRIMARY KEY, name TEXT);
CREATE TABLE marks (roll INTEGER PRIMARY KEY, score INTEGER);
INSERT INTO student VALUES (101, 'Anita'), (102, 'Rohan');
INSERT INTO marks VALUES (101, 78), (102, 65);
SELECT s.name, m.score
FROM student s
INNER JOIN marks m ON s.roll = m.roll
ORDER BY m.score DESC;
```

```output
Anita|78
Rohan|65
```

| Join | Keeps rows when |
|---|---|
| INNER | Match exists in **both** tables |
| LEFT | All from left; nulls if no match on right |
| CROSS | Every left row with every right row |
| Self join | Table joined with itself (e.g. student and their mentor, both in student) |

## How a join works (step by step)

1. Take each row of the left table.
2. Find right-table rows where the ON condition is true.
3. INNER: output one combined row per match; no match means no output.
4. LEFT: if there is no match, still output the left row with NULLs on the right.

```sql
CREATE TABLE student (roll INTEGER PRIMARY KEY, name TEXT);
CREATE TABLE optional_lab (roll INTEGER, lab_name TEXT);
INSERT INTO student VALUES (101, 'Anita'), (102, 'Rohan');
INSERT INTO optional_lab VALUES (101, 'IoT');
SELECT s.name, o.lab_name
FROM student s
LEFT JOIN optional_lab o ON s.roll = o.roll
ORDER BY s.roll;
```

```output
Anita|IoT
Rohan|
```

## Finding the missing ones

"Students who have **not** paid the exam fee" is a LEFT JOIN followed by a NULL test (an **anti-join**):

```sql
CREATE TABLE student (roll INTEGER PRIMARY KEY, name TEXT);
CREATE TABLE exam_fee (roll INTEGER, amount INTEGER);
INSERT INTO student VALUES (101, 'Anita'), (102, 'Rohan'), (103, 'Meera');
INSERT INTO exam_fee VALUES (101, 1500), (103, 1500);
SELECT s.name FROM student s
LEFT JOIN exam_fee f ON s.roll = f.roll
WHERE f.roll IS NULL;
```

```output
Rohan
```

## Worked count: how many rows?

| Query | Left rows | Right rows | Result rows |
|---|---|---|---|
| CROSS JOIN | 3 students | 4 labs | 3 × 4 = 12 |
| INNER JOIN, each student in exactly 1 lab | 3 | 4 | 3 |
| LEFT JOIN, 1 student in no lab, others in 1 | 3 | 4 | 3 (one with NULLs) |

> warn: Joining without `ON` creates a **Cartesian product** (every row with every row) — never do that on fee tables with lakhs of rows.

> tip: Always prefix columns with a table alias (`s.roll`, `f.roll`). In an exam answer it shows exactly which table each column comes from, and it avoids "ambiguous column" errors.

?? INNER JOIN on roll returns? | Students without marks | Students who have marks rows* | Duplicate students | Only matching keys are kept.
?? LEFT JOIN keeps students? | Only with labs | All students; lab null if missing* | Neither table | It preserves the left side.
?? A CROSS JOIN of a 5-row table with an 8-row table returns how many rows? | 13 | 40* | 8 | Every row pairs with every row: 5 × 8.

Q: When do you need a bridge table?
A: For **many-to-many** links (students ↔ clubs). The bridge holds pairs of foreign keys.
T: SQL

Q: How do you find rows in one table that have no match in another?
A: LEFT JOIN the second table and keep rows where its key IS NULL. NOT EXISTS with a subquery gives the same result.
T: SQL
