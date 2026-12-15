---
id: pb-what-is-programming
title: What is a program?
level: 1
minutes: 8
module: Part 1: Start here
---
A **program** is a recipe the computer follows exactly. It has **input** (data you give), **processing** (calculations and decisions) and **output** (the result you see). If the recipe is unclear, the computer still obeys — and gives the wrong answer confidently.

Why it matters: the first question in many board and semester papers is "define a program" or "write an algorithm". Thinking in input → process → output also helps you plan any lab answer before you type a single line.

## Input → process → output

| Step | Cricket score example |
|---|---|
| Input | Runs in two innings: 45 and 52 |
| Process | Add the runs |
| Output | Total 97 |

## Algorithm first, code second

An **algorithm** is the list of steps in plain English. For the score problem:

1. Start.
2. Read runs of innings 1 and innings 2.
3. Total = innings 1 + innings 2.
4. Print total.
5. Stop.

A good algorithm is **finite** (it stops), **definite** (each step is clear) and has input and output. Only after the steps are right do you translate them into a language.

## A program that prints a total

```bash
#!/bin/bash
innings1=45
innings2=52
total=$((innings1 + innings2))
echo "Total runs: $total"
```

```output
Total runs: 97
```

The lines set **variables** (names that hold numbers), compute a sum and print text. Each line matches one step of the algorithm.

## A second example: hostel mess bill

```bash
#!/bin/bash
days=30
rate=90
bill=$((days * rate))
echo "Mess bill for $days days: Rs $bill"
```

```output
Mess bill for 30 days: Rs 2700
```

Input is days and rate, the process is a multiplication, and the output is the bill. Same shape, different problem.

## Source code vs machine code

- **Source code** — what you type, readable by humans.
- **Machine code** — 0s and 1s the CPU runs.
- A **compiler** (C) or **interpreter** (Python, bash) turns one into the other.

> warn: Computers are literal. `innings1` and `Innings1` are different names. Spelling and capital letters count.

> note: Viva tip: if asked "what is the difference between an algorithm and a program", say an algorithm is language-independent steps, and a program is those steps written in a specific language.

?? What three parts does every program have? | Keyboard, mouse, screen | Input, processing, output* | Only output | You always need data in and results out.
?? In the sample, what does `echo` do? | Adds numbers | Prints text to the screen* | Starts the program | echo shows output.
?? What is the mess bill for 30 days at Rs 90? | 120 | 2700* | 3000 | 30 × 90 = 2700.

Q: What is an algorithm in one line?
A: A finite, step-by-step procedure to solve a problem, independent of any programming language.
T: Concepts
