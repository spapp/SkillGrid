---
id: dn-types
title: Types, var and strings
level: 1
minutes: 9
module: Part 2: C# language
---
Every marks calculator, fee receipt and canteen bill starts with choosing the right type. Pick `int` for money and you lose the paise; pick `double` for money and rounding surprises appear in the total.

## Common built-in types

| Type | Kind | Example value | Use for |
|---|---|---|---|
| `int` | value | `42` | Marks, roll numbers, counts |
| `long` | value | `9876543210` | Large numbers like phone-sized IDs |
| `double` | value | `72.5` | Percentages, measurements |
| `decimal` | value | `1250.50m` | Money (exact base-10) |
| `bool` | value | `true` | Pass/fail flags |
| `char` | value | `'A'` | A single grade letter |
| `string` | reference | `"Anita"` | Names, text |

**Value types** hold the data directly; copying one copies the value. **Reference types** hold a reference to an object; copying one copies the reference.

## var and interpolation

```csharp
int marks = 42;
double fee = 1250.50;
string name = "Anita";
var total = marks + 38;
Console.WriteLine($"{name} fee Rs {fee} pair sum {total}");
Console.WriteLine($"{name} has {name.Length} letters, upper: {name.ToUpper()}");
```

```output
Anita fee Rs 1250.5 pair sum 80
Anita has 5 letters, upper: ANITA
```

`var` is still strongly typed: the compiler sees `42 + 38` and makes `total` an `int` forever. `$"..."` is string interpolation; expressions go inside `{ }`.

## Integer division and decimal money

```csharp
int a = 7, b = 2;
Console.WriteLine(a / b);
Console.WriteLine(a / 2.0);
decimal canteen = 0.1m + 0.2m;
double approx = 0.1 + 0.2;
Console.WriteLine(canteen == 0.3m);
Console.WriteLine(approx == 0.3);
```

```output
3
3.5
True
False
```

`7 / 2` is `3` because both are `int`. `decimal` stores 0.1 exactly; `double` does not, so `0.1 + 0.2 == 0.3` is `False`.

## Strings are immutable

`ToUpper()`, `Replace()` and `Trim()` return a **new** string. The original stays the same. In a loop that joins many pieces, use `StringBuilder`.

> warn: Common mistake: `int avg = total / count;` when you need a percentage. Both are `int`, so the fraction is cut off. Cast one side: `(double)total / count`.

> tip: Exam tip: write the `m` suffix for decimal literals (`450.75m`). Without it, `450.75` is a double and the compiler refuses to assign it to a decimal.

?? `var total = 42 + 38;` makes total a? | string | int* | double | Both operands are int, so the result is int.
?? What does `7 / 2` print in C#? | 3.5 | 3* | 4 | Integer division drops the fraction.
?? Best type for a fee of Rs 1250.50? | int | decimal* | char | decimal stores base-10 values exactly.

Q: What are nullable reference types?
A: A C# 8+ feature (on by default in new projects) where `string` means "never null" and `string?` means "may be null". The compiler warns when you might dereference null, which reduces NullReferenceException bugs.
T: Types
