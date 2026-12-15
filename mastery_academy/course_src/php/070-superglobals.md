---
id: php-superglobals
title: GET, POST and $_SERVER
level: 2
minutes: 10
module: Part 3: Web PHP
---
When a student types a roll number into a result search box, how does PHP receive it? Through **superglobals**: built-in arrays that PHP fills before your script runs. Every form-handling question in labs starts here.

## The main superglobals

| Array | Filled from | Example |
|---|---|---|
| `$_GET` | URL query string | `result.php?roll=101` gives `$_GET['roll']` = `"101"` |
| `$_POST` | Form body sent with `method="post"` | `$_POST['password']` |
| `$_SERVER` | Request and server details | `$_SERVER['REQUEST_METHOD']` is `GET` or `POST` |
| `$_SESSION` | Server-side session store | Lesson on sessions |
| `$_COOKIE` | Cookies the browser sent | `$_COOKIE['theme']` |
| `$_FILES` | Uploaded files | Lesson on uploads |

All values in `$_GET` and `$_POST` are **strings** (or arrays of strings). The user can type anything, so you validate and cast every one.

## Simulated GET (runs on the command line)

On the CLI there is no browser request, so the sample fills `$_GET` by hand. On Apache, PHP fills it from the URL.

```php
<?php
$_GET['roll'] = '101';
$_GET['sem'] = '3abc';
$roll = (int) $_GET['roll'];
$sem = filter_var($_GET['sem'], FILTER_VALIDATE_INT);
$page = (int) ($_GET['page'] ?? 1);
echo "Roll $roll\n";
echo 'Semester valid? ' . ($sem === false ? 'no' : 'yes') . "\n";
echo "Page $page\n";
```

```output
Roll 101
Semester valid? no
Page 1
```

Step by step:

1. `(int) '101'` gives `101`.
2. `filter_var('3abc', FILTER_VALIDATE_INT)` returns `false` because the whole string is not an integer. Use it when bad input must be rejected, not silently cut.
3. `$_GET['page'] ?? 1`: the **null coalescing operator** returns `1` because `page` is missing, with no "undefined index" warning.

## Telling GET from POST

```php
<?php
$_SERVER['REQUEST_METHOD'] = 'POST';
$_POST = ['name' => '  Meera ', 'fee' => '4500'];
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $name = trim($_POST['name'] ?? '');
    $fee = (int) ($_POST['fee'] ?? 0);
    echo 'Saving ' . htmlspecialchars($name) . " with fee Rs $fee\n";
} else {
    echo "Show the empty form\n";
}
```

```output
Saving Meera with fee Rs 4500
```

This "same page shows the form on GET and saves on POST" pattern is used in most college projects.

> warn: Common mistake: putting `$_GET` or `$_POST` values straight into SQL or HTML. Cast or validate them, use prepared statements for SQL, and `htmlspecialchars()` when echoing into a page.

> tip: Never send passwords with GET. They appear in the address bar, browser history and server logs. Use POST for anything sensitive.

?? Where does $_GET data come from? | The response body | The URL query string* | Email | It is visible in the address bar.
?? What does $_GET['page'] ?? 1 give when page is missing? | An error | 1* | null | ?? returns the right side when the left is missing or null.
?? Values in $_POST are of type? | int | string* | bool | Form data always arrives as text.

Q: What does $_REQUEST contain, and why avoid it?
A: It merges GET, POST and, depending on the request_order and variables_order settings in php.ini, COOKIE values. Avoid it because you cannot tell where a value came from, which matters for security reviews.
T: Web
