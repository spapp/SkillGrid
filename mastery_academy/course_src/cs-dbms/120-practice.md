---
id: db-practice
title: Practice — 10 DBMS drills
level: 3
minutes: 25
module: Part 5: Case study and practice
---
Work on paper, SQLite, or DB Browser. Each problem targets a typical **internal** or **placement** question. Try every problem before you open the solutions — the marks in a university paper go to the steps you write, so practise writing them.

## Problems

1. Draw ER: Department (1) — (N) Student — (M) Club. List bridge table columns.
2. Given `employee(emp_id, name, dept_id)` and `dept(dept_id, dept_name)`, write SQL to list employees in **CSE** department.
3. Decompose table `(student_roll, subject, faculty_name, faculty_phone)` if faculty_phone depends only on faculty_name.
4. Compute **total fee** paid per student from `payment(student_roll, amount)` using GROUP BY.
5. Explain **lost update** with a ticket-booking example (two sentences).
6. Which normal form is broken if `city` is stored in a student row but city depends only on `pincode`?
7. Write CHECK constraint for exam `percentage` between 0 and 100.
8. Difference between **candidate key** and **super key** (one line each).
9. Index on `phone` column — when does it **not** help?
10. Viva: Why is **durability** not the same as **backup**?

## Hints

| # | Hint |
|---|---|
| 1 | M:N always needs a third table |
| 2 | INNER JOIN on dept_id, WHERE dept_name = 'CSE' |
| 3 | Find the dependency that does not start from the key |
| 4 | `SELECT student_roll, SUM(amount) … GROUP BY student_roll` |
| 5 | Two readers see the same old value |
| 6 | 3NF / BCNF style transitive dependency |
| 7 | `CHECK (... BETWEEN ... AND ...)` |
| 8 | Think "minimal" |
| 9 | Full table scan queries, tiny tables, or `%LIKE%` leading wildcard |
| 10 | Durability is about crashes, backup is about disasters |

> warn: The most common way to lose marks here is writing only the final answer. For problems 1, 3 and 6, list the dependencies or cardinalities first; examiners give step marks.

> tip: Run every SQL answer in `sqlite3 :memory:` with three or four made-up rows. If the output matches what you expected by hand, your query is right.

## Solutions

**1. ER to tables.** Department 1:N Student puts `dept_id` in student. Student M:N Club needs a bridge.

| Table | Columns | Key |
|---|---|---|
| department | dept_id, name | dept_id |
| student | roll, name, dept_id | roll; dept_id is a foreign key |
| club | club_id, club_name | club_id |
| membership (bridge) | roll, club_id | (roll, club_id); both foreign keys |

**2. Employees in CSE.**

```sql
CREATE TABLE dept (dept_id INTEGER PRIMARY KEY, dept_name TEXT);
CREATE TABLE employee (emp_id INTEGER PRIMARY KEY, name TEXT, dept_id INTEGER);
INSERT INTO dept VALUES (1, 'CSE'), (2, 'ECE');
INSERT INTO employee VALUES (10, 'Anita', 1), (11, 'Rohan', 2), (12, 'Kiran', 1);
SELECT e.name FROM employee e
JOIN dept d ON e.dept_id = d.dept_id
WHERE d.dept_name = 'CSE'
ORDER BY e.name;
```

```output
Anita
Kiran
```

**3. Decomposition.** Key: (student_roll, subject). Dependencies: (student_roll, subject) → faculty_name, and faculty_name → faculty_phone. The second is transitive (key → faculty_name → faculty_phone), so the table is not in 3NF.

| Step | Tables |
|---|---|
| Split off the transitive part | faculty(faculty_name, faculty_phone) |
| Keep the rest | teaches(student_roll, subject, faculty_name) |

Now a faculty member's phone is stored once, not once per student.

**4. Total fee per student.**

```sql
CREATE TABLE payment (student_roll INTEGER, amount INTEGER);
INSERT INTO payment VALUES (101, 12500), (101, 8000), (102, 15000), (103, 6000), (103, 6000);
SELECT student_roll, SUM(amount) AS total
FROM payment
GROUP BY student_roll
ORDER BY student_roll;
```

```output
101|20500
102|15000
103|12000
```

Check: 101 paid 12500 + 8000 = 20500; 103 paid 6000 + 6000 = 12000.

**5. Lost update.** Two agents both read "1 berth left" on the same train and each writes "0 left" after selling it, so two passengers hold one berth. The second write overwrote the first because the transactions were not isolated.

**6.** 3NF is broken. roll → pincode and pincode → city, so city depends on the key only transitively. Fix: student(roll, name, pincode) and pincode_area(pincode, city).

**7. CHECK constraint.**

```sql
CREATE TABLE result (roll INTEGER PRIMARY KEY, percentage REAL CHECK (percentage BETWEEN 0 AND 100));
INSERT OR IGNORE INTO result VALUES (101, 87.5);
INSERT OR IGNORE INTO result VALUES (102, 104.0);
INSERT OR IGNORE INTO result VALUES (103, 0);
SELECT roll, percentage FROM result ORDER BY roll;
```

```output
101|87.5
103|0.0
```

Row 102 (104 %) is rejected; 0 is allowed because BETWEEN includes both ends. SQLite stores 0 as 0.0 because the column is REAL.

**8.** Super key: any set of columns that uniquely identifies a row (extra columns allowed). Candidate key: a super key with no unnecessary column, so removing any column breaks uniqueness.

**9.** The index on phone does not help when: the table is tiny (scanning is already fast); the query is `phone LIKE '%4321'` (leading wildcard, so the sorted order cannot be used); a function wraps the column, such as `substr(phone, 1, 3) = '987'`; or the query returns most of the rows anyway.

**10.** Durability means a committed transaction survives a **crash** (power cut, process kill), achieved with a write-ahead log on the same server. A backup is a separate **copy** for disasters such as a dead disk, fire or accidental `DELETE`. A durable database with no backup still loses everything if its disk dies.

?? Bridge table for M:N contains? | Only one foreign key | Two foreign keys forming a pair* | No keys | This is the enrollment pattern.
?? GROUP BY with SUM(amount) returns? | One row overall | One total per student_roll* | Sorted index | Aggregates are computed per group.
?? Why does an index on phone not help phone LIKE '%4321'? | Phones are numbers | A leading wildcard stops use of the sorted order* | LIKE never uses indexes | The match could be anywhere, so every value must be checked.

Q: How do you prepare DBMS for interviews alongside coding?
A: Learn 5 stories: schema you designed, query you optimized, transaction bug you avoided, normalization example, and one real index trade-off.
T: Practice
