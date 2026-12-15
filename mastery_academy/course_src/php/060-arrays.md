---
id: php-arrays
title: Indexed and associative arrays
level: 1
minutes: 9
module: Part 2: Language core
---
A class list, a marks register, a row fetched from MySQL: in PHP all of these are **arrays**. Database results arrive as arrays, so being fluent with them makes the later database lessons easy.

A PHP array is an **ordered map**: every value has a key. Keys can be integers (an indexed list) or strings (an associative array).

## Kinds of arrays

| Kind | Example | Read |
|---|---|---|
| Indexed | `$names = ['Ravi', 'Anita'];` | `$names[0]` is `Ravi` |
| Associative | `$marks = ['Maths' => 42];` | `$marks['Maths']` is `42` |
| Integer keys you choose | `[101 => 78, 102 => 65]` | `$m[101]` is `78` |
| Nested | `['name' => 'Jo', 'marks' => [40, 52]]` | `$s['marks'][1]` is `52` |

## Roll to marks map

```php
<?php
$marks = [
    101 => 78,
    102 => 65,
];
echo $marks[101] . ' ' . $marks[102] . "\n";
$marks[] = 90;
$marks[110] = 55;
print_r($marks);
echo 'Count: ' . count($marks) . "\n";
```

```output
78 65
Array
(
    [101] => 78
    [102] => 65
    [103] => 90
    [110] => 55
)
Count: 4
```

`$marks[] = 90` appends using the next integer key, one more than the largest so far (103).

## Useful functions

```php
<?php
$subjects = ['Maths' => 42, 'Physics' => 38, 'Chemistry' => 29];
echo 'Average: ' . round(array_sum($subjects) / count($subjects), 2) . "\n";
echo 'Has Physics? ' . (array_key_exists('Physics', $subjects) ? 'yes' : 'no') . "\n";
echo 'Any 42? ' . (in_array(42, $subjects, true) ? 'yes' : 'no') . "\n";
arsort($subjects);
echo 'Best: ' . array_key_first($subjects) . "\n";
$passed = array_filter($subjects, fn(int $m): bool => $m >= 35);
echo 'Passed: ' . implode(', ', array_keys($passed)) . "\n";
```

```output
Average: 36.33
Has Physics? yes
Any 42? yes
Best: Maths
Passed: Maths, Physics
```

Check: (42 + 38 + 29) / 3 = 109 / 3 = 36.33. `arsort` sorts by value, highest first, and keeps the keys.

| Function | Does |
|---|---|
| `count($a)` | Number of elements |
| `array_key_exists($k, $a)` | Is the key present? |
| `in_array($v, $a, true)` | Is the value present (strict)? |
| `sort` / `asort` / `ksort` | Sort values / values keeping keys / by keys |
| `implode(', ', $a)` | Join values into one string |

> warn: Common mistake: using `sort()` on an associative array. `sort` throws away the string keys and renumbers 0, 1, 2. Use `asort` or `arsort` to keep subject names.

> tip: `print_r` and `var_dump` are your best debugging tools for arrays. Wrap the output in `<pre>` when viewing in a browser.

?? Value at key 101? | 65 | 78* | 101 | Associative lookup by key.
?? Arrays in PHP are? | Fixed C arrays only | Ordered maps that also act as lists* | Objects only | Every value has a key.
?? $marks[] = 90 after keys 101 and 102 uses key? | 0 | 103* | 90 | Next integer key after the largest.

Q: What is the difference between count() and sizeof()?
A: They are aliases and return the number of elements. Prefer count() because it is the name everyone reads first.
T: Arrays
