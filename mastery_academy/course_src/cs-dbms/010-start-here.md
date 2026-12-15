---
id: db-start-here
title: Start here — DBMS on your syllabus
level: 1
minutes: 6
module: Part 1: Start here
---
A **database management system (DBMS)** stores college data safely: student marks, fee receipts, library issues. You will read ER diagrams in notes, write **SQL** in labs, and answer **normal forms** and **ACID** in vivas. DBMS is also one of the three "core subjects" (with OS and Networks) that campus interview panels ask about after coding rounds.

## What you will cover

| Part | Topics |
|---|---|
| Concepts | Tables, keys, ER to relational |
| SQL | SELECT, JOIN, GROUP BY |
| Design | 1NF–3NF, constraints, indexes |
| Safety | Transactions, mini library case |

## Why not just use files?

Imagine Sunrise Institute keeps fee records in one text file per student. Problems appear quickly:

- **Redundancy** — the student's name is typed again in every file, and one copy gets misspelt.
- **No rules** — nothing stops someone typing a negative fee.
- **No sharing** — two clerks editing the same file overwrite each other.
- **No recovery** — a power cut mid-save corrupts the file.

A DBMS solves each of these with schemas, constraints, locking and logging. You will meet every one of those words in this course.

## Practice for free

| Tool | Use |
|---|---|
| **SQLite** on Mac | `sqlite3` in Terminal (already installed) |
| **DB Browser for SQLite** | Free GUI to run queries |
| **PostgreSQL / MySQL** | Later in college labs (SQL ideas are the same) |

Paste lesson samples into a file `demo.sql` and run: `sqlite3 :memory: < demo.sql`

## Your first query

```sql
CREATE TABLE hostel_fee (roll INTEGER, amount INTEGER);
INSERT INTO hostel_fee VALUES (101, 42000), (102, 38500), (103, 42000);
SELECT COUNT(*), SUM(amount) FROM hostel_fee;
```

```output
3|122500
```

How it runs, step by step:

1. `CREATE TABLE` defines the shape: two integer columns.
2. `INSERT` adds three rows (one per student).
3. `SELECT` asks a question; SQLite prints each result row with `|` between columns.

> warn: A common beginner mistake is forgetting the semicolon at the end of a statement. `sqlite3` then waits for more input and seems to "hang". End every statement with `;`.

> tip: In exams, draw the **table** first, then write SQL. Interviewers care that you can explain **why** a key exists, not only the syntax.

?? DBMS mainly helps with? | Drawing logos | Storing and querying data safely* | Compiling C code | Persistence, sharing and rules on the data.
?? sqlite3 :memory: means? | Data saved on USB | Temporary DB in RAM for practice* | Only for MySQL | The database disappears when sqlite3 exits, which is fine for practice.
?? Two clerks overwrite each other's edits in a shared text file. Which DBMS feature prevents this? | Indexes | Concurrency control (locking)* | Normal forms | Locking lets many users work on shared data without lost updates.

Q: Why is DBMS a separate subject from programming?
A: Apps change languages; data outlives code. You need schema design, concurrent access, and recovery — skills every backend role expects.
T: Start here

Q: Name three problems of a file-based system that a DBMS solves.
A: Data redundancy and inconsistency, no integrity rules, and no safe concurrent access or crash recovery.
T: Start here
