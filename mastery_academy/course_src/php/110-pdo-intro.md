---
id: php-pdo-intro
title: PDO — connect without mysql server
level: 2
minutes: 11
module: Part 4: Database
---
Your project's marks, fees and logins live in a database, usually MySQL on XAMPP. **PDO** (PHP Data Objects) is the modern, built-in way to talk to it, and it is what examiners expect in new code instead of the old `mysql_*` functions.

PDO is one API for many databases. Only the **DSN** (data source name, the connection string) changes:

| Database | DSN | Needs a server? |
|---|---|---|
| SQLite in memory | `sqlite::memory:` | No, lives in RAM for one script run |
| SQLite file | `sqlite:/path/college.db` | No, one file |
| MySQL / MariaDB on XAMPP | `mysql:host=127.0.0.1;dbname=college;charset=utf8mb4` | Yes, plus user and password |

All database samples in this course use `sqlite::memory:` so they run anywhere without installing MySQL. The same PDO code works with MySQL when you change the DSN and pass the user name and password.

## Connect, create, insert, read

```php
<?php
$pdo = new PDO('sqlite::memory:');
$pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
$pdo->exec('CREATE TABLE marks (roll INTEGER PRIMARY KEY, score INTEGER)');
$pdo->exec('INSERT INTO marks VALUES (101, 78)');
$score = $pdo->query('SELECT score FROM marks WHERE roll = 101')->fetchColumn();
echo "Score $score\n";
```

```output
Score 78
```

The SQL here uses only fixed literals. As soon as a value comes from a user, switch to prepared statements (next lessons).

## The connection you will reuse in projects

```php
<?php
$dsn = 'sqlite::memory:';
$user = null;
$pass = null;
$options = [
    PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
];
try {
    $pdo = new PDO($dsn, $user, $pass, $options);
    echo 'Connected using driver: ' . $pdo->getAttribute(PDO::ATTR_DRIVER_NAME) . "\n";
} catch (PDOException $e) {
    echo "Could not connect\n";
    exit(1);
}
try {
    $pdo->query('SELECT * FROM no_such_table');
} catch (PDOException $e) {
    echo "Caught a PDOException\n";
}
```

```output
Connected using driver: sqlite
Caught a PDOException
```

For MySQL on XAMPP the only lines that change are:

```php
<?php
$dsn = 'mysql:host=127.0.0.1;dbname=college;charset=utf8mb4';
$user = 'root';
$pass = '';
echo "DSN ready for MySQL: $dsn\n";
```

```output
DSN ready for MySQL: mysql:host=127.0.0.1;dbname=college;charset=utf8mb4
```

What each option does:

- `ERRMODE_EXCEPTION`: a failed query throws `PDOException` instead of silently returning `false`. In PHP 8 this is already the default, but setting it makes your intent clear.
- `FETCH_ASSOC`: rows come back as `['roll' => 101, 'score' => 78]`, keyed by column name.
- `charset=utf8mb4` in the MySQL DSN: stores Hindi, Tamil or emoji names correctly.

> warn: Common mistake: building SQL by joining `$_POST` values into the query string. That opens the door to SQL injection. Use prepared statements, shown in the next lessons.

> tip: In production, catch `PDOException` and show a friendly "Try again later" message. Printing `$e->getMessage()` to the browser can leak your database name and user.

?? What does fetchColumn return here? | The whole table | The single value 78* | An error | It returns one column of the next row.
?? What is sqlite::memory:? | A file on disk | A database in RAM for practice* | MySQL only | It disappears when the script ends.
?? To move a PDO script from SQLite to MySQL you mainly change? | Every query | The DSN, user and password* | The PHP version | PDO keeps the same API across drivers.

Q: mysqli or PDO: which should you use?
A: Both can talk to MySQL safely with prepared statements. PDO works with many databases through one API, supports named placeholders and throws exceptions cleanly, so it is the better default for new projects.
T: Database
