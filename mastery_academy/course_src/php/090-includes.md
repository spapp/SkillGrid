---
id: php-includes
title: include, require and layouts
level: 2
minutes: 9
module: Part 3: Web PHP
---
A college site with ten pages should not have the same navbar typed ten times. When the principal asks to add a "Results" link, you want to change one file. PHP's **include** and **require** pull shared files into every page.

## The four statements

| Statement | If the file is missing | If already included |
|---|---|---|
| `include 'x.php';` | Warning, script continues | Includes again |
| `require 'x.php';` | Fatal error, script stops | Includes again |
| `include_once` | Warning | Skips |
| `require_once` | Fatal error | Skips |

Use `require_once` for files the page cannot work without (config, database connection, functions). Use `include` for optional bits like an ad banner.

## A typical project layout

```text
site/
  config.php        database settings (keep out of public repos)
  header.php        <!DOCTYPE>, <head>, navbar
  footer.php        footer, closing tags
  fees.php          require __DIR__ . '/header.php'; ... page body ... require __DIR__ . '/footer.php';
```

`__DIR__` is the folder of the current file, so the path works no matter which folder the page was opened from.

## Simple layout pieces (one runnable file)

Checked samples must be a single file, so this one uses functions in place of separate header and footer files. The idea is identical.

```php
<?php
function render_header(string $title): void
{
    echo "<!DOCTYPE html><html><head><title>" . htmlspecialchars($title) . "</title></head><body>";
}
function render_footer(): void
{
    echo "</body></html>";
}
render_header('Fees');
echo '<p>Semester Rs 45000</p>';
render_footer();
```

```output
<!DOCTYPE html><html><head><title>Fees</title></head><body><p>Semester Rs 45000</p></body></html>
```

## Real include, created on the fly

This sample writes a small file into the system temp folder, then includes it, so you can see `require_once` and its return value working.

```php
<?php
$file = sys_get_temp_dir() . '/college_config_demo.php';
file_put_contents($file, "<?php\nreturn ['college' => 'Riverside College', 'fee' => 45000];\n");
$config = require $file;
echo $config['college'] . ' fee Rs ' . $config['fee'] . "\n";
$again = require_once $file;
var_dump($again);
$missing = @include sys_get_temp_dir() . '/no_such_file_123.php';
var_dump($missing);
unlink($file);
```

```output
Riverside College fee Rs 45000
bool(true)
bool(false)
```

Step by step:

1. A config file can `return` an array; `require` hands that array back.
2. `require_once` sees the file was already loaded and returns `true` instead of loading again.
3. `include` of a missing file returns `false` (the `@` hides the warning just for this demo).

> warn: Common mistake: committing `config.php` with the database password to a public repository. Keep it out of version control or read secrets from environment variables, and keep it outside the web root where possible.

> tip: Viva line: "require for must-have files, include for optional ones, and `_once` when the file defines functions, to avoid 'cannot redeclare function' errors."

?? require vs include when the file is missing? | Same | require stops the script* | include always crashes | Fatal error versus warning.
?? Why split the header into its own file? | Faster SQL | Reuse the navigation on every page* | A PHP rule | One change updates all pages.
?? What does require_once return if the file is already included? | false | true* | The array again | It skips loading and returns true.

Q: What is the __DIR__ constant?
A: The absolute folder of the current file. Use it for reliable paths, as in require __DIR__ . '/config.php';, so includes still work when the page is opened from a different folder.
T: Web
