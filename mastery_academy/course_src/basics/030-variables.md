---
id: pb-variables
title: Variables and data types
level: 1
minutes: 9
module: Part 2: Core ideas
---
A **variable** is a labelled box in memory. You put a value in, read it later and sometimes replace it. In exams you meet **integers** (whole marks), **floats** (fees with paise), **characters** and **strings** (names).

Why it matters: almost every lab bug you will meet in first year — wrong totals, garbage values, "1020 instead of 30" — comes from choosing the wrong type or using a variable before giving it a value.

## Common types (names differ by language)

| Type | School example | Stored as |
|---|---|---|
| Integer | Marks 78 | Whole number |
| Float | Fee ₹ 1250.50 | Number with fraction |
| Character | Grade 'A' | One symbol |
| String | Name "Ananya" | Text in quotes |
| Boolean | Passed? true/false | Yes or no |

## Three things you do with a variable

1. **Declare / create** it with a name.
2. **Assign** a value: `tuition=12000`.
3. **Use or update** it: read it in a sum, or give it a new value.

## Fees with variables

```bash
#!/bin/bash
student="Ravi"
tuition=12000
lab=1500
total=$((tuition + lab))
echo "$student pays ₹$total per semester"
```

```output
Ravi pays ₹13500 per semester
```

## Updating a variable

A variable can change. Here the library fine grows by ₹2 for each late day:

```bash
#!/bin/bash
fine=0
echo "Start: $fine"
fine=$((fine + 2))
fine=$((fine + 2))
fine=$((fine + 2))
echo "After 3 late days: $fine"
```

```output
Start: 0
After 3 late days: 6
```

The name stays the same; the value in the box changes. The old value is gone after each assignment.

## Naming rules (true for most languages)

- Start with a letter or underscore, not a digit (`2marks` is invalid).
- No spaces: use `lab_fee` or `labFee`.
- Do not use keywords like `if` or `for` as names.

> note: In bash, `student` holds text without needing a special "string type" keyword. In C you will declare types explicitly (`int marks;`) — the idea of a named box stays the same.

> warn: Common mistake: putting quotes around numbers when you want to add them. `"10" + "20"` in some languages becomes `"1020"` (text join), not `30`.

?? What is a variable? | A type of loop | A named place to store a value* | A syntax error | Names let you reuse and update data.
?? Which type fits a student roll number like 2026042? | String or integer, depending on rules* | Only float | Boolean | Roll numbers are often stored as text to keep leading zeros.
?? Which is a valid variable name? | 2marks | lab_fee* | lab fee | Names cannot start with a digit or contain spaces.

Q: Why use meaningful variable names like `labFee` instead of `x`?
A: Readable names document intent, reduce mistakes in exams and make debugging faster when a teacher or interviewer reads your work.
T: Variables
