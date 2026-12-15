---
id: php-variables
title: Variables, echo and types
level: 1
minutes: 9
module: Part 1: Start here
---
Every PHP program, from a canteen bill to a marksheet, starts by storing values in variables. PHP's loose typing is also the source of classic viva questions like "what is `"40" + 2`?", so it pays to know the rules exactly.

Variables start with `$`, need no declaration, and take their type from the value. **echo** prints.

## The basic types

| Type | Example | Note |
|---|---|---|
| int | `$marks = 42;` | Whole numbers |
| float | `$fee = 1250.50;` | Decimals; prints as `1250.5` |
| string | `$name = 'Anita';` | Single or double quotes |
| bool | `$passed = true;` | `echo true` prints `1`, `echo false` prints nothing |
| null | `$remark = null;` | No value |

```php
<?php
$student = 'Anita';
$marks = 42;
$fee = 1250.50;
echo $student . ' scored ' . $marks . ' fee Rs ' . $fee . "\n";
echo gettype($marks) . ' ' . gettype($fee) . ' ' . gettype($student) . "\n";
```

```output
Anita scored 42 fee Rs 1250.5
integer double string
```

`gettype()` calls a float "double" for historical reasons.

## Quotes and joining

- Double quotes expand variables: `"Hi $student"` gives `Hi Anita`. Single quotes do not.
- `.` joins strings. `+` is always arithmetic, never joining.

## `+` versus `.`

```php
<?php
$typed = "40";
var_dump($typed + 2);
var_dump($typed . 2);
var_dump((int) "45 marks");
$total = (int) $typed + (int) "38";
echo "Total $total\n";
try {
    $bad = "abc" + 2;
} catch (TypeError $e) {
    echo "TypeError: cannot add a non-numeric string\n";
}
```

```output
int(42)
string(3) "402"
int(45)
Total 78
TypeError: cannot add a non-numeric string
```

Step by step:

1. `"40" + 2` converts the numeric string to a number and gives `42`.
2. `"40" . 2` turns 2 into text and joins: `"402"`.
3. `(int) "45 marks"` reads the leading digits and gives `45`.
4. In PHP 8, `"abc" + 2` throws a `TypeError` because `"abc"` is not numeric at all.

Form values from `$_POST` are always strings, so cast them with `(int)` or `(float)` before doing maths.

> warn: Common mistake: using `+` to join strings, as in JavaScript. In PHP `+` is always arithmetic; `"Roll " + 5` throws a TypeError. Use `.` to join.

> note: `var_dump()` shows both type and value, so use it in viva demos instead of `echo` when the type matters.

?? Concatenation operator in PHP? | + | .* | & | The dot joins strings.
?? What is "40" + 2 in PHP 8? | "402" | 42* | TypeError | + is always arithmetic; numeric strings are converted.
?? What does "abc" + 2 do in PHP 8? | Gives 2 | Throws a TypeError* | Gives "abc2" | Non-numeric strings in arithmetic throw in PHP 8.

Q: What is the difference between echo and print?
A: Both output text. echo is a language construct that can take several comma-separated arguments and returns nothing; print takes one argument and returns 1, so it can be used inside an expression. Either is fine in labs.
T: Basics
