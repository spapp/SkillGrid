---
id: php-practice-problems
title: Practice — 10 PHP and MySQL drills
level: 3
minutes: 30
module: Part 5: Security and projects
---
PHP practicals usually give two short programs and one database task, plus a viva. These ten drills cover exactly that range. Solve each in the `php` CLI or on XAMPP before you look at the solutions.

## How to practise

| Tool | Use it for |
|---|---|
| `php file.php` | Problems 1 to 5 and 9 (pure PHP) |
| PDO with `sqlite::memory:` | Problems 6 and 7 (database without a server) |
| XAMPP + MySQL | Same PDO code; change only the DSN, user and password |
| Paper | Problems 8 and 10 (viva answers) |

Difficulty: (E) easy, (M) medium, (H) harder.

## Problems

1. (E) Print the table of 7 from 1 to 10 using a `for` loop. Hint: `"7 x $i = " . (7 * $i)`.
2. (E) Write `grade(int $m): string` returning Distinction (75+), Pass (35 to 74) or Fail. Hint: test the highest band first.
3. (E) Associative array of three subjects and marks; print the average to 2 decimals. Hint: `array_sum`, `count`, `round`.
4. (M) Trim a typed email and check it is valid. Hint: `filter_var(..., FILTER_VALIDATE_EMAIL)`.
5. (E) Read `$_GET['page']` with default 1, as an int never below 1. Hint: `??` and `max`.
6. (M) PDO: create `fees(id, amount)`, insert two rows, print the sum. Hint: `SELECT SUM(amount)`.
7. (M) Prepared select of a student by roll, where the roll comes from a user variable. Hint: `?` placeholder.
8. (H) Explain SQL injection in two sentences.
9. (M) `password_hash` store and verify demo. Hint: `password_verify`.
10. (H) After login, which pages need `session_start()`, and what does each do with the session?

> warn: Common mistake in exams: writing `mysql_query()` or `mysql_connect()` from old notes. The `mysql_*` extension was removed in PHP 7. Use PDO (or mysqli) with prepared statements.

> tip: Write the expected output in a comment before running. If the real output differs, you have found exactly the line you misunderstood.

## Solutions

**1. Table of 7**

```php
<?php
for ($i = 1; $i <= 10; $i++) {
    echo "7 x $i = " . (7 * $i) . "\n";
}
```

```output
7 x 1 = 7
7 x 2 = 14
7 x 3 = 21
7 x 4 = 28
7 x 5 = 35
7 x 6 = 42
7 x 7 = 49
7 x 8 = 56
7 x 9 = 63
7 x 10 = 70
```

**2. Grade function**

```php
<?php
function grade(int $m): string
{
    if ($m >= 75) {
        return 'Distinction';
    }
    return $m >= 35 ? 'Pass' : 'Fail';
}
echo grade(80) . ' ' . grade(35) . ' ' . grade(34) . "\n";
```

```output
Distinction Pass Fail
```

**3. Average of three subjects**

```php
<?php
$marks = ['Maths' => 72, 'Physics' => 65, 'C' => 88];
printf("Average: %.2f\n", array_sum($marks) / count($marks));
```

```output
Average: 75.00
```

(72 + 65 + 88) / 3 = 225 / 3 = 75.

**4. Trim and validate email**

```php
<?php
foreach (['  ravi@riverside.edu ', 'ravi.riverside.edu'] as $typed) {
    $email = trim($typed);
    echo $email . ': ' . (filter_var($email, FILTER_VALIDATE_EMAIL) !== false ? 'valid' : 'invalid') . "\n";
}
```

```output
ravi@riverside.edu: valid
ravi.riverside.edu: invalid
```

Checking only for `@` is weaker than `FILTER_VALIDATE_EMAIL`, which also checks the shape of the domain.

**5. Page number with a default**

```php
<?php
$_GET = ['page' => '-4'];
$page = max(1, (int) ($_GET['page'] ?? 1));
echo "Page $page\n";
unset($_GET['page']);
echo 'Page ' . max(1, (int) ($_GET['page'] ?? 1)) . "\n";
```

```output
Page 1
Page 1
```

`-4` is clamped to 1 by `max`; a missing value falls back to 1 through `??`.

**6. Fees table and sum** (SQLite in memory; the same PDO code runs on MySQL with a MySQL DSN)

```php
<?php
$pdo = new PDO('sqlite::memory:', null, null, [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]);
$pdo->exec('CREATE TABLE fees (id INTEGER PRIMARY KEY, amount INTEGER)');
$ins = $pdo->prepare('INSERT INTO fees (amount) VALUES (?)');
$ins->execute([45000]);
$ins->execute([18000]);
echo 'Total Rs ' . $pdo->query('SELECT SUM(amount) FROM fees')->fetchColumn() . "\n";
```

```output
Total Rs 63000
```

**7. Prepared select by roll**

```php
<?php
$pdo = new PDO('sqlite::memory:', null, null, [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]);
$pdo->exec("CREATE TABLE student (roll INTEGER PRIMARY KEY, name TEXT)");
$pdo->exec("INSERT INTO student VALUES (101, 'Meera'), (102, 'Arjun')");
$stmt = $pdo->prepare('SELECT name FROM student WHERE roll = ?');
foreach (['102', '102 OR 1=1'] as $userInput) {
    $stmt->execute([$userInput]);
    $name = $stmt->fetchColumn();
    echo $userInput . ' -> ' . ($name !== false ? htmlspecialchars($name) : 'not found') . "\n";
}
```

```output
102 -> Arjun
102 OR 1=1 -> not found
```

The attack string is compared as one value, so it matches nothing.

**8. SQL injection in two sentences.** SQL injection happens when user input is pasted into a query and changes its structure, for example turning a login check into a condition that is always true. Prepared statements prevent it by sending the SQL and the values separately, so input is always treated as data.

**9. Hash and verify**

```php
<?php
$stored = password_hash('Library#42', PASSWORD_DEFAULT);
echo (password_verify('Library#42', $stored) ? 'match' : 'no match') . ' ' . (password_verify('library#42', $stored) ? 'match' : 'no match') . "\n";
```

```output
match no match
```

Passwords are case-sensitive, so the lowercase attempt fails.

**10. Pages that need session_start().** Every page that reads or writes `$_SESSION` must call it first, before any output. Three typical pages: `login.php` starts the session, calls `session_regenerate_id(true)` and stores the user id after `password_verify` succeeds; `dashboard.php` (and every protected page) starts the session and redirects to the login page if the user id is missing; `logout.php` starts the session, clears `$_SESSION` and calls `session_destroy()`.

?? Last line printed by solution 1? | 7 x 5 = 35 | 7 x 10 = 70* | 70 alone | The loop now runs to 10.
?? Why use PDO for MySQL on XAMPP? | Faster than HTML | Same API as the SQLite practice, plus prepared statements* | PHP requires it | Only the DSN changes between databases.
?? In solution 7, why does 102 OR 1=1 find nothing? | SQLite bug | It is bound as one value, not SQL* | The roll is wrong | Prepared statements keep input as data.

Q: Are normal forms still asked alongside PHP database projects?
A: Yes. You are expected to design tables without repeating groups (first normal form) and without duplicated facts, such as storing the course fee once in a course table instead of on every student row. PHP then reads the normalised tables through SQL joins.
T: Practice
