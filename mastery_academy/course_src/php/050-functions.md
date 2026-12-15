---
id: php-functions
title: Functions and return
level: 1
minutes: 9
module: Part 2: Language core
---
A college project that calculates GST on canteen items in five different pages should not repeat the formula five times. Functions let you write the rule once, test it once and reuse it everywhere.

## Function features

| Feature | Syntax | Example |
|---|---|---|
| Parameter type | `int $price` | Rejects non-numeric values; with `declare(strict_types=1)` also rejects strings like `"500"` |
| Default value | `int $rate = 5` | Caller may skip it |
| Return type | `): int` | Documents and enforces the result |
| Named argument (PHP 8) | `gst(rate: 18, price: 500)` | Order no longer matters |
| No result | `): void` | Function only prints or saves |

## GST function

```php
<?php
function gst(int $price, int $rate = 5): int
{
    return intdiv($price * $rate, 100);
}

echo gst(1000) . ' ' . gst(1000, 18) . "\n";
echo gst(rate: 12, price: 250) . "\n";
```

```output
50 180
30
```

Trace: 1000 × 5 / 100 = 50; 1000 × 18 / 100 = 180; 250 × 12 / 100 = 30. `intdiv` gives a whole-rupee result.

## Scope: functions do not see outside variables

```php
<?php
$hostelFee = 18000;

function withMess(int $fee, int $mess = 3200): int
{
    return $fee + $mess;
}

function broken(): string
{
    return isset($hostelFee) ? 'seen' : 'not seen';
}

echo withMess($hostelFee) . "\n";
echo broken() . "\n";
$double = fn(int $x): int => $x * 2;
echo $double(withMess(1000, 500)) . "\n";
```

```output
21200
not seen
3000
```

- `withMess` gets the fee as a parameter: 18000 + 3200 = 21200.
- `broken` cannot see `$hostelFee`; variables inside a function are local.
- `fn(...) => ...` is an **arrow function** (PHP 7.4+): a short function you can store in a variable. Here (1000 + 500) × 2 = 3000.

## Steps to write a good function

1. Name it as a verb: `calculateFine`, `gradeFor`.
2. Pass everything it needs as parameters.
3. Return a value instead of echoing, so other code can reuse it.
4. Add types for parameters and return.

> warn: Common mistake: using a global variable inside a function and getting "Undefined variable". Pass the value as a parameter instead of reaching for `global`.

> note: Function names are case-insensitive (`GST()` calls `gst()`), but variable names are case-sensitive (`$Fee` and `$fee` differ). This contrast is a common viva question.

?? First number printed by gst(1000)? | 180 | 50* | 5 | Default rate 5 percent of 1000.
?? What does : int after the parameters mean? | A loop | A return type declaration* | Visibility | The function must return an int.
?? Why does broken() print not seen? | Typo | Functions have their own local scope* | isset is wrong | Outside variables are not visible inside a function.

Q: What does the global keyword do, and should you use it?
A: global $x pulls a variable from the global scope into a function. Avoid it in new code because hidden dependencies make bugs hard to trace; pass values as parameters or use classes instead.
T: Functions
