---
id: db-er-model
title: ER model — entities, attributes, relationships
level: 1
minutes: 10
module: Part 2: Concepts
---
Before SQL, lecturers draw an **entity–relationship (ER) diagram**: rectangles for **entities**, ovals for **attributes**, diamonds for **relationships**. A 10-mark question usually says "draw the ER diagram for a college library and convert it to tables" — this lesson covers both halves.

## College library example

| Symbol | Meaning | Example |
|---|---|---|
| Entity | Thing you store | STUDENT, BOOK |
| Attribute | Property | roll, title |
| Relationship | Link | ISSUE (student borrows book) |

**Cardinality** (exam favourite):

| Notation | Meaning |
|---|---|
| 1:1 | One student ↔ one ID card |
| 1:N | One department → many students |
| M:N | Many students ↔ many courses (needs bridge table) |

## Kinds of attributes

| Attribute type | Drawn as | Example |
|---|---|---|
| Key | Underlined name in oval | roll |
| Composite | Oval with child ovals | name → first, last |
| Multivalued | Double oval | phone numbers |
| Derived | Dashed oval | age (from date of birth) |

## Converting ER to tables (step by step)

1. Each **strong entity** becomes a table; its key becomes the primary key.
2. For a **1:N** relationship, put the key of the "1" side as a **foreign key** in the "N" side table.
3. For an **M:N** relationship, create a **bridge table** holding both keys; the pair is its primary key.
4. A **multivalued** attribute becomes its own table, e.g. `phone(roll, phone_no)`.
5. A **weak entity** becomes a table whose key is (owner's key + partial key).

## Map M:N to tables

Students take many subjects; each subject has many students → table **enrollment(student_roll, subject_code)** with both as foreign keys.

```sql
CREATE TABLE subject (code TEXT PRIMARY KEY, title TEXT);
CREATE TABLE enrollment (
  student_roll INTEGER,
  subject_code TEXT,
  PRIMARY KEY (student_roll, subject_code)
);
INSERT INTO subject VALUES ('CS101', 'DBMS');
INSERT INTO enrollment VALUES (101, 'CS101');
SELECT title FROM subject s
  JOIN enrollment e ON s.code = e.subject_code
  WHERE e.student_roll = 101;
```

```output
DBMS
```

## Map 1:N to tables

One department has many students, so `dept_id` goes into the student table (rule 2):

```sql
CREATE TABLE department (dept_id INTEGER PRIMARY KEY, name TEXT);
CREATE TABLE student (roll INTEGER PRIMARY KEY, name TEXT, dept_id INTEGER REFERENCES department(dept_id));
INSERT INTO department VALUES (1, 'CSE'), (2, 'ECE');
INSERT INTO student VALUES (101, 'Anita', 1), (102, 'Rohan', 2), (103, 'Meera', 1);
SELECT d.name, COUNT(*) FROM department d JOIN student s ON s.dept_id = d.dept_id GROUP BY d.name ORDER BY d.name;
```

```output
CSE|2
ECE|1
```

> warn: A common mistake is putting the foreign key on the "1" side (a `student_roll` column in department). One department would then need many values in one cell, which breaks 1NF.

> note: Weak entities (depends on another key, e.g. room **number** inside a **hostel**) show up in university papers — draw the weak entity as a double rectangle and the identifying relationship as a double diamond; underline the partial key (room number) with a dashed line.

?? M:N between Student and Course becomes? | One wide table with repeating groups | Enrollment bridge table* | Delete one entity | A bridge table avoids multi-valued columns.
?? Diamond shape in ER is? | Attribute | Relationship* | Primary key | Diamonds link entities.
?? In a 1:N Department–Student relationship, the foreign key goes in? | department | student* | a new bridge table | The "many" side stores the key of the "one" side.

Q: Why draw ER before writing CREATE TABLE?
A: You spot missing entities, wrong cardinality, and redundant attributes early. Fixing a diagram is cheaper than migrating a production database.
T: ER model
