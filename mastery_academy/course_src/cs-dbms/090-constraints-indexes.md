---
id: db-constraints-indexes
title: Constraints and indexes
level: 2
minutes: 11
module: Part 4: Design and integrity
---
**Constraints** enforce rules; **indexes** speed up lookups (think index at the back of a textbook). A results portal that accepts 105 out of 100, or takes ten seconds to find one roll number, fails on both counts — this lesson fixes both.

## Common constraints

| Constraint | Example |
|---|---|
| NOT NULL | name must be present |
| UNIQUE | email used once |
| CHECK | marks between 0 and 100 |
| DEFAULT | status 'active' |
| PRIMARY KEY | roll identifies the row |
| FOREIGN KEY | roll must exist in student |

```sql
CREATE TABLE exam_marks (
  roll INTEGER NOT NULL,
  subject TEXT NOT NULL,
  marks INTEGER NOT NULL CHECK (marks BETWEEN 0 AND 100),
  PRIMARY KEY (roll, subject)
);
INSERT INTO exam_marks VALUES (101, 'DBMS', 78);
INSERT INTO exam_marks VALUES (101, 'OS', 82);
SELECT subject, marks FROM exam_marks WHERE roll = 101 ORDER BY subject;
```

```output
DBMS|78
OS|82
```

## Watching constraints reject rows

`INSERT OR IGNORE` is SQLite's way to skip a row that breaks a constraint instead of stopping with an error, so you can see which rows survive:

```sql
CREATE TABLE exam_marks (
  roll INTEGER NOT NULL,
  subject TEXT NOT NULL,
  marks INTEGER NOT NULL CHECK (marks BETWEEN 0 AND 100),
  status TEXT DEFAULT 'final',
  PRIMARY KEY (roll, subject)
);
INSERT OR IGNORE INTO exam_marks (roll, subject, marks) VALUES (101, 'DBMS', 78);
INSERT OR IGNORE INTO exam_marks (roll, subject, marks) VALUES (101, 'DBMS', 90);
INSERT OR IGNORE INTO exam_marks (roll, subject, marks) VALUES (102, 'DBMS', 105);
INSERT OR IGNORE INTO exam_marks (roll, subject, marks) VALUES (103, 'DBMS', NULL);
SELECT roll, marks, status FROM exam_marks;
```

```output
101|78|final
```

| Row tried | Result | Reason |
|---|---|---|
| (101, DBMS, 78) | Stored | Passes every rule; status gets DEFAULT 'final' |
| (101, DBMS, 90) | Skipped | Same composite primary key |
| (102, DBMS, 105) | Skipped | CHECK fails |
| (103, DBMS, NULL) | Skipped | NOT NULL fails |

## Index for fast lookup by roll

```sql
CREATE TABLE attendance (
  id INTEGER PRIMARY KEY,
  roll INTEGER,
  present INTEGER
);
CREATE INDEX idx_att_roll ON attendance(roll);
INSERT INTO attendance VALUES (1, 101, 1), (2, 102, 0);
SELECT present FROM attendance WHERE roll = 101;
```

```output
1
```

## Why an index is faster (worked numbers)

An index keeps roll values **sorted** (a B-tree), so the DBMS can search it like a dictionary instead of reading every row.

| Rows in attendance | Full scan: rows checked (worst) | Sorted search: about log₂(rows) steps |
|---|---|---|
| 1,000 | 1,000 | 10 (2¹⁰ = 1,024) |
| 1,00,000 | 1,00,000 | 17 (2¹⁷ = 1,31,072) |

The price: every INSERT, UPDATE and DELETE must also update the index, and the index uses extra disk space.

> warn: A second `INSERT` with the same `(roll, subject)` in `exam_marks` **fails** — the composite primary key stops double entry of marks.

> tip: Index columns that appear in WHERE and JOIN conditions on big tables. Do not index every column: a tiny table or a column with only two values (like `present`) gains almost nothing.

?? CHECK (marks BETWEEN 0 AND 100) rejects? | NULL marks | marks = 105* | roll 101 | It is a domain rule on the column.
?? Index on roll helps? | DELETE faster only | SELECT … WHERE roll = ? faster* | Removes duplicates | The B-tree gives a short lookup path.
?? About how many steps does a sorted search need for 1,00,000 rows? | 1,00,000 | About 17* | About 1,000 | 2 to the power 17 is 1,31,072, just above 1,00,000.

Q: Primary key vs UNIQUE?
A: Primary key is the main identifier (one per table, NOT NULL implied in most DBMS). UNIQUE allows NULLs (SQLite and PostgreSQL accept many NULL rows; SQL Server allows only one) but still enforces uniqueness on non-null values.
T: Constraints
