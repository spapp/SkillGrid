---
id: php-loops
title: while, for and foreach
level: 1
minutes: 9
module: Part 2: Language core
---
Adding up a semester's fees, printing a multiplication table, or listing every student in a class all need loops. PHP has the C loops you know plus **foreach**, which is the everyday way to walk arrays.

## The four loops

| Loop | Use it when | Runs body at least once? |
|---|---|---|
| `for` | You know the count (1 to 10) | No |
| `while` | You loop until a condition changes | No |
| `do ... while` | The body must run once first (menus) | Yes |
| `foreach` | You walk every item of an array | No |

## Sum fees with foreach

```php
<?php
$fees = [12000, 1500, 500];
$total = 0;
foreach ($fees as $f) {
    $total += $f;
}
echo "Total Rs $total\n";
echo 'Same with array_sum: Rs ' . array_sum($fees) . "\n";
```

```output
Total Rs 14000
Same with array_sum: Rs 14000
```

Check: 12000 + 1500 + 500 = 14000.

## Key and value

When keys mean something (roll numbers, item names), use `$key => $value`.

```php
<?php
$canteen = ['Dosa' => 40, 'Tea' => 10, 'Samosa' => 15];
$bill = 0;
foreach ($canteen as $item => $price) {
    echo str_pad($item, 8) . "Rs $price\n";
    $bill += $price;
}
echo "Bill Rs $bill\n";
```

```output
Dosa    Rs 40
Tea     Rs 10
Samosa  Rs 15
Bill Rs 65
```

`str_pad($item, 8)` pads the name with spaces to 8 characters so prices line up.

## for and while

```php
<?php
for ($over = 1; $over <= 3; $over++) {
    echo "Over $over\n";
}
$runs = 0;
$ball = 0;
$scores = [4, 1, 6, 0, 2];
while ($runs < 10) {
    $runs += $scores[$ball];
    $ball++;
}
echo "Crossed 10 runs after $ball balls ($runs runs)\n";
```

```output
Over 1
Over 2
Over 3
Crossed 10 runs after 3 balls (11 runs)
```

Trace: 4, then 5, then 11. After the third ball `$runs` is 11, so the condition `11 < 10` is false and the loop stops.

`break` leaves a loop early; `continue` skips to the next round.

> warn: Common mistake: a `while` loop whose condition never changes, for example forgetting `$ball++`. The script hangs until PHP's time limit kills it.

> tip: In exam traces, write a small table of variable values after each round. It is the fastest way to get "what is the output" questions right.

?? Total printed in the first sample? | 500 | 14000* | 12000 | 12000 + 1500 + 500.
?? foreach is best for? | Only strings | Walking arrays* | SQL only | It is the idiomatic array loop.
?? How many balls in the while sample? | 2 | 3* | 5 | Runs go 4, 5, 11; the loop stops after the third ball.

Q: What is the difference between while and do-while in PHP?
A: Same as in C. while checks the condition first, so the body may run zero times. do-while runs the body once and then checks, so it always runs at least once.
T: Loops
