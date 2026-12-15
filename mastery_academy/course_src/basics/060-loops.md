---
id: pb-loops
title: Loops — repeat until done
level: 1
minutes: 9
module: Part 2: Core ideas
---
**Iteration** repeats steps. Print the timetable for Monday to Friday. Sum fees for ten students. Without loops you would copy-paste the same lines — loops let one block run many times.

Why it matters: multiplication tables, star patterns and "sum of first n numbers" appear in nearly every practical exam. A loop that runs one time too many or never stops is the most common way to lose those marks.

## When to use which idea

| Pattern | Use when |
|---|---|
| `while` | Repeat until a condition becomes false (unknown count) |
| `for` | Repeat a known number of times or over a list |
| `do-while` | Body must run at least once, e.g. a menu |

## Every loop has three parts

1. **Start** — give the loop variable a first value (`count=1`).
2. **Test** — check the condition before (or after) each round.
3. **Update** — move the variable towards the exit (`count=count+1`).

Miss any one and the loop breaks.

## Sum of 1 to 5 (gauss warm-up)

```bash
#!/bin/bash
sum=0
for n in 1 2 3 4 5; do
  sum=$((sum + n))
done
echo "Sum: $sum"
```

```output
Sum: 15
```

## Trace table for the sum

| Round | n | sum after |
|---|---|---|
| 1 | 1 | 1 |
| 2 | 2 | 3 |
| 3 | 3 | 6 |
| 4 | 4 | 10 |
| 5 | 5 | 15 |

Writing a trace table like this is how you answer "find the output" without a computer.

## Print five canteen tokens

```bash
#!/bin/bash
count=1
while [ "$count" -le 5 ]; do
  echo "Token $count"
  count=$((count + 1))
done
```

```output
Token 1
Token 2
Token 3
Token 4
Token 5
```

## Entry-controlled vs exit-controlled

- **Entry-controlled** (`while`, `for`): the condition is checked first, so the body may run zero times.
- **Exit-controlled** (`do-while` in C, C++ and Java): the body runs first, then the condition is checked, so it always runs at least once. That is perfect for a menu program that must show the menu before asking for a choice.

> warn: Common mistake: forgetting to update the loop variable (`count`) causes an **infinite loop** — a favourite exam trap. Press Ctrl+C in Terminal to stop one.

> tip: Exam tip: before writing a loop, decide the first value, the last value and the step. For tokens 1 to 5 that is start 1, stop after 5, step +1, which gives `-le 5`, not `-lt 5`.

?? What does a loop save you from? | Using variables | Writing the same lines many times* | Using if | Loops automate repetition.
?? In the `for` sample, what is `sum` after the loop? | 5 | 15* | 0 | 1+2+3+4+5 = 15.
?? Which loop always runs its body at least once? | while | for | do-while* | do-while checks the condition after the body.

Q: What is the difference between entry-controlled and exit-controlled loops?
A: Entry-controlled loops (`while`, `for`) check the condition before the body runs, so the body may run zero times. Exit-controlled loops (`do-while`, found in C, C++ and Java) run the body first and check afterwards, so the body runs at least once — useful for menu-driven programs.
T: Loops
