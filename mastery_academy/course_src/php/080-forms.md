---
id: php-forms
title: Handling HTML forms
level: 2
minutes: 10
module: Part 3: Web PHP
---
Admission enquiry, hostel leave request, feedback form: the first "real" PHP page in most projects receives a form. Doing it safely (trim, validate, escape) is also what examiners look for when they read your code.

## The round trip

1. The HTML form has `method="post"` and `action="enquiry.php"`.
2. The browser sends each field's `name` and value.
3. PHP reads `$_POST['name']`, cleans and validates it.
4. PHP replies with HTML: errors next to the fields, or a success message, or a redirect.

| Step | PHP tool |
|---|---|
| Missing field | `$_POST['x'] ?? ''` |
| Spaces | `trim()` |
| Length | `strlen()` (bytes) or `mb_strlen()` (characters) |
| Email or number | `filter_var($v, FILTER_VALIDATE_EMAIL)`, `FILTER_VALIDATE_INT` |
| Echo back safely | `htmlspecialchars($v)` |

## The form (HTML side)

```html
<!DOCTYPE html>
<html lang="en">
<head><meta charset="utf-8" /><title>Enquiry</title></head>
<body>
  <form method="post" action="enquiry.php">
    <label for="name">Name</label> <input id="name" name="name" />
    <label for="email">Email</label> <input id="email" name="email" type="email" />
    <button type="submit">Send</button>
  </form>
</body>
</html>
```

```output
A simple form with Name and Email boxes and a Send button that posts to enquiry.php
```

## Validate name length (fixed demo input)

```php
<?php
$name = '  Ravi  ';
$name = trim($name);
if (strlen($name) < 2) {
    echo "Invalid\n";
} else {
    echo "Hello $name\n";
}
```

```output
Hello Ravi
```

## Full validation with an error list

On the CLI we fill `$_POST` ourselves; on Apache it comes from the browser.

```php
<?php
$_POST = ['name' => ' <b>Ravi</b> ', 'email' => 'ravi@riverside', 'age' => '19'];
$errors = [];
$name = trim($_POST['name'] ?? '');
$email = trim($_POST['email'] ?? '');
$age = filter_var($_POST['age'] ?? '', FILTER_VALIDATE_INT, ['options' => ['min_range' => 16, 'max_range' => 60]]);
if (strlen($name) < 2) {
    $errors[] = 'Name is too short';
}
if (filter_var($email, FILTER_VALIDATE_EMAIL) === false) {
    $errors[] = 'Email is not valid';
}
if ($age === false) {
    $errors[] = 'Age must be 16 to 60';
}
echo 'Name shown as: ' . htmlspecialchars($name) . "\n";
echo $errors ? 'Errors: ' . implode('; ', $errors) . "\n" : "Saved\n";
```

```output
Name shown as: &lt;b&gt;Ravi&lt;/b&gt;
Errors: Email is not valid
```

`htmlspecialchars` turns `<` and `>` into `&lt;` and `&gt;`, so the browser shows the tags as text instead of running them. That is how you block **XSS** (cross-site scripting). `ravi@riverside` fails because the filter wants a dotted domain such as `riverside.edu`.

> warn: Common mistake: echoing `$_POST['name']` straight back into the page ("Thank you, Ravi"). A user who types `<script>` runs JavaScript on your site. Always wrap user text in `htmlspecialchars()` when it goes into HTML.

> tip: After a successful save, redirect with `header('Location: thanks.php'); exit;`. This Post/Redirect/Get pattern stops a page refresh from submitting the form twice.

?? What does trim do? | Uppercase | Removes leading and trailing whitespace* | Encrypts | It cleans user input.
?? When should you use htmlspecialchars? | Never | When echoing user text into HTML* | Only for SQL | It prevents script injection.
?? Why does ravi@riverside fail FILTER_VALIDATE_EMAIL? | It has an @ | The domain has no dot* | It is too long | The filter expects a domain like riverside.edu.

Q: When do you use a GET form and when a POST form?
A: GET for searches and filters, because the URL can be bookmarked and shared. POST for creating or changing data and for anything sensitive like passwords; the values travel in the request body, not the URL.
T: Forms
