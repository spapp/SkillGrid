---
id: db-keys
title: Keys — candidate, primary, foreign
level: 1
minutes: 10
module: Part 2: Concepts
---
A **key** uniquely identifies a row. Exams love naming **candidate**, **primary**, and **foreign** keys, and asking you to list all candidate keys of a given table. Get this right and normalization later becomes easy.

## Fee payment table

| pay_id | roll | amount | paid_on |
|---|---|---|---|
| 5001 | 101 | 12500 | 2026-06-01 |
| 5002 | 101 | 8000 | 2026-12-01 |

| Key type | Column | Rule |
|---|---|---|
| Candidate | pay_id | Uniquely identifies payment |
| Primary | pay_id | Chosen candidate key for the table |
| Foreign | roll | Must exist in student(roll) |

## All key types in one table

| Key | Definition |
|---|---|
| Super key | Any set of columns that identifies a row uniquely |
| Candidate key | A super key with no extra column (minimal) |
| Primary key | The one candidate key you choose; no NULLs |
| Alternate key | Candidate keys not chosen as primary |
| Composite key | A key made of two or more columns |
| Foreign key | Column whose values must match a key in another table |

## Worked example: find the keys

Table `student(roll, email, name, branch)`. Every student has a unique roll and a unique email; names and branches can repeat.

| Column set | Unique? | Minimal? | Verdict |
|---|---|---|---|
| {roll} | yes | yes | Candidate key |
| {email} | yes | yes | Candidate key |
| {roll, name} | yes | no (roll alone works) | Super key only |
| {name, branch} | no | — | Not a key |

Choose `roll` as primary; `email` becomes the alternate key.

```sql
CREATE TABLE student (roll INTEGER PRIMARY KEY, name TEXT);
CREATE TABLE fee_payment (
  pay_id INTEGER PRIMARY KEY,
  roll INTEGER NOT NULL,
  amount REAL NOT NULL,
  FOREIGN KEY (roll) REFERENCES student(roll)
);
INSERT INTO student VALUES (101, 'Anita');
INSERT INTO fee_payment VALUES (5001, 101, 12500.0);
SELECT SUM(amount) FROM fee_payment WHERE roll = 101;
```

```output
12500.0
```

## Catching an orphan row

SQLite checks foreign keys only after `PRAGMA foreign_keys = ON;`. With it off, a bad row slips in, and `PRAGMA foreign_key_check` reports it (table, rowid, parent table, constraint number):

```sql
CREATE TABLE student (roll INTEGER PRIMARY KEY, name TEXT);
CREATE TABLE fee_payment (pay_id INTEGER PRIMARY KEY, roll INTEGER REFERENCES student(roll), amount REAL);
INSERT INTO student VALUES (101, 'Anita');
INSERT INTO fee_payment VALUES (5001, 101, 12500.0), (5002, 999, 8000.0);
PRAGMA foreign_key_check;
```

```output
fee_payment|5002|student|0
```

> warn: Inserting fee for roll **999** without a student row should **fail** referential integrity — that is the point of a foreign key. In SQLite, forgetting `PRAGMA foreign_keys = ON;` is the common mistake that lets it through.

> tip: For "list all candidate keys" questions, test each small column set for uniqueness first, then drop any set that contains a smaller key.

?? Foreign key roll references? | fee_payment primary key | student(roll)* | Any integer | The parent row must exist.
?? Candidate key is? | Any indexed column | Minimal set identifying a row uniquely* | Only PRIMARY KEY | There can be several candidates.
?? In student(roll, email, name), {roll, name} is? | A candidate key | A super key but not a candidate key* | A foreign key | roll alone is already unique, so the set is not minimal.

Q: Can a table have two primary keys?
A: No — only one primary key (which may be **composite**, e.g. PRIMARY KEY (student_roll, subject_code)).
T: Keys
