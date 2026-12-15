---
id: php-crud
title: SELECT, INSERT, UPDATE basics
level: 2
minutes: 12
module: Part 4: Database
---
Every database project, whether a library register or a hostel allotment system, is four operations: add a record, list records, change one, remove one. This is **CRUD**, and practical exams almost always ask you to demonstrate all four.

| Letter | SQL | PDO call |
|---|---|---|
| Create | `INSERT` | `prepare()` + `execute()` |
| Read | `SELECT` | `query()` or `prepare()`, then `fetch()` / `fetchAll()` |
| Update | `UPDATE ... WHERE` | `prepare()` + `execute()`, then `rowCount()` |
| Delete | `DELETE ... WHERE` | `prepare()` + `execute()`, then `rowCount()` |

The samples use `sqlite::memory:` so they run offline; the same PDO code works with MySQL by changing the DSN.

## Read with fetchAll

```php
<?php
$pdo = new PDO('sqlite::memory:');
$pdo->exec('CREATE TABLE student (name TEXT, marks INTEGER)');
$pdo->exec("INSERT INTO student VALUES ('Ravi', 40)");
$pdo->exec("INSERT INTO student VALUES ('Anita', 52)");
$rows = $pdo->query('SELECT name, marks FROM student ORDER BY marks DESC')->fetchAll(PDO::FETCH_ASSOC);
echo $rows[0]['name'] . ' ' . $rows[0]['marks'] . "\n";
```

```output
Anita 52
```

`ORDER BY marks DESC` puts the highest first, so row 0 is Anita.

## All four operations

```php
<?php
$pdo = new PDO('sqlite::memory:');
$pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
$pdo->exec('CREATE TABLE book (id INTEGER PRIMARY KEY, title TEXT, copies INTEGER)');

$add = $pdo->prepare('INSERT INTO book (title, copies) VALUES (?, ?)');
$add->execute(['Let Us C', 5]);
$add->execute(['DBMS Basics', 2]);
$add->execute(['Old Atlas', 1]);
echo 'New id: ' . $pdo->lastInsertId() . "\n";

$upd = $pdo->prepare('UPDATE book SET copies = copies - 1 WHERE title = ?');
$upd->execute(['Let Us C']);
echo 'Updated rows: ' . $upd->rowCount() . "\n";

$del = $pdo->prepare('DELETE FROM book WHERE copies < ?');
$del->execute([2]);
echo 'Deleted rows: ' . $del->rowCount() . "\n";

foreach ($pdo->query('SELECT id, title, copies FROM book ORDER BY id') as $row) {
    echo $row['id'] . ' ' . htmlspecialchars($row['title']) . ' x' . $row['copies'] . "\n";
}
```

```output
New id: 3
Updated rows: 1
Deleted rows: 1
1 Let Us C x4
2 DBMS Basics x2
```

Trace it:

1. Three inserts get ids 1, 2, 3; `lastInsertId()` reports 3.
2. The update takes Let Us C from 5 to 4 copies: 1 row changed.
3. The delete removes books with fewer than 2 copies: only Old Atlas (1 copy). DBMS Basics has exactly 2, so it stays.
4. Looping over a query result gives one row at a time.

Even though these values are fixed, the sample already uses `prepare` with `?` placeholders, the habit you need when the values come from a form.

> warn: Common mistake: `DELETE FROM book` or `UPDATE book SET copies = 0` with no `WHERE`. It changes every row in the table. Run the same `WHERE` as a `SELECT` first to see which rows it matches.

> tip: `rowCount()` after UPDATE or DELETE tells you how many rows changed. Show "Record not found" when it returns 0 instead of a false "Updated successfully".

?? First row after ORDER BY marks DESC? | Ravi | Anita* | 40 | Highest marks come first.
?? How many books remain in the CRUD sample? | 3 | 2* | 1 | Old Atlas is deleted, the other two remain.
?? Is a plain exec INSERT with fixed literals acceptable? | Never | Fine in a demo with no user input* | It is illegal | User data must always go through prepared statements.

Q: What happens if you run DELETE without a WHERE clause?
A: Every row in the table is removed. It is a classic accident, so always test the WHERE condition with a SELECT first, and take a backup before bulk changes.
T: Database
