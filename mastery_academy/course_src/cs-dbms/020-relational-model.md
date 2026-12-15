---
id: db-relational-model
title: Files vs tables — the relational model
level: 1
minutes: 8
module: Part 2: Concepts
---
Storing marks in a **text file** works for one student. For thousands of rows, you need **tables**: named columns with types, and **rows** as records. Two-mark questions like "define tuple, degree and cardinality" come straight from this lesson.

## One row = one fact

| roll | name | branch | marks |
|---|---|---|---|
| 101 | Anita | CSE | 78 |
| 102 | Rohan | ECE | 65 |
| 103 | Meera | CSE | 91 |

**Schema** = table name + column names + types. **Instance** = the rows at this moment.

## Exam vocabulary

| Formal term | Everyday term | In the table above |
|---|---|---|
| Relation | Table | student |
| Tuple | Row | (101, Anita, CSE, 78) |
| Attribute | Column | branch |
| Domain | Allowed values | marks: integers 0–100 |
| Degree | Number of columns | 4 |
| Cardinality | Number of rows | 3 |

Worked check: adding a column `email` makes the degree 5; admitting two more students makes the cardinality 5. Degree changes with the schema, cardinality changes with the instance.

## Properties of a relation

- Every cell holds one **atomic** value (no lists inside a cell).
- No two rows are exactly the same.
- Row order and column order carry no meaning.
- All values in a column come from the same domain.

## Why relations (tables) win

| Idea | Benefit |
|---|---|
| Fixed columns | Every row has the same shape — easy to validate |
| No duplicate column names | Unlike wide Excel sheets |
| SQL algebra | Combine tables with JOIN instead of copy-paste |

```sql
CREATE TABLE student (
  roll INTEGER PRIMARY KEY,
  name TEXT NOT NULL,
  branch TEXT
);
INSERT INTO student VALUES (101, 'Anita', 'CSE');
SELECT branch FROM student WHERE roll = 101;
```

```output
CSE
```

Count the cardinality and see the degree with SQL:

```sql
CREATE TABLE student (roll INTEGER PRIMARY KEY, name TEXT, branch TEXT, marks INTEGER);
INSERT INTO student VALUES (101, 'Anita', 'CSE', 78), (102, 'Rohan', 'ECE', 65), (103, 'Meera', 'CSE', 91);
SELECT COUNT(*) FROM student;
SELECT COUNT(*) FROM pragma_table_info('student');
```

```output
3
4
```

> warn: A **spreadsheet** is not a DBMS. It lacks strict types, multi-user locking, and query optimization — fine for personal lists, risky for fees.

> tip: Students often swap **degree** and **cardinality**. Remember "**c**ardinality = **c**ount of rows".

?? A relation in DBMS is usually? | A JOIN keyword | A table* | Only an ER box | Codd's relational model calls a table a relation.
?? PRIMARY KEY on roll means? | Fast colour | Unique row id* | Optional nickname | Each roll appears once.
?? A table has 6 columns and 40 rows. Its degree is? | 40 | 6* | 240 | Degree is the number of attributes (columns).

Q: What is the difference between schema and instance?
A: Schema is the structure (columns and types); instance is the current data rows. Altering schema is rare; instance changes every admission season.
T: Relational model
