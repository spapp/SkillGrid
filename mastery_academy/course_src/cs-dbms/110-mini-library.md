---
id: db-mini-library
title: Mini project — library issue system
level: 3
minutes: 13
module: Part 5: Case study and practice
---
Design tables for a **college library**: members borrow books, one copy can be issued once at a time. This is the most common DBMS mini project in second year, and a design you can explain in an interview in two minutes.

## Design steps

1. **List entities**: member, book (a title), copy (a physical book on the shelf), issue (a loan).
2. **Find relationships**: one book has many copies (1:N); a member borrows many copies over time (M:N through issue).
3. **Choose keys**: member_id, isbn, copy_id, issue_id.
4. **Check normal forms**: title is stored once in book, never in issue.
5. **Add rules**: a copy can appear in at most one active issue row.

## Schema (3NF sketch)

| Table | Purpose |
|---|---|
| member(member_id, name) | Students with card |
| book(isbn, title) | Catalog |
| copy(copy_id, isbn) | Physical copy |
| issue(issue_id, copy_id, member_id, issued_on) | Active loan |

```sql
CREATE TABLE member (member_id INTEGER PRIMARY KEY, name TEXT);
CREATE TABLE book (isbn TEXT PRIMARY KEY, title TEXT);
CREATE TABLE copy (copy_id INTEGER PRIMARY KEY, isbn TEXT REFERENCES book(isbn));
CREATE TABLE issue (
  issue_id INTEGER PRIMARY KEY,
  copy_id INTEGER UNIQUE,
  member_id INTEGER REFERENCES member(member_id),
  issued_on TEXT
);
INSERT INTO member VALUES (1, 'Anita');
INSERT INTO book VALUES ('978-1', 'Let Us C');
INSERT INTO copy VALUES (10, '978-1');
INSERT INTO issue VALUES (100, 10, 1, '2026-03-01');
SELECT m.name, b.title
FROM issue i
JOIN member m ON i.member_id = m.member_id
JOIN copy c ON i.copy_id = c.copy_id
JOIN book b ON c.isbn = b.isbn;
```

```output
Anita|Let Us C
```

## Three report queries

The librarian asks: how many copies are out, how many of each title are still on the shelf, and who has borrowed more than one book.

```sql
CREATE TABLE member (member_id INTEGER PRIMARY KEY, name TEXT);
CREATE TABLE book (isbn TEXT PRIMARY KEY, title TEXT);
CREATE TABLE copy (copy_id INTEGER PRIMARY KEY, isbn TEXT REFERENCES book(isbn));
CREATE TABLE issue (
  issue_id INTEGER PRIMARY KEY,
  copy_id INTEGER UNIQUE,
  member_id INTEGER REFERENCES member(member_id),
  issued_on TEXT
);
INSERT INTO member VALUES (1, 'Anita'), (2, 'Rohan');
INSERT INTO book VALUES ('978-1', 'Let Us C'), ('978-2', 'DBMS Notes');
INSERT INTO copy VALUES (10, '978-1'), (11, '978-2'), (12, '978-1'), (13, '978-2'), (14, '978-2');
INSERT INTO issue VALUES (100, 10, 1, '2026-03-01');
INSERT INTO issue VALUES (101, 11, 2, '2026-03-02');
INSERT INTO issue VALUES (102, 13, 2, '2026-03-04');
SELECT COUNT(*) AS on_loan FROM issue;
SELECT b.title, COUNT(*) AS on_shelf
FROM copy c
JOIN book b ON c.isbn = b.isbn
LEFT JOIN issue i ON i.copy_id = c.copy_id
WHERE i.issue_id IS NULL
GROUP BY b.title
ORDER BY b.title;
SELECT m.name, COUNT(*) FROM issue i JOIN member m ON i.member_id = m.member_id
GROUP BY m.name HAVING COUNT(*) > 1;
```

```output
3
DBMS Notes|1
Let Us C|1
Rohan|2
```

Check by hand: Let Us C has copies 10 and 12; 10 is issued, so 1 on shelf. DBMS Notes has copies 11, 13, 14; 11 and 13 are issued, so 1 on shelf. Rohan holds copies 11 and 13.

> warn: A common design mistake is one `book` table with a `quantity` column. You then cannot tell **which** physical copy Rohan has, or mark one damaged copy. Model each copy as its own row.

> tip: `copy_id UNIQUE` in issue enforces **one active row per physical copy** — simpler than storing return_date in beginners' labs (add `returned_on` when you learn UPDATE).

?? copy table links? | member to issue | physical copy to ISBN* | issue to title | 1:N — one book (ISBN) has many physical copies.
?? JOIN path for who borrowed which title? | issue → book only | issue → copy → book and issue → member* | member → book | The ISBN is reached only through copy.
?? Which query finds copies still on the shelf? | INNER JOIN copy with issue | LEFT JOIN issue and keep rows where issue_id IS NULL* | COUNT of issue rows | Unmatched copies are the ones not on loan.

Q: Why not store title in issue?
A: Title changes for editions; ISBN/copy id is stable. Normalization avoids repeating book details on every loan row.
T: Mini project
