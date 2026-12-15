---
id: pb-start-here
title: Start here — what you will learn
level: 1
minutes: 7
module: Part 1: Start here
---
Whether you are in class 11 or first-year engineering, every programming language shares the same ideas: **store data**, **decide**, **repeat**, and **break work into steps**. This course builds those habits before you open C, Python or Java in college.

Why it matters: in your first lab exam you get a question like "print the grade for given marks" and 30 minutes. Students who freeze are usually not weak in syntax. They never learnt to break the problem into steps.

## What you will be able to do

| By the end | Example |
|---|---|
| Read a simple flowchart | Canteen bill with GST |
| Write clear pseudocode | If marks ≥ 35, print Pass |
| Run tiny programs on your Mac | Bash in Terminal (free, already installed) |
| Avoid silly exam mistakes | Using `=` instead of `==` in conditions |

## The four building blocks

- **Sequence** — steps run one after another, top to bottom.
- **Selection** — choose a path with `if` and `else`.
- **Iteration** — repeat steps with a loop.
- **Functions** — give a group of steps a name and reuse it.

Every program you write in school or college is a mix of these four. C, Python and Java only change the punctuation.

## How to run the samples (free)

1. Open **Terminal** on your Mac (Spotlight → type Terminal).
2. Copy a `bash` sample from a lesson into a file, for example `demo.sh`.
3. Run: `chmod +x demo.sh` then `./demo.sh`.
4. Compare what you see with the **output** block under the sample.

You can also use any online "Bash runner" in a browser for practice. No paid software is required.

## Your first sample

```bash
#!/bin/bash
echo "Welcome to Programming Basics"
echo "Lesson 1 of 10"
```

```output
Welcome to Programming Basics
Lesson 1 of 10
```

Two lines of code, two lines of output: the computer followed the steps in **sequence**.

> warn: Common mistake: copying a sample with extra spaces or curly quotes from a PDF. Bash needs plain straight quotes (`"`), so type or paste into a plain text editor first.

> tip: Read one lesson, run its sample, then answer the quiz questions before moving on. Ten short lessons beat one long night before the exam.

?? What is the main goal of this course? | Memorise syntax of every language | Build thinking skills that work in any language* | Only learn flowcharts | Logic transfers; syntax comes later.
?? Where can you run the bash samples on a Mac? | Only in a paid IDE | Terminal, which is free* | You cannot run them | Bash is built into macOS.
?? Which building block chooses between two paths? | Sequence | Selection* | Iteration | Selection is if and else.

Q: Why learn programming basics before C or Python?
A: Languages change, but sequence, selection and iteration appear in every syllabus and interview. Strong basics mean you debug faster instead of guessing.
T: Start here
