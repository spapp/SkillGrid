---
id: php-control
title: if, else and elseif
level: 1
minutes: 8
module: Part 2: Language core
---
Pass or fail, hostel fee concession or not, late fine or no fine: every real program decides. PHP's `if` works like C's, but its loose comparison `==` versus strict `===` is a favourite viva trap.

## Pass mark

```php
<?php
$marks = 34;
if ($marks >= 35) {
    echo "Pass\n";
} else {
    echo "Fail\n";
}
```

```output
Fail
```

## Grades with elseif

```php
<?php
function grade(int $m): string
{
    if ($m >= 75) {
        return 'Distinction';
    } elseif ($m >= 60) {
        return 'First class';
    } elseif ($m >= 35) {
        return 'Pass';
    }
    return 'Fail';
}

foreach ([82, 64, 35, 20] as $m) {
    echo $m . ' => ' . grade($m) . "\n";
}
```

```output
82 => Distinction
64 => First class
35 => Pass
20 => Fail
```

Order matters: test the highest band first. If `>= 35` came first, 82 would wrongly print "Pass".

## Comparison operators

| Operator | Meaning | `"35" OP 35` |
|---|---|---|
| `==` | Equal after type juggling | true |
| `===` | Same value **and** same type | false |
| `!=` / `!==` | Not equal (loose / strict) | false / true |
| `<=>` | Spaceship: -1, 0 or 1 | 0 |

```php
<?php
$fromForm = "35";
var_dump($fromForm == 35);
var_dump($fromForm === 35);
var_dump(0 == "a");
var_dump(null ?? 'no remark');
echo match (true) {
    (int) $fromForm >= 35 => "Eligible\n",
    default => "Not eligible\n",
};
```

```output
bool(true)
bool(false)
bool(false)
string(9) "no remark"
Eligible
```

`0 == "a"` is `false` in PHP 8. In PHP 7 it was `true`, which is why old textbooks still warn about it.

`match` (PHP 8) is a stricter, shorter `switch`: it compares with `===` and returns a value.

> warn: Common mistake: writing `if ($marks = 35)` with a single `=`. That assigns 35 and is always true. Use `==` or, better, `===`.

> tip: Prefer `===` unless you have a reason. Values from forms are strings, so cast first (`(int) $_POST['marks']`) and then compare strictly.

?? Output for 34 in the pass-mark sample? | Pass | Fail* | Nothing | 34 is below 35.
?? === checks? | Value only | Value and type* | Reference | It is strict comparison.
?? What is 0 == "a" in PHP 8? | true | false* | TypeError | PHP 8 compares a number with a non-numeric string as strings.

Q: Which values are falsy in PHP?
A: false, 0, 0.0, "", "0", null and an empty array. Almost everything else is truthy, including "0.0" and " " (a space), which are common exam edge cases.
T: Control
