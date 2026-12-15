---
id: pb-operators
title: Operators and expressions
level: 1
minutes: 8
module: Part 2: Core ideas
---
**Operators** combine values: `+ - * /` for arithmetic, and comparisons like `<`, `>`, `==` for decisions. An **expression** evaluates to one value, for example `marks * 2 + 5`.

Why it matters: "find the output" questions in board and placement papers are mostly operator questions — integer division, remainder and precedence. Get these three right and you collect easy marks.

## Arithmetic you already use

| Expression | Meaning | Result |
|---|---|---|
| 18 + 7 | Add | 25 |
| 100 - 18 | Subtract | 82 |
| 50 / 4 | Divide (watch remainders) | 12.5, or 12 in integer math |
| 17 % 5 | Remainder (modulo) | 2 |

## Kinds of operators

- **Arithmetic**: `+ - * / %`
- **Comparison** (relational): `< > <= >= == !=` — the answer is true or false.
- **Logical**: AND, OR, NOT — combine conditions, e.g. marks ≥ 35 AND attendance ≥ 75.
- **Assignment**: `=` stores a value in a variable.

## Precedence: who goes first

Like BODMAS in maths, `*`, `/` and `%` run before `+` and `-`. Brackets override everything.

| Expression | Steps | Result |
|---|---|---|
| 2 + 3 * 4 | 3 * 4 = 12, then 2 + 12 | 14 |
| (2 + 3) * 4 | 2 + 3 = 5, then 5 * 4 | 20 |

## Average of three test marks

```bash
#!/bin/bash
t1=16
t2=18
t3=14
sum=$((t1 + t2 + t3))
avg=$((sum / 3))
echo "Average marks: $avg"
```

```output
Average marks: 16
```

The sum is 48 and 48 / 3 is exactly 16. Now try marks that do not divide evenly.

## Integer division and remainder together

```bash
#!/bin/bash
sum=49
echo "49 / 3 = $((sum / 3))"
echo "49 % 3 = $((sum % 3))"
echo "Precedence: $((2 + 3 * 4))"
```

```output
49 / 3 = 16
49 % 3 = 1
Precedence: 14
```

49 / 3 is really 16.33, but integer division drops the decimal and gives 16. The leftover 1 is what `%` returns. You will see the same behaviour in C when both operands are integers.

> warn: Common mistake: `=` stores a value, `==` checks equality in conditions. Exams love trick questions mixing them up.

> tip: Exam tip: for any "find the output" question, rewrite the expression with brackets showing precedence before you calculate. It stops you from adding before multiplying.

?? What does `%` give for `23 % 4`? | 5 | 3* | 5.75 | Modulo is the remainder after division: 23 = 4×5 + 3.
?? Which operator tests whether two values are equal? | = | ==* | := | Single = is assignment in most languages.
?? What is the integer result of 49 / 3? | 16.33 | 16* | 17 | Integer division drops the fraction without rounding.

Q: Why might `average = total / 3` be wrong in an integer-only language?
A: If total is not divisible by 3, integer division drops the fraction, so 49 / 3 gives 16 instead of 16.33. Use float division when the problem wants decimals, and follow the question's rounding rule.
T: Operators
