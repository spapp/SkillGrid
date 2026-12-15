---
id: pb-practice-problems
title: Practice problems — 10 drills
level: 2
minutes: 25
module: Part 3: Projects and practice
---
Work these without peeking at the solutions first. Each matches school or semester-exam style: small input, clear output, one main idea.

Why it matters: reading lessons feels like learning, but marks come from writing answers under time pressure. Ten short drills done honestly will tell you exactly which lesson to revise.

## How to grade yourself

| Problems | Level | Ideas used |
|---|---|---|
| 1–3 | Easy | Operators, if, for |
| 4–7 | Medium | Loops with updates, nested conditions |
| 8–10 | Exam style | Menu loop, pseudocode, dry run |

The samples use fixed values instead of keyboard input so you can compare output exactly. In a lab, replace the fixed value with `read n`.

## Problems

1. **Even or odd** — For `n=7`, print `Even` if divisible by 2, else `Odd`. *Hint: use `% 2`.*
2. **Largest of two** — For `a=48` and `b=63`, print the larger. *Hint: single `if-else`.*
3. **Table of 7** — Print `7 x i = …` for `i` from 1 to 10. *Hint: `for` loop.*
4. **Factorial** — For `n=5`, print `n!`. *Hint: multiply in a loop starting from 1.*
5. **Count digits** — For `n=50210`, print how many digits. *Hint: integer divide by 10 until zero.*
6. **Average of a list** — Given marks 72 85 64 90 78, print the sum and average. *Hint: sum then divide; note integer division.*
7. **Leap year** — For 1900, 2000 and 2024, print whether each is a leap year: divisible by 4 but not by 100, unless divisible by 400. *Hint: nested conditions on paper first.*
8. **Menu loop** — Show a menu 1=Add 2=Exit until the user picks 2. Use the choices 1, 1, 2 in order. *Hint: `while` with a flag.*
9. **Pseudocode** — Write steps only: ATM withdrawal with a balance check (no code required).
10. **Trace** — For `x=3`, what does this print? `while x>0: print x; x=x-1` (write output line by line).

> note: In a written exam, partial marks go to correct logic even when syntax slips. Always show the flowchart or trace.

> warn: Common mistake: in problem 4, starting the product at 0. Anything times 0 is 0, so the answer is always 0. Products start at 1, sums start at 0.

## Solutions

### 1. Even or odd

```bash
#!/bin/bash
n=7
if [ $((n % 2)) -eq 0 ]; then echo Even; else echo Odd; fi
```

```output
Odd
```

### 2. Largest of two

```bash
#!/bin/bash
a=48
b=63
if [ "$a" -gt "$b" ]; then echo "Larger: $a"; else echo "Larger: $b"; fi
```

```output
Larger: 63
```

### 3. Table of 7

```bash
#!/bin/bash
for ((i = 1; i <= 10; i++)); do
  echo "7 x $i = $((7 * i))"
done
```

```output
7 x 1 = 7
7 x 2 = 14
7 x 3 = 21
7 x 4 = 28
7 x 5 = 35
7 x 6 = 42
7 x 7 = 49
7 x 8 = 56
7 x 9 = 63
7 x 10 = 70
```

### 4. Factorial of 5

```bash
#!/bin/bash
n=5
f=1
for ((i = 1; i <= n; i++)); do f=$((f * i)); done
echo "$n! = $f"
```

```output
5! = 120
```

### 5. Count digits

```bash
#!/bin/bash
n=50210
count=0
while [ "$n" -gt 0 ]; do
  n=$((n / 10))
  count=$((count + 1))
done
echo "Digits: $count"
```

```output
Digits: 5
```

Each division removes the last digit: 50210 → 5021 → 502 → 50 → 5 → 0, five steps.

### 6. Average of a list

```bash
#!/bin/bash
marks=(72 85 64 90 78)
sum=0
for m in "${marks[@]}"; do sum=$((sum + m)); done
echo "Sum: $sum"
echo "Average: $((sum / ${#marks[@]}))"
```

```output
Sum: 389
Average: 77
```

389 / 5 is really 77.8; bash integer division prints 77. In C or Python use a float to get 77.8.

### 7. Leap year

```bash
#!/bin/bash
for y in 1900 2000 2024; do
  if [ $((y % 400)) -eq 0 ]; then
    echo "$y: Yes"
  elif [ $((y % 100)) -eq 0 ]; then
    echo "$y: No"
  elif [ $((y % 4)) -eq 0 ]; then
    echo "$y: Yes"
  else
    echo "$y: No"
  fi
done
```

```output
1900: No
2000: Yes
2024: Yes
```

Check 400 first, then 100, then 4. In the other order, 1900 would wrongly pass the "divisible by 4" test.

### 8. Menu loop

```bash
#!/bin/bash
choices=(1 1 2)
total=0
i=0
running=1
while [ "$running" -eq 1 ]; do
  echo "Menu: 1=Add 2=Exit"
  c=${choices[$i]}
  i=$((i + 1))
  if [ "$c" -eq 1 ]; then
    total=$((total + 10))
    echo "Added 10, total $total"
  else
    running=0
    echo "Bye"
  fi
done
```

```output
Menu: 1=Add 2=Exit
Added 10, total 10
Menu: 1=Add 2=Exit
Added 10, total 20
Menu: 1=Add 2=Exit
Bye
```

In a lab, replace `c=${choices[$i]}` with `read c`. In C this is the classic place for a `do-while`.

### 9. ATM pseudocode

1. Start.
2. Read balance and amount.
3. If amount ≤ 0, print "Invalid amount" and stop.
4. If amount > balance, print "Insufficient balance" and stop.
5. Balance = balance − amount.
6. Print "Collect cash" and the new balance.
7. Stop.

### 10. Trace `x=3` while loop

| Step | x before | prints | x after |
|---|---|---|---|
| 1 | 3 | 3 | 2 |
| 2 | 2 | 2 | 1 |
| 3 | 1 | 1 | 0 |

Output lines: `3`, `2`, `1`, then `x>0` is false and the loop stops.

?? What is the output of problem 1 when `n=12`? | Odd | Even* | 12 | 12 % 2 == 0.
?? What is 5! in problem 4? | 25 | 120* | 15 | 5×4×3×2×1 = 120.
?? Is 1900 a leap year? | Yes | No* | Only in India | Divisible by 100 but not by 400.

Q: In viva, how do you explain a `while` loop without code?
A: Say: "Test the condition before each repetition; if true, run the body and update any values that move toward making the condition false, otherwise skip the body entirely."
T: Practice
