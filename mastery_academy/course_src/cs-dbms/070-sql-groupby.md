---
id: db-sql-groupby
title: GROUP BY and aggregates
level: 2
minutes: 11
module: Part 3: SQL
---
**Aggregate** functions summarise many rows: `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`. Use **GROUP BY** when you want one result **per group**. Reports like "total fee collected per branch" or "branches with more than 60 students" are always GROUP BY questions.

## Average marks per branch

```sql
CREATE TABLE result (
  roll INTEGER,
  branch TEXT,
  score INTEGER
);
INSERT INTO result VALUES (1, 'CSE', 80), (2, 'CSE', 70), (3, 'ECE', 90);
SELECT branch, AVG(score) AS avg_score
FROM result
GROUP BY branch
ORDER BY branch;
```

```output
CSE|75.0
ECE|90.0
```

## What GROUP BY does (worked step table)

| Step | Rows after the step |
|---|---|
| 1. FROM result | (1, CSE, 80), (2, CSE, 70), (3, ECE, 90) |
| 2. GROUP BY branch | CSE: {80, 70} — ECE: {90} |
| 3. AVG per group | CSE: (80 + 70) / 2 = 75.0 — ECE: 90 / 1 = 90.0 |
| 4. ORDER BY branch | CSE first, then ECE |

## Aggregate cheat sheet

| Function | Returns | NULLs |
|---|---|---|
| `COUNT(*)` | Number of rows | Counted |
| `COUNT(col)` | Number of non-NULL values | Skipped |
| `SUM`, `AVG` | Total, mean | Skipped |
| `MIN`, `MAX` | Smallest, largest | Skipped |

**HAVING** filters **groups** (like WHERE, but after grouping):

```sql
CREATE TABLE result (
  roll INTEGER,
  branch TEXT,
  score INTEGER
);
INSERT INTO result VALUES (1, 'CSE', 80), (2, 'CSE', 70), (3, 'ECE', 90);
SELECT branch, COUNT(*) AS cnt
FROM result
GROUP BY branch
HAVING COUNT(*) >= 2;
```

```output
CSE|2
```

## NULLs change COUNT and AVG

Meera was absent, so her score is NULL:

```sql
CREATE TABLE result (roll INTEGER, branch TEXT, score INTEGER);
INSERT INTO result VALUES (1, 'CSE', 80), (2, 'CSE', 70), (4, 'CSE', NULL);
SELECT COUNT(*), COUNT(score), SUM(score), AVG(score) FROM result;
```

```output
3|2|150|75.0
```

Three rows exist, but only two scores. AVG is 150 / 2 = 75.0, not 150 / 3 = 50.0, because the NULL is skipped.

> warn: `WHERE COUNT(*) >= 2` is an error. WHERE runs before groups exist, so aggregates belong in **HAVING**. Use WHERE for row conditions (`score > 40`) and HAVING for group conditions.

> note: Every column in SELECT must either be in **GROUP BY** or inside an aggregate — otherwise the DBMS does not know which row's value to show.

?? AVG(score) with GROUP BY branch gives? | One number for whole table | One average per branch* | Only CSE | Rows are partitioned by branch.
?? HAVING vs WHERE? | Same thing | HAVING filters groups after GROUP BY* | HAVING before WHERE | WHERE filters rows first.
?? Scores are 80, 70 and NULL. What does AVG(score) return? | 50.0 | 75.0* | NULL | AVG skips NULLs, so it is 150 divided by 2.

Q: Why use COUNT(*) instead of COUNT(column)?
A: `COUNT(*)` counts rows; `COUNT(column)` ignores NULLs in that column — pick based on whether NULL means "unknown" or "not applicable".
T: SQL
