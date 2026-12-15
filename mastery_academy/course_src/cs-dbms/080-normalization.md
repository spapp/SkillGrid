---
id: db-normalization
title: Normalization — 1NF, 2NF, 3NF
level: 2
minutes: 13
module: Part 4: Design and integrity
---
**Normalization** removes redundancy so updates do not contradict each other. University exams ask you to decompose tables, usually for 10 marks, and the marks go to the **steps**, not just the final tables.

## Why redundancy hurts: three anomalies

| Anomaly | Example in a combined student–hostel table |
|---|---|
| Update | Warden of Block A changes; you must edit 200 student rows, miss one, and data disagrees |
| Insert | A new Block D cannot be stored until a student is allotted to it |
| Delete | The last student of Block C leaves; the warden's name disappears too |

## Bad table (violates 1NF)

| roll | name | phones |
|---|---|---|
| 101 | Anita | 98765, 91234 |

Multiple phones in one cell → not **atomic** → not **1NF**. Fix: `phone(roll, phone_no)` one phone per row.

## Partial dependency → 2NF

Table `(student_roll, subject_code, subject_name, marks)` with composite key `(student_roll, subject_code)`.

`subject_name` depends only on `subject_code`, which is part of the key, not the whole key → move it to `subject(code, name)`. Partial dependency can only happen when the key has two or more columns.

## Transitive dependency → 3NF

If `roll → hostel_block` and `hostel_block → city`, store `hostel(block, city)` separately so city is not repeated per student.

## Full worked decomposition

Start: `exam(roll, name, subject_code, subject_name, marks, hostel_block, warden)`, key `(roll, subject_code)`.

Functional dependencies: `roll → name, hostel_block`; `subject_code → subject_name`; `(roll, subject_code) → marks`; `hostel_block → warden`.

| Step | Problem found | Tables after the step |
|---|---|---|
| 1NF | All cells already atomic | exam (unchanged) |
| 2NF | name, hostel_block, warden depend on roll only; subject_name on subject_code only | student(roll, name, hostel_block, warden), subject(subject_code, subject_name), marks(roll, subject_code, marks) |
| 3NF | In student, roll → hostel_block → warden is transitive | student(roll, name, hostel_block), hostel(hostel_block, warden), subject, marks |

Four tables, each fact stored once. A JOIN rebuilds the original view:

```sql
CREATE TABLE hostel (hostel_block TEXT PRIMARY KEY, warden TEXT);
CREATE TABLE student (roll INTEGER PRIMARY KEY, name TEXT, hostel_block TEXT REFERENCES hostel(hostel_block));
CREATE TABLE subject (subject_code TEXT PRIMARY KEY, subject_name TEXT);
CREATE TABLE marks (roll INTEGER, subject_code TEXT, marks INTEGER, PRIMARY KEY (roll, subject_code));
INSERT INTO hostel VALUES ('A', 'Mr Rao'), ('B', 'Ms Iyer');
INSERT INTO student VALUES (101, 'Anita', 'A'), (102, 'Rohan', 'B');
INSERT INTO subject VALUES ('DB', 'DBMS'), ('OS', 'Operating Systems');
INSERT INTO marks VALUES (101, 'DB', 88), (101, 'OS', 74), (102, 'DB', 69);
UPDATE hostel SET warden = 'Mr Khan' WHERE hostel_block = 'A';
SELECT s.name, sub.subject_name, m.marks, h.warden
FROM marks m
JOIN student s ON m.roll = s.roll
JOIN subject sub ON m.subject_code = sub.subject_code
JOIN hostel h ON s.hostel_block = h.hostel_block
ORDER BY s.roll, sub.subject_code;
```

```output
Anita|DBMS|88|Mr Khan
Anita|Operating Systems|74|Mr Khan
Rohan|DBMS|69|Ms Iyer
```

Changing the Block A warden touched **one** row, yet both of Anita's rows show the new name — the update anomaly is gone.

> warn: Over-normalizing tiny class projects is painful. For exams, **show the steps**; for hacks, stop at 3NF unless you need history tables.

> tip: In the exam, write the functional dependencies first, then mark each one as "full", "partial" or "transitive". The decomposition follows directly from that list.

?? 1NF requires? | No NULLs | Atomic column values* | Only numbers | No multi-valued cells.
?? 3NF removes? | All joins | Transitive non-key dependencies* | Primary keys | Chains like A → B → C are broken up.
?? Key is (roll, subject_code) and subject_code → subject_name. Which form is violated? | 1NF | 2NF* | Only BCNF | A non-key column depends on part of the composite key.

Q: BCNF vs 3NF in one line?
A: BCNF is stricter — every determinant must be a **candidate key**; used when anomalies remain after 3NF.
T: Normalization
