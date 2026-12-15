---
id: php-mini-login
title: Mini project — login check sketch
level: 3
minutes: 14
module: Part 5: Security and projects
---
Almost every final-year PHP project has a login page, and examiners read it closely for security mistakes. This mini project puts together prepared statements, `password_verify`, and sessions into one correct login flow.

## The flow

1. **Register:** hash the password with `password_hash`, insert with a prepared statement.
2. **Login:** fetch the row by email with a prepared statement.
3. **Verify:** `password_verify(typed, stored)`.
4. **Start session:** `session_regenerate_id(true)`, then store the user id.
5. **Protect pages:** each page checks the session.
6. **Logout:** clear and destroy the session.

| Mistake | Fix used here |
|---|---|
| SQL built with `$email` pasted in | `prepare('... WHERE email = ?')` |
| Plain-text passwords | `password_hash` / `password_verify` |
| "Wrong email" vs "wrong password" messages | One generic "Invalid email or password" |
| Same session id before and after login | `session_regenerate_id(true)` |
| Password kept in the session | Store only the user id |

The sample uses `sqlite::memory:` so it runs offline; with MySQL you change only the DSN, user and password.

## Short version

```php
<?php
session_start();
$pdo = new PDO('sqlite::memory:');
$pdo->exec('CREATE TABLE user (email TEXT, pass TEXT)');
$hash = password_hash('secret123', PASSWORD_DEFAULT);
$pdo->prepare('INSERT INTO user VALUES (?, ?)')->execute(['a@college.edu', $hash]);
$email = 'a@college.edu';
$pass = 'secret123';
$stmt = $pdo->prepare('SELECT pass FROM user WHERE email = ?');
$stmt->execute([$email]);
$row = $stmt->fetch(PDO::FETCH_ASSOC);
if ($row && password_verify($pass, $row['pass'])) {
    session_regenerate_id(true);
    $_SESSION['email'] = $email;
    echo "Welcome\n";
} else {
    echo "Denied\n";
}
```

```output
Welcome
```

## Full version with functions

```php
<?php
session_start();
$pdo = new PDO('sqlite::memory:', null, null, [
    PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
]);
$pdo->exec('CREATE TABLE user (id INTEGER PRIMARY KEY, email TEXT UNIQUE, name TEXT, pass TEXT)');

function register(PDO $pdo, string $email, string $name, string $password): void
{
    $stmt = $pdo->prepare('INSERT INTO user (email, name, pass) VALUES (?, ?, ?)');
    $stmt->execute([strtolower(trim($email)), $name, password_hash($password, PASSWORD_DEFAULT)]);
}

function login(PDO $pdo, string $email, string $password): bool
{
    $stmt = $pdo->prepare('SELECT id, name, pass FROM user WHERE email = ?');
    $stmt->execute([strtolower(trim($email))]);
    $user = $stmt->fetch();
    if (!$user || !password_verify($password, $user['pass'])) {
        return false;
    }
    session_regenerate_id(true);
    $_SESSION['user_id'] = (int) $user['id'];
    $_SESSION['name'] = $user['name'];
    return true;
}

register($pdo, 'priya@riverside.edu', 'Priya', 'Mess@2026');

$attempts = [
    ['priya@riverside.edu', 'wrongpass'],
    ['nobody@riverside.edu', 'Mess@2026'],
    [' Priya@Riverside.edu ', 'Mess@2026'],
];
$messages = [];
foreach ($attempts as [$e, $p]) {
    $messages[] = login($pdo, $e, $p) ? 'Welcome, ' . htmlspecialchars($_SESSION['name']) : 'Invalid email or password';
}
echo implode("\n", $messages) . "\n";
echo 'Session user id: ' . ($_SESSION['user_id'] ?? 'none') . "\n";
echo 'Password in session? ' . (isset($_SESSION['pass']) ? 'yes' : 'no') . "\n";
```

```output
Invalid email or password
Invalid email or password
Welcome, Priya
Session user id: 1
Password in session? no
```

Trace:

1. Wrong password: row found, `password_verify` fails.
2. Unknown email: no row, same message, so an attacker cannot learn which emails are registered.
3. Mixed case and spaces: `trim` and `strtolower` normalise the email, so Priya logs in.

The messages are collected first and echoed at the end, because `session_regenerate_id()` sends a new cookie header and must run before any output.

On Apache the protected page then starts with `session_start();` and redirects to `login.php` when `$_SESSION['user_id']` is not set.

> warn: Common mistake: `SELECT * FROM user WHERE email='$email' AND pass='$pass'`. It is open to SQL injection and implies plain-text passwords. Fetch by email with a placeholder, then call `password_verify` in PHP.

> tip: Limit repeated failures (for example, five wrong attempts locks the account for 15 minutes). Mention it in the viva as the next improvement.

?? Output for the correct password in the short version? | Denied | Welcome* | Error | The hash verifies and the session is set.
?? How does the email lookup avoid injection? | String concat SQL | A prepared ? placeholder* | Using GET only | The value is bound separately.
?? Why show the same message for wrong email and wrong password? | Less code | Attackers cannot tell which emails exist* | PHP requires it | It avoids account enumeration.

Q: What should you store in the session after login?
A: The user id (and perhaps a display name or role), never the password or its hash. Protected pages check isset($_SESSION['user_id']) and load anything else from the database.
T: Projects
