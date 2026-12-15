---
id: php-sessions
title: Sessions and login state
level: 2
minutes: 10
module: Part 3: Web PHP
---
HTTP forgets you after every page. Yet the student portal remembers that roll 101 logged in, and the canteen site keeps your cart while you browse. That memory is a **session**, and "cookie versus session" is one of the most common PHP viva questions.

## How a session works, step by step

1. The page calls `session_start()`.
2. PHP creates a random **session id** and sends it to the browser in a cookie (named `PHPSESSID` by default).
3. Data you put in `$_SESSION` is saved **on the server**, filed under that id.
4. On the next page the browser sends the cookie back; `session_start()` finds the id and reloads `$_SESSION`.
5. `session_destroy()` (on logout) deletes the server-side data.

| | Cookie | Session |
|---|---|---|
| Stored where | In the browser | On the server |
| User can read or edit it? | Yes | No, only the id |
| Size | About 4 KB per cookie | Limited by server storage |
| Good for | Theme choice, "remember me" token | Logged-in user id, cart |

## Store student id

```php
<?php
session_start();
$_SESSION['roll'] = 101;
echo 'Logged roll ' . $_SESSION['roll'] . "\n";
```

```output
Logged roll 101
```

## Login, check, logout

```php
<?php
session_start();

function login(int $roll): void
{
    session_regenerate_id(true);
    $_SESSION['roll'] = $roll;
    $_SESSION['cart'] = [];
}

function isLoggedIn(): bool
{
    return isset($_SESSION['roll']);
}

login(101);
$_SESSION['cart'][] = 'Masala dosa';
$_SESSION['cart'][] = 'Tea';
echo 'Logged in? ' . (isLoggedIn() ? 'yes' : 'no') . "\n";
echo 'Cart items: ' . count($_SESSION['cart']) . "\n";
$_SESSION = [];
session_destroy();
echo 'After logout? ' . (isLoggedIn() ? 'yes' : 'no') . "\n";
```

```output
Logged in? yes
Cart items: 2
After logout? no
```

- `session_regenerate_id(true)` gives the user a fresh id at login and deletes the old one. This defeats **session fixation**, where an attacker plants a known id before the victim logs in.
- Logout clears the array (`$_SESSION = []`) and then destroys the stored data.

On a real site every protected page starts with:

```php
<?php
session_start();
$_SESSION['roll'] = 101; // demo only: pretend login.php set this earlier
if (!isset($_SESSION['roll'])) {
    echo "Redirect to login.php\n";
} else {
    echo "Show the marks page\n";
}
```

```output
Show the marks page
```

In production the first branch would be `header('Location: login.php'); exit;`.

> warn: Common mistake: calling `session_start()` after some HTML has been echoed. On Apache you get "headers already sent", because the session cookie is a header and must go before any output. Put `session_start()` on the very first lines.

> note: The command line has no browser, so these samples run but no cookie is actually sent. The same code works unchanged under Apache or `php -S`.

?? Where does $_SESSION data live? | In the browser only | On the server* | Always in the URL | Only the session id travels in a cookie.
?? When must session_start be called? | After the HTML | Before any output* | Never on forms | The session cookie is a header.
?? Why call session_regenerate_id(true) at login? | Speed | To prevent session fixation* | To log out | It replaces any id an attacker may have planted.

Q: What is the difference between a cookie and a session?
A: A cookie is a small value stored in the browser and sent with every request; the user can read and change it. A session keeps the data on the server and gives the browser only a random id in a cookie, so sensitive state like the logged-in user id cannot be tampered with.
T: Sessions
