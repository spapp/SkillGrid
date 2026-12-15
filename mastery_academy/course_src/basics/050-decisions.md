---
id: pb-decisions
title: Decisions — if and else
level: 1
minutes: 9
module: Part 2: Core ideas
---
**Selection** means the program chooses a path. "If marks are at least 35, result is Pass; else Fail." Every language has `if`, `else` and usually `else if` for multiple bands (grades A/B/C).

Why it matters: grade calculators, fee concessions and "largest of three numbers" are the most common first-year lab questions. All of them are decisions.

## Flowchart in words

1. Read `marks`
2. If `marks >= 35` → print Pass
3. Else → print Fail

In a flowchart the decision is a **diamond** with two arrows leaving it: Yes and No.

## Pass or fail

```bash
#!/bin/bash
marks=42
if [ "$marks" -ge 35 ]; then
  echo "Result: Pass"
else
  echo "Result: Fail"
fi
```

```output
Result: Pass
```

## Grade bands (else if)

| Marks | Grade |
|---|---|
| 90–100 | A |
| 75–89 | B |
| 35–74 | C |
| Below 35 | F |

The order of checks matters. Test the highest band first; the first condition that is true wins and the rest are skipped.

```bash
#!/bin/bash
for marks in 92 80 50 20; do
  if [ "$marks" -ge 90 ]; then
    grade="A"
  elif [ "$marks" -ge 75 ]; then
    grade="B"
  elif [ "$marks" -ge 35 ]; then
    grade="C"
  else
    grade="F"
  fi
  echo "$marks -> $grade"
done
```

```output
92 -> A
80 -> B
50 -> C
20 -> F
```

## Comparison words in bash

| Bash | Meaning | C / Python |
|---|---|---|
| `-ge` | greater or equal | `>=` |
| `-lt` | less than | `<` |
| `-eq` | equal | `==` |
| `-ne` | not equal | `!=` |

## Combining conditions

A hostel fee waiver might need **both** low income **and** 75% attendance. That is a logical AND. If either one is enough, use OR. When one decision sits inside another, it is a **nested if**.

> tip: Draw the flowchart on paper first. In viva, teachers often ask you to trace the path for a given input, such as marks = 75 (it is B, not C).

> warn: Common mistake: in bash, `[` is a command, so spaces around the brackets matter — `[$marks -ge 35]` fails. In C you will write `if (marks >= 35)` — same logic, different punctuation.

?? What problem does `if` solve? | Repeating work | Choosing between paths* | Storing lists | Selection handles "only when".
?? If `marks` is 34, what prints in the pass/fail sample? | Pass | Fail* | Nothing | 34 is below 35.
?? In the grade ladder, what grade does 75 get? | A | B* | C | 75 is the first value in the B band.

Q: What is a nested if?
A: An if statement inside another if, used when a decision depends on an earlier condition, for example fee waiver only if income is low AND attendance is high.
T: Decisions
