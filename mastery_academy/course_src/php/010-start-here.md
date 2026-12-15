---
id: php-start-here
title: Start here — PHP on your machine
level: 1
minutes: 8
module: Part 1: Start here
---
The fee portal, attendance register or library system in your final-year project almost always needs a server that talks to a database. **PHP** is still the most common choice in college labs because it is free, runs on XAMPP in minutes, and pairs naturally with MySQL.

**PHP** runs on the **server**. The browser asks for a page, PHP runs your code (reads the database, checks the login), and sends back plain **HTML**. The visitor never sees your PHP source.

## Ways to run PHP for free

| Platform / tool | How to install | How to run |
|---|---|---|
| Windows lab PC | Install **XAMPP** (Apache + MariaDB + PHP) | Put files in `C:\xampp\htdocs\site`, open `http://localhost/site` |
| macOS | `brew install php` (macOS stopped bundling PHP from Monterey onwards) | `php hello.php` |
| Linux | `sudo apt install php-cli php-sqlite3` | `php hello.php` |
| Any of the above | PHP's built-in server | `php -S localhost:8080` in the project folder, then open `http://localhost:8080` |

Check the install with `php -v`. This course targets **PHP 8**.

## Your first script

```php
<?php
$college = 'Riverside College';
$students = 120;
echo "Welcome to $college\n";
echo "Seats this year: $students\n";
echo 'PHP major version: ' . PHP_MAJOR_VERSION . "\n";
```

```output
Welcome to Riverside College
Seats this year: 120
PHP major version: 8
```

## How a request works, step by step

1. The browser requests `http://localhost/site/fees.php`.
2. Apache (or the built-in server) hands the file to the PHP engine.
3. PHP runs the code; anything you `echo` becomes the response body.
4. The browser receives only the resulting HTML.

Every checked sample in this course is a complete `<?php` file you can save and run with `php file.php`. A file that is only PHP should not end with `?>`, so no stray blank line is sent by accident.

> warn: Common mistake: double-clicking a `.php` file so it opens as `file:///...` in the browser. The browser cannot run PHP; you see raw code or a download. Always go through `http://localhost` or the `php` command.

> tip: In labs you will use MySQL through **PDO**. Our database samples use the same PDO code with **SQLite in memory**, so they run without a database server; switching to MySQL only changes the connection string.

?? Where does PHP mainly run? | Inside the browser only | On the server* | On the phone GPU | The browser only receives the HTML result.
?? XAMPP includes? | Only PHP | Apache, MariaDB/MySQL and PHP* | Flutter | It is the classic student stack.
?? How do you install PHP on a current Mac? | It is built in | brew install php* | From the App Store | macOS stopped shipping PHP from Monterey.

Q: What is the difference between PHP and JavaScript in the browser?
A: JavaScript in a page runs in the user's browser, where the user can read and change it. PHP runs on the server, so it can safely use databases, passwords and secret keys that the user must never see.
T: Start here
