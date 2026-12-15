---
id: db-sql-select
title: SQL — SELECT, WHERE, ORDER BY
level: 2
minutes: 11
module: Part 3: SQL
---
**SQL** reads and changes data. Start with **SELECT** — it never deletes rows by itself (safe to practice). Almost every lab exam starts with "display the details of students whose…", so this is the query you will write most.

## Filter canteen bills above ₹100

```sql
CREATE TABLE canteen_bill (
  bill_id INTEGER PRIMARY KEY,
  roll INTEGER,
  items TEXT,
  total REAL
);
INSERT INTO canteen_bill VALUES (1, 101, 'dosa+chai', 85.0);
INSERT INTO canteen_bill VALUES (2, 102, 'thali', 120.0);
INSERT INTO canteen_bill VALUES (3, 101, 'snacks', 45.0);
SELECT roll, total FROM canteen_bill
  WHERE total > 100
  ORDER BY total DESC;
```

```output
102|120.0
```

| Clause | Job |
|---|---|
| WHERE | Filter rows |
| ORDER BY | Sort (DESC = high first) |
| DISTINCT | Remove duplicate values |
| LIMIT | Keep only the first N rows |

## Operators you will use in WHERE

| Operator | Example | Keeps rows where |
|---|---|---|
| `=`, `<>` | `roll <> 101` | roll is not 101 |
| `BETWEEN` | `total BETWEEN 50 AND 100` | 50 ≤ total ≤ 100 (both ends included) |
| `IN` | `roll IN (101, 103)` | roll is 101 or 103 |
| `LIKE` | `items LIKE 'd%'` | items starts with d |
| `IS NULL` | `items IS NULL` | items is missing |

## How the DBMS runs a SELECT

1. **FROM** — pick the table.
2. **WHERE** — drop rows that fail the condition.
3. **SELECT** — keep only the listed columns.
4. **ORDER BY** — sort what is left.
5. **LIMIT** — cut to N rows.

This order explains why a column alias created in SELECT cannot be used inside WHERE: WHERE runs first.

```sql
CREATE TABLE canteen_bill (
  bill_id INTEGER PRIMARY KEY,
  roll INTEGER,
  items TEXT,
  total REAL
);
INSERT INTO canteen_bill VALUES (1, 101, 'dosa+chai', 85.0);
INSERT INTO canteen_bill VALUES (2, 102, 'thali', 120.0);
INSERT INTO canteen_bill VALUES (3, 101, 'snacks', 45.0);
INSERT INTO canteen_bill VALUES (4, 103, 'dosa', 60.0);
SELECT DISTINCT roll FROM canteen_bill ORDER BY roll;
SELECT bill_id, items FROM canteen_bill WHERE total BETWEEN 50 AND 100 AND items LIKE 'd%' ORDER BY bill_id;
SELECT items FROM canteen_bill ORDER BY total DESC LIMIT 2;
```

```output
101
102
103
1|dosa+chai
4|dosa
thali
dosa+chai
```

Trace the second query: bill 1 (85, starts with d) passes; bill 2 (120) fails BETWEEN; bill 3 (45) fails BETWEEN; bill 4 (60, starts with d) passes. The third query sorts 120, 85, 60, 45 and keeps the top two.

> warn: Writing `WHERE items = NULL` returns nothing, even for missing values, because any comparison with NULL is unknown. Always write `IS NULL` or `IS NOT NULL`.

> tip: `SELECT *` is fine in class; in projects list column names so schema changes do not break hidden code.

?? WHERE total > 100 keeps? | All rows | Rows with total above 100* | Only roll 101 | The condition filters rows before display.
?? ORDER BY total DESC sorts? | Oldest bills first | Highest total first* | Random | DESC means descending.
?? total BETWEEN 50 AND 100 includes a bill of exactly 100? | No | Yes, both ends are included* | Only in MySQL | BETWEEN is inclusive on both sides.

Q: Is SQL a programming language?
A: It is a **declarative** query language — you say what data you want; the DBMS plans how to fetch it.
T: SQL
