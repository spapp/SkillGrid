---
id: php-mini-students
title: Mini project — student list page
level: 2
minutes: 14
module: Part 4: Database
---
"Display all students from the database in a table" is probably the single most common PHP practical question. This mini project combines PDO, loops, arrays and safe HTML output into one page you can extend into your final project.

## Plan

| Part | Lesson it comes from |
|---|---|
| Connect with PDO | PDO intro |
| Create and fill the table | CRUD |
| Read rows in a loop | Loops, `fetch` |
| Filter with a search term | Superglobals, prepared statements |
| Print safely | Forms (`htmlspecialchars`) |

The samples use `sqlite::memory:` so they run offline. With MySQL on XAMPP you change only the DSN, user and password.

## Version 1: plain list

```php
<?php
$pdo = new PDO('sqlite::memory:');
$pdo->exec('CREATE TABLE student (name TEXT, marks INTEGER)');
$pdo->exec("INSERT INTO student VALUES ('Jo', 35), ('Meera', 88)");
$stmt = $pdo->query('SELECT name, marks FROM student');
echo "<ul>\n";
while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
    echo '<li>' . htmlspecialchars($row['name']) . ': ' . (int) $row['marks'] . "</li>\n";
}
echo "</ul>\n";
```

```output
<ul>
<li>Jo: 35</li>
<li>Meera: 88</li>
</ul>
```

`fetch()` returns one row each time and `false` when rows run out, which ends the `while`.

## Version 2: table with search, result column and count

```php
<?php
$pdo = new PDO('sqlite::memory:', null, null, [
    PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
]);
$pdo->exec('CREATE TABLE student (roll INTEGER PRIMARY KEY, name TEXT, marks INTEGER)');
$ins = $pdo->prepare('INSERT INTO student (roll, name, marks) VALUES (?, ?, ?)');
foreach ([[101, 'Meera', 88], [102, 'Jo', 30], [103, 'Arjun <script>', 61], [104, 'Joseph', 47]] as $s) {
    $ins->execute($s);
}

$_GET['q'] = 'Jo';
$q = trim($_GET['q'] ?? '');
$stmt = $pdo->prepare('SELECT roll, name, marks FROM student WHERE name LIKE ? ORDER BY roll');
$stmt->execute(['%' . $q . '%']);
$rows = $stmt->fetchAll();

echo "<table>\n<tr><th>Roll</th><th>Name</th><th>Marks</th><th>Result</th></tr>\n";
foreach ($rows as $r) {
    $result = $r['marks'] >= 35 ? 'Pass' : 'Fail';
    echo '<tr><td>' . $r['roll'] . '</td><td>' . htmlspecialchars($r['name']) . '</td><td>'
        . $r['marks'] . "</td><td>$result</td></tr>\n";
}
echo "</table>\n";
echo count($rows) . " match(es) for '" . htmlspecialchars($q) . "'\n";

$all = $pdo->query('SELECT name FROM student WHERE roll = 103')->fetchColumn();
echo 'Stored safely: ' . htmlspecialchars($all) . "\n";
```

```output
<table>
<tr><th>Roll</th><th>Name</th><th>Marks</th><th>Result</th></tr>
<tr><td>102</td><td>Jo</td><td>30</td><td>Fail</td></tr>
<tr><td>104</td><td>Joseph</td><td>47</td><td>Pass</td></tr>
</table>
2 match(es) for 'Jo'
Stored safely: Arjun &lt;script&gt;
```

How it works:

1. The search term goes in as a bound parameter; the `%` wildcards are added in PHP, not typed into the SQL.
2. `LIKE '%Jo%'` matches Jo and Joseph (SQLite's `LIKE` ignores case for English letters, as does MySQL with its usual collations).
3. A name containing `<script>` is printed as harmless text thanks to `htmlspecialchars`.

## Extend it

- Add Bootstrap's `table table-striped` classes to the table.
- Add pagination with `LIMIT ? OFFSET ?` and a `page` value from `$_GET`.

> warn: Common mistake: echoing `$row['name']` without `htmlspecialchars`. If a student enters a name with HTML tags during registration, it runs on every visitor's screen.

> note: On Apache, wrap this output in the header and footer from the includes lesson so the page has a proper `<!DOCTYPE html>`.

?? Why htmlspecialchars on the name? | It is faster | XSS safety* | For SQL | It encodes text for HTML output.
?? How many rows match the search Jo? | 1 | 2* | 4 | Jo and Joseph both contain Jo.
?? while ($row = $stmt->fetch()) stops when? | After one row | fetch returns false* | Never | false means no more rows.

Q: How do you paginate a large result set?
A: Read a page number from GET, cast it to int, compute offset = (page - 1) * perPage, and run SELECT ... LIMIT ? OFFSET ? with both bound. Never fetch the whole table into memory and slice it in PHP.
T: Projects
