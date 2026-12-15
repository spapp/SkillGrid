---
id: dn-control
title: if, switch and loops
level: 1
minutes: 9
module: Part 2: C# language
---
Grading marks, totalling a canteen bill, printing a fee table: almost every lab question is a decision plus a loop. C# uses the same shapes as C and Java, plus a compact **switch expression**.

## The tools

| Construct | Use when | Example |
|---|---|---|
| `if / else` | Two or three branches | Pass or fail |
| `cond ? a : b` | Pick one of two values inline | `"Pass"` or `"Fail"` |
| switch expression | Map a value to a result | Marks band to grade |
| `for` | You need the index or a count | Rows 1 to 5 of a table |
| `foreach` | Visit every item of a collection | Every fee in a list |
| `while` | Repeat until a condition changes | Keep halving until below 10 |

## Pass or fail

```csharp
int marks = 34;
string result = marks >= 35 ? "Pass" : "Fail";
Console.WriteLine(result);
```

```output
Fail
```

## Grades with a switch expression and a loop

```csharp
int[] marks = { 92, 78, 61, 34 };
foreach (int m in marks)
{
    string grade = m switch
    {
        >= 90 => "A+",
        >= 75 => "A",
        >= 35 => "B",
        _ => "F",
    };
    Console.WriteLine($"{m} -> {grade}");
}

int total = 0;
for (int i = 0; i < marks.Length; i++)
{
    if (marks[i] < 35) continue;
    total += marks[i];
}
Console.WriteLine($"Total of passed papers: {total}");
```

```output
92 -> A+
78 -> A
61 -> B
34 -> F
Total of passed papers: 231
```

How the switch expression works, step by step:

1. C# checks each arm from top to bottom.
2. `>= 90` is a **relational pattern** (C# 9+). The first arm that matches wins.
3. `_` is the **discard** pattern and catches everything else.

So order matters: if `>= 35` came first, 92 would become `"B"`.

In the `for` loop, `continue` skips the 34, so the total is 92 + 78 + 61 = 231. `break` would leave the loop completely.

## while for "repeat until"

A `while` loop checks the condition before each round. A `do { } while (...)` loop runs the body at least once, which suits "show menu, then ask again".

> warn: Common mistake: writing `if (marks = 35)`. In C# this does not even compile for an `int`, because `=` assigns and `if` needs a `bool`. Use `==` to compare.

> tip: Exam tip: in a switch expression, put the most specific (highest) band first and always end with `_`. Without `_` the compiler warns that the switch is not exhaustive.

?? Output for marks 34? | Pass | Fail* | 34 | 34 is below the pass mark 35.
?? Ternary syntax? | if: else | condition ? a : b* | switch only | It is an inline if-else expression.
?? What does `continue` do in a loop? | Ends the program | Skips to the next iteration* | Exits the loop | break exits; continue only skips the rest of this round.

Q: foreach vs for?
A: foreach is the idiomatic way to visit every item of any IEnumerable and cannot go out of range. Use for when you need the index, a different step size, or to walk two arrays together.
T: Control
