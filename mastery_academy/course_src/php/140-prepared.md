---
id: php-prepared
title: Prepared statements and SQL injection
level: 3
minutes: 12
module: Part 5: Security and projects
---
SQL injection is still one of the most common web attacks, and "What is SQL injection and how do you prevent it?" is a near-certain viva question. The answer is one habit: **prepared statements** with bound parameters.

## The attack in one picture

Suppose a login page builds SQL by joining strings:

```text
SELECT * FROM user WHERE email = '$email' AND pass = '$pass'
```

If someone types `' OR '1'='1` as the password, the query becomes `... AND pass = '' OR '1'='1'`, which is true for every row. The attacker is in without a password.

## Unsafe versus safe

| | String concatenation | Prepared statement |
|---|---|---|
| How SQL is built | User text pasted into the query | Query text fixed, values sent separately |
| Can input change the SQL's meaning? | Yes | No, it is always treated as data |
| Placeholder | none | `?` or `:name` |

## Seeing the difference (safe demo on SQLite)

```php
<?php
$pdo = new PDO('sqlite::memory:');
$pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
$pdo->exec("CREATE TABLE student (roll INTEGER, name TEXT)");
$pdo->exec("INSERT INTO student VALUES (101, 'Ravi'), (102, 'Anita'), (103, 'Imran')");

$input = "0 OR 1=1";

$unsafe = $pdo->query("SELECT COUNT(*) FROM student WHERE roll = $input")->fetchColumn();
echo "Concatenated query returned $unsafe rows\n";

$stmt = $pdo->prepare('SELECT COUNT(*) FROM student WHERE roll = ?');
$stmt->execute([$input]);
echo 'Prepared query returned ' . $stmt->fetchColumn() . " rows\n";
```

```output
Concatenated query returned 3 rows
Prepared query returned 0 rows
```

With concatenation, `0 OR 1=1` became part of the SQL and matched every student. With a placeholder, the whole string is just one value compared with `roll`, so nothing matches. (We run the unsafe version only to show the attack.)

## Malicious text stored as data

```php
<?php
$pdo = new PDO('sqlite::memory:');
$pdo->exec('CREATE TABLE user (name TEXT)');
$stmt = $pdo->prepare('INSERT INTO user (name) VALUES (:name)');
$stmt->execute(['name' => "Robert'); DROP TABLE user;--"]);
$count = $pdo->query('SELECT COUNT(*) FROM user')->fetchColumn();
echo "Rows $count\n";
```

```output
Rows 1
```

The table was not dropped; the odd name is simply stored.

## How prepare works, step by step

1. `prepare()` sends the SQL with placeholders to the database, which parses it once.
2. `execute([...])` sends only the values.
3. The database fills the placeholders as values, never as SQL keywords.
4. The same prepared statement can be executed many times with different values, which is also faster for bulk inserts.

Note: PDO's MySQL driver emulates prepares by default: PDO itself escapes the values and sends one query. This is still safe with `charset=utf8mb4` in the DSN. Add `PDO::ATTR_EMULATE_PREPARES => false` to the options for true server-side prepares.

Placeholders work for **values** only. Table names, column names and `ASC`/`DESC` cannot be bound; pick those from a fixed allow-list in PHP.

> warn: Common mistake: "escaping" input with `addslashes()` and then concatenating. Escaping is easy to get wrong (character sets, numbers without quotes, as in the demo above). Bind every user value instead.

> tip: Viva answer in two lines: "SQL injection is when user input changes the structure of a query. Prepared statements send the query and the data separately, so input can never become SQL."

?? Row count after inserting the attack string with prepare? | 0, table gone | 1 row, stored safely* | Error | Parameter binding isolates the input.
?? What is :name in the SQL? | A column alias | A named placeholder* | Just a label | Its value is bound separately.
?? Can a table name be a bound placeholder? | Yes | No, only values can be bound* | Only in MySQL | Choose identifiers from an allow-list instead.

Q: Give a MySQL PDO connection example for XAMPP.
A: new PDO('mysql:host=localhost;dbname=college;charset=utf8mb4', 'root', '') with ERRMODE_EXCEPTION. XAMPP's root user has an empty password by default; create a separate user with a strong password before deploying anywhere.
T: Security
