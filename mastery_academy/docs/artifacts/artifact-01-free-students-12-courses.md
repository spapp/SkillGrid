# SkillGrid — Free for students (12 courses)

> **Artifact source** — paste/upload **this whole file** to Claude; do **not** regenerate lesson text.  
> **Built:** 2026-12-11 from `course_src/` via `tool/build_artifact_md.py`  
> **Path:** `docs/artifacts/artifact-01-free-students-12-courses.md`

## Publish steps

1. Attach or paste this file into a Claude **Artifact** request.
2. Ask for **tabs/navigation only** (same structure as module map below).
3. Keep all lesson prose, tables, quiz lines, and Q&A verbatim.

**Artifact 1 of 3** — full publish prompts: `docs/artifacts/publish-guide.md`

| Rule | Detail |
|---|---|
| Tabs | **12** — `TAB 1` … `TAB 12` (one per free school course) |
| Lessons | Verbatim from this file; no AI rewrite |
| Diagrams | Only what already exists in lesson tables/code; do not invent lesson prose |

---

## Track: Free for students (12 courses)

| # | id | Title | Lessons |
|---:|---|---|---:|
| 1 | `basics` | Programming Basics | 10 |
| 2 | `c` | C Programming | 24 |
| 3 | `html` | HTML | 14 |
| 4 | `css` | CSS | 18 |
| 5 | `cpp` | C++ with STL | 26 |
| 6 | `bootstrap` | Bootstrap | 10 |
| 7 | `php` | PHP with MySQL | 18 |
| 8 | `dotnet` | C# and .NET | 24 |
| 9 | `cs-dbms` | DBMS | 12 |
| 10 | `cs-os` | Operating Systems | 12 |
| 11 | `cs-networks` | Computer Networks | 12 |
| 12 | `cs-oop` | OOP Concepts | 10 |

**Total lessons:** 190

**Artifact UI:** 12 tabs — TAB 1…12 below.

---

# TAB 1 — Programming Basics (`basics`)

**Logic, flowcharts, pseudocode and small programs — for school and first-year college**

## Module map

### Part 1: Start here

- Start here — what you will learn — `pb-start-here` (`010-start-here.md`)
- What is a program? — `pb-what-is-programming` (`020-what-is-programming.md`)

### Part 2: Core ideas

- Variables and data types — `pb-variables` (`030-variables.md`)
- Operators and expressions — `pb-operators` (`040-operators.md`)
- Decisions — if and else — `pb-decisions` (`050-decisions.md`)
- Loops — repeat until done — `pb-loops` (`060-loops.md`)
- Functions — name a block of work — `pb-functions` (`070-functions.md`)
- Lists and indexing — `pb-lists` (`080-lists.md`)

### Part 3: Projects and practice

- Mini project — semester fee receipt — `pb-mini-project-fees` (`090-mini-project.md`)
- Practice problems — 10 drills — `pb-practice-problems` (`100-practice.md`)

## Lessons


---

## Start here — what you will learn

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


---

## What is a program?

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


---

## Variables and data types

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


---

## Operators and expressions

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


---

## Decisions — if and else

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


---

## Loops — repeat until done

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


---

## Functions — name a block of work

A **function** (or **method**) is a named group of steps you can call whenever you need. You pass **arguments** (inputs) and may get a **return value** (output). This keeps programs short and exams readable.

Why it matters: lab questions often say "write a function to compute GST" or "use a function for factorial". Examiners give separate marks for splitting work into functions, even when the full program is short.

## Parts of a function

| Part | Example |
|---|---|
| Name | `gst_amount` |
| Parameters | `price`, `rate` |
| Return value | Tax in rupees |
| Call | `gst_amount 850 5` |

## How a call works, step by step

1. The caller passes values (arguments), here 850 and 5.
2. Inside the function they arrive as parameters (`$1`, `$2` in bash).
3. The function does its work.
4. It hands a result back to the caller, and the caller continues from where it stopped.

## GST on a train ticket

```bash
#!/bin/bash
gst_amount() {
  price=$1
  rate=$2
  echo $((price * rate / 100))
}

ticket=850
tax=$(gst_amount "$ticket" 5)
echo "Ticket ₹$ticket, GST ₹$tax, Total ₹$((ticket + tax))"
```

```output
Ticket ₹850, GST ₹42, Total ₹892
```

850 × 5 / 100 is 42.5, and integer maths gives 42.

## How bash "returns" a value

Bash functions have no `return value` like C or Python. Instead the function **echoes** the value and the caller **captures** it with `$( )`, as in `tax=$(gst_amount ...)`. In C or Python you would write `return tax;` and the caller would store it.

## Reuse: one function, many calls

```bash
#!/bin/bash
square() {
  echo $(($1 * $1))
}

for n in 3 4 5; do
  echo "$n squared is $(square "$n")"
done
```

```output
3 squared is 9
4 squared is 16
5 squared is 25
```

The formula is written once and used three times. If it were wrong, you would fix it in one place.

> note: Functions mirror how you split maths problems: one formula for GST, another for discount — then the main program composes them.

> warn: Common mistake: a function that should hand back a value but only displays a message. In C or Python, use `return` so the caller can reuse the value. In bash the function echoes the value and the caller captures it with `$( )`, as above. Read the question: does it ask for **display** or a **value to use later**?

?? Why use functions? | To slow the program | To reuse logic and reduce duplication* | To avoid variables | Named blocks improve clarity.
?? In the sample, what does $1 mean inside gst_amount? | First argument passed to the function* | First line of file | Error | Inside a function, $1, $2 are the function's own arguments.
?? How does the caller get the tax value from gst_amount? | It reads a file | It captures the echoed value with $( )* | Bash cannot return anything | The function echoes and the caller captures.

Q: What is the difference between parameters and arguments?
A: Parameters are names in the function definition; arguments are the actual values you pass when you call it.
T: Functions


---

## Lists and indexing

Many values belong together: five cricket scores, seven days, twelve monthly fees. A **list** (array in C/Java) stores them in order under one name. Each item has an **index** — in most languages the first item is index `0`, not `1`.

Why it matters: "find the highest marks", "average of N numbers" and "search for a roll number" are list questions, and they appear in every lab manual. Without a list you would need sixty variables for sixty students.

## Index trap (exam favourite)

| Index | Item in `scores=(41 38 45)` |
|---|---|
| 0 | 41 |
| 1 | 38 |
| 2 | 45 |

Three items, so the indices are 0, 1 and 2. There is no index 3.

## Everyday list operations

- **Read one item**: `${scores[1]}` gives 38.
- **Change one item**: `scores[1]=40`.
- **Count items**: `${#scores[@]}` gives 3.
- **Visit every item**: loop over `"${scores[@]}"`.

## Highest of three unit-test marks

```bash
#!/bin/bash
scores=(16 19 14)
best=${scores[0]}
for m in "${scores[@]}"; do
  if [ "$m" -gt "$best" ]; then
    best=$m
  fi
done
echo "Highest unit test: $best"
```

```output
Highest unit test: 19
```

The trick: assume the first item is the best, then replace it whenever you see something bigger.

## Walk by index: monthly mess fees

```bash
#!/bin/bash
fees=(2700 2610 2790)
months=(Jan Feb Mar)
total=0
count=${#fees[@]}
for ((i = 0; i < count; i++)); do
  echo "${months[$i]}: ${fees[$i]}"
  total=$((total + fees[i]))
done
echo "Items: $count, Total: $total"
```

```output
Jan: 2700
Feb: 2610
Mar: 2790
Items: 3, Total: 8100
```

Here the loop variable `i` runs 0, 1, 2, and the same index picks matching items from two lists. Notice the test is `i < count`, not `i <= count`.

## Lists across languages

| Language | Write | First item |
|---|---|---|
| Bash | `scores=(41 38 45)` | `${scores[0]}` |
| C | `int scores[3] = {41, 38, 45};` | `scores[0]` |
| Python | `scores = [41, 38, 45]` | `scores[0]` |

> warn: Common mistake: looping with `i <= count`. For 3 items that tries index 3, which does not exist. In C this reads garbage memory; in Python it is an IndexError.

> tip: On paper, write the index row under the values when tracing loops — it prevents off-by-one errors.

?? If an array has 10 elements, what is the last index in zero-based counting? | 10 | 9* | 1 | Indices run 0..9 for length 10.
?? What does the highest-marks sample print? | 16 | 19* | 49 | The loop keeps the maximum seen.
?? What is the total of the three mess fees? | 8000 | 8100* | 2790 | 2700 + 2610 + 2790 = 8100.

Q: What is an off-by-one error?
A: Using index `n` when valid indices are `0..n-1`, or looping one time too many, often when students count from 1 on paper but the language counts from 0.
T: Arrays


---

## Mini project — semester fee receipt

You will combine variables, `if`, a loop and a small function to print a receipt for three students. This is the level of a short college lab or a school practical file.

Why it matters: practical exams rarely test one idea at a time. They ask for a small program that mixes everything, and marks go to clear structure as much as to the final output.

## Requirements

| Rule | Detail |
|---|---|
| Each student has tuition and lab fee | Add for subtotal |
| Scholarship | If tuition > ₹10000, subtract flat ₹500 |
| Print one line per student | Name and total |
| At the end | Print the grand total for all students |

## Plan before code

1. Store each student as one row: `name:tuition:lab`.
2. Write a function that takes one student and prints the line.
3. Loop over the rows, split each one, and call the function.
4. Keep a running grand total.

## Work it out by hand first

| Student | Tuition | Lab | Subtotal | Scholarship? | Total |
|---|---|---|---|---|---|
| Anita | 11000 | 1500 | 12500 | Yes | 12000 |
| Rahul | 9000 | 1500 | 10500 | No | 10500 |
| Meera | 12000 | 2000 | 14000 | Yes | 13500 |

Grand total: 12000 + 10500 + 13500 = 36000. Now the program only has to match your table.

## Solution

```bash
#!/bin/bash
line_total() {
  tuition=$1
  lab=$2
  sub=$((tuition + lab))
  if [ "$tuition" -gt 10000 ]; then
    sub=$((sub - 500))
  fi
  echo "$sub"
}

students=("Anita:11000:1500" "Rahul:9000:1500" "Meera:12000:2000")
grand=0
for row in "${students[@]}"; do
  IFS=':' read -r nm t l <<< "$row"
  amount=$(line_total "$t" "$l")
  echo "$nm: ₹$amount"
  grand=$((grand + amount))
done
echo "Grand total: ₹$grand"
```

```output
Anita: ₹12000
Rahul: ₹10500
Meera: ₹13500
Grand total: ₹36000
```

## How the pieces map to earlier lessons

- **Variables**: `tuition`, `lab`, `sub`, `grand`.
- **Decision**: the scholarship `if`.
- **Loop**: one pass per student.
- **Function**: `line_total` returns the amount by echoing it; the loop captures it with `$( )`, prints it and adds it to the grand total.
- **List**: the `students` array.

`IFS=':' read -r nm t l` splits a row like `Anita:11000:1500` at each colon into three variables.

## Try these changes

- Give a ₹1000 scholarship when tuition is above ₹11000 (Meera only).
- Add a fourth student and confirm the grand total updates.
- Print `(scholarship)` after names that received it.

> warn: Common mistake: using `-ge` instead of `-gt` for "tuition > ₹10000". A student with exactly ₹10000 would wrongly get the scholarship. Copy the exact comparison from the question.

> tip: Breaking a problem into "split the row" and "compute the total" is worth marks even if syntax is imperfect. Write the plan as comments first in the exam.

?? Who gets the ₹500 scholarship in the sample? | Rahul | Anita and Meera only* | Everyone | Tuition must be greater than 10000, not equal to it.
?? What pattern stores multiple students? | One variable per name | A list processed in a loop* | Only if | Arrays and loops scale.
?? What is the grand total printed? | 36000* | 37500 | 34500 | 12000 + 10500 + 13500 = 36000.

Q: How would you extend this project for a real app?
A: Read students from a file or form, validate input (no negative fees), log totals and separate calculation from printing so a GUI or web page can reuse the same functions.
T: Projects


---

## Practice problems — 10 drills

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


# TAB 2 — C Programming (`c`)

**From first printf to pointers, structs and files — school and engineering syllabus style**

## Module map

### Part 1: Start here

- Start here — C, your lab language — `c-start-here` (`010-start-here.md`)
- Hello World and how a C program runs — `c-hello-world` (`020-hello-world.md`)

### Part 2: Language basics

- Variables and data types — `c-variables-types` (`030-variables-types.md`)
- printf and scanf — `c-printf-scanf` (`040-printf-scanf.md`)
- Operators and expressions — `c-operators` (`050-operators.md`)
- if, else and else-if — `c-if-else` (`060-if-else.md`)
- switch and break — `c-switch` (`070-switch.md`)
- while and do-while loops — `c-while-loops` (`080-while-loops.md`)
- for loops and nested loops — `c-for-loops` (`090-for-loops.md`)

### Part 3: Functions and arrays

- Functions and parameters — `c-functions` (`100-functions.md`)
- One-dimensional arrays — `c-arrays` (`110-arrays.md`)
- Strings as char arrays — `c-strings` (`120-strings.md`)
- Mini project — class marks report — `c-mini-marks` (`130-mini-marks.md`)

### Part 4: Pointers

- Pointers — addresses and * — `c-pointers-intro` (`140-pointers-intro.md`)
- Pointers and arrays — `c-pointers-arrays` (`150-pointers-arrays.md`)
- Pointer arithmetic — `c-pointer-arithmetic` (`160-pointer-arithmetic.md`)
- Pointers as function parameters — `c-pointers-functions` (`170-pointers-functions.md`)
- Mini project — sort three numbers — `c-mini-sort-three` (`180-mini-sort.md`)

### Part 5: Advanced topics

- struct — group related fields — `c-structures` (`190-structures.md`)
- File I/O with fprintf and fscanf — `c-file-io` (`200-file-io.md`)
- Dynamic memory — malloc and free — `c-malloc-free` (`210-malloc.md`)
- #define, macros and headers — `c-preprocessor` (`220-preprocessor.md`)
- Mini project — save a student record — `c-mini-student-file` (`230-mini-student-file.md`)
- Practice problems — 10 drills — `c-practice-problems` (`240-practice.md`)

## Lessons


---

## Start here — C, your lab language

**C** is still the first serious language in most Indian boards and B.Tech programs. Operating systems, embedded chips, and placement tests all assume you can read C: variables, loops, pointers and simple `struct`s.

Why it matters: your first-semester "Programming for Problem Solving" lab, most aptitude-round coding questions and every embedded systems course use C. Learning it well once makes C++, Java and Python feel easy later.

## What you will build in this course

| Part | Topics | Mini project |
|---|---|---|
| 1–2 | Syntax, types, printf, decisions, loops | — |
| 3 | Functions, arrays, strings | Marks report |
| 4 | Pointers | Sort three numbers |
| 5 | Structs, files, `malloc`, preprocessor | Student record file |

## Install and run for free

| Option | How |
|---|---|
| Mac (Terminal) | `clang --version` — comes with Xcode Command Line Tools |
| VS Code | C/C++ extension + run from the built-in Terminal |
| Online | Any "C online compiler" in the browser |

Compile and run:

```text
clang -std=c17 -Wall -Wextra -Werror -o prog main.c
./prog
```

## What each flag does

- `-std=c17` — use the C17 standard, a bug-fix revision of C11. It includes everything from C99 that your syllabus uses.
- `-Wall -Wextra` — turn on most useful warnings.
- `-Werror` — treat every warning as an error, so you cannot ignore it.
- `-o prog` — name the output program `prog`.

## Your first check

```c
#include <stdio.h>

int main(void) {
  printf("C course, lesson 1 of 24\n");
  printf("Compiler is working\n");
  return 0;
}
```

```output
C course, lesson 1 of 24
Compiler is working
```

If you see these two lines, your setup is ready for every lesson that follows.

> warn: Common mistake: saving the file as `main.c.txt` from a text editor, or running `./prog` before compiling again after an edit. Always recompile after every change.

> tip: Every lesson sample in this course is a full file you can copy. Samples are checked automatically; they must print exactly what the **output** block shows.

?? Why do colleges still teach C first? | It is only for web apps | It is close to the machine and used in OS and embedded* | Python replaced it everywhere | Syllabus and interviews still use C.
?? On a Mac, which command compiles `main.c`? | python main.c | clang -o prog main.c* | java main.c | clang is the default C compiler on macOS.
?? What does `-Werror` do? | Hides warnings | Treats every warning as an error* | Makes code faster | You must fix warnings before you get a program.

Q: What is the difference between C and C++ in one sentence?
A: C is a small procedural language; C++ adds classes, references and the STL on top of C — you learn C first to understand memory and pointers.
T: Start here


---

## Hello World and how a C program runs

A C program is text saved as `something.c`. A **compiler** turns it into machine instructions. The **linker** bundles your code with the C library so `printf` works. You run the result.

Why it matters: "explain the steps from source code to executable" is a standard 5-mark question, and knowing which step failed (compile or link or run) tells you where to look when your lab program will not work.

## Four steps you will repeat in lab

1. **Preprocess** — `#include` lines are replaced by header text.
2. **Compile** — your `.c` file becomes an object file (`.o`).
3. **Link** — object code is joined with the C library into an executable.
4. **Run** — `./prog`, then check the output.

`clang -o prog main.c` does steps 1–3 in one command.

## Hello, World

```c
#include <stdio.h>

int main(void) {
  printf("Hello from C\n");
  return 0;
}
```

```output
Hello from C
```

## Line by line

| Line | Meaning |
|---|---|
| `#include <stdio.h>` | Brings in the declaration of `printf` |
| `int main(void)` | Execution starts here; `main` returns an `int` |
| `printf("...\n");` | Prints text; `\n` moves to a new line |
| `return 0;` | Tells the operating system the program finished OK |

Since C99, if `main` reaches its closing brace without a `return`, it behaves as if it returned 0. Write `return 0;` anyway: it shows your intent clearly and many teachers expect it.

## More than one printf

```c
#include <stdio.h>

int main(void) {
  printf("Name: Kavya\n");
  printf("College: Sunrise Institute of Technology\n");
  printf("Lab: PPS, Batch B2\n");
  return 0;
}
```

```output
Name: Kavya
College: Sunrise Institute of Technology
Lab: PPS, Batch B2
```

Statements run in order, top to bottom, and each ends with a semicolon.

## Errors at each stage

- **Compile-time error**: missing semicolon or misspelt `prinft` — no program is produced.
- **Link error**: you call a function that is declared but never defined.
- **Runtime error**: the program builds but crashes or prints wrong output.

> warn: Common mistake: forgetting `\n` at the end of `printf`. The next output (or your shell prompt) then appears on the same line, and an auto-checker marks it wrong.

> note: Viva note: `main` returning non-zero (for example `return 1;`) signals failure to the operating system. Scripts and build tools use this exit code.

?? Where does a C program start executing? | printf | main* | #include | The runtime calls main.
?? What does `return 0` usually mean? | Print zero | Success to the operating system* | Infinite loop | Non-zero often signals an error.
?? Which step joins your code with the C library? | Preprocessor | Linker* | Editor | The linker produces the final executable.

Q: What is a compile-time error vs a runtime error?
A: Compile-time: the code breaks grammar or types and never becomes an executable. Runtime: the executable runs but crashes or prints wrong output because of logic or bad data.
T: Basics


---

## Variables and data types

C requires a **type** for every variable: how much memory it uses and what operations are legal. `int` for whole marks, `double` for fees with paise, `char` for one character.

Why it matters: questions like "what is the output of `int x = 7 / 2;`" and "what is the size of `char`" appear in almost every placement aptitude test. The type decides the answer.

## Common types in exams

| Type | Size (typical) | Example | printf |
|---|---|---|---|
| `int` | 4 bytes | `marks = 78` | `%d` |
| `float` | 4 bytes | `cgpa = 8.4f` | `%f` |
| `double` | 8 bytes | `fee = 1250.50` | `%f` or `%lf` |
| `char` | 1 byte (always) | `grade = 'A'` | `%c` |

`sizeof(char)` is 1 by definition. The other sizes depend on the machine; 4 and 8 are what you will see on a laptop.

## Declare and print

```c
#include <stdio.h>

int main(void) {
  int maths = 42;
  int physics = 38;
  int total = maths + physics;
  printf("Total marks: %d\n", total);
  return 0;
}
```

```output
Total marks: 80
```

`%d` in `printf` is the format for `int`.

## Three types in one program

```c
#include <stdio.h>

int main(void) {
  int roll = 17;
  double fee = 1250.50;
  char grade = 'B';
  int x = (int)3.9;
  printf("Roll %d, fee %.2f, grade %c\n", roll, fee, grade);
  printf("(int)3.9 stores %d\n", x);
  printf("sizeof(char) = %zu\n", sizeof(char));
  return 0;
}
```

```output
Roll 17, fee 1250.50, grade B
(int)3.9 stores 3
sizeof(char) = 1
```

Converting 3.9 to `int` keeps only 3: the fraction is dropped, not rounded. The `(int)` cast says the loss is intended; without it, clang warns that the value changes, and `-Werror` stops the build. `sizeof` gives a `size_t`, printed with `%zu`.

## Declaration vs initialisation

- `int marks;` — **declaration**: a box is made, but its value is unknown.
- `int marks = 78;` — **initialisation**: box made and filled in one step.
- `marks = 80;` — **assignment**: a new value replaces the old one.

> note: C does **not** round when converting a decimal to `int`. `int x = 3.9` gives 3, and `int y = -3.9` gives -3 (the fraction is removed towards zero).

> warn: Common mistake: reading an uninitialised local variable. `int sum; sum = sum + 5;` uses garbage, so the answer changes from run to run. Always start counters at 0.

?? What type fits whole marks 0–100? | char | int* | double only | int is the usual exam choice.
?? In the first sample, what is `total`? | 42 | 80* | 38 | Sum of maths and physics.
?? What does `int x = 3.9;` store? | 4 | 3* | 3.9 | Conversion to int drops the fraction.

Q: What is a literal in C?
A: A value written directly in source code, such as `42`, `3.14` or `'A'`, as opposed to a value stored in a variable.
T: Types


---

## printf and scanf

**printf** prints formatted output. **scanf** reads formatted input. Placement papers and lab exams use both constantly.

Why it matters: a wrong format specifier is the most common reason a correct-looking lab program prints garbage. Matching `%` codes to types is a small rule that saves a lot of marks.

## Common format specifiers

| Specifier | In printf | In scanf |
|---|---|---|
| `%d` | int | int (pass `&n`) |
| `%f` | float or double | float only |
| `%lf` | double (same as `%f`) | double |
| `%c` | char | char |
| `%s` | string (char array) | word into a char array |
| `%zu` | size_t (from `sizeof`) | — |

Why the difference for `%f`? When you pass a `float` to `printf`, C automatically promotes it to `double`, so `%f` works for both. `scanf` receives an address and must know the exact size to store, so it needs `%f` for `float` and `%lf` for `double`.

## Print a fee receipt (no keyboard needed)

```c
#include <stdio.h>

int main(void) {
  int roll = 2026042;
  double fee = 1250.50;
  printf("Roll %d fee Rs %.2f\n", roll, fee);
  return 0;
}
```

```output
Roll 2026042 fee Rs 1250.50
```

## Width and precision

```c
#include <stdio.h>

int main(void) {
  double cgpa = 8.456;
  printf("[%.1f]\n", cgpa);
  printf("[%6.2f]\n", cgpa);
  printf("[%5d]\n", 42);
  printf("[%-5d]\n", 42);
  printf("Grade %c, %d%% attendance\n", 'A', 82);
  return 0;
}
```

```output
[8.5]
[  8.46]
[   42]
[42   ]
Grade A, 82% attendance
```

- `.1` and `.2` set digits after the point, with rounding.
- `6` and `5` set a minimum width, padded with spaces on the left.
- `-` pads on the right instead, useful for tables.
- `%%` prints a single `%` sign.

## scanf shape (for your notebook)

This sample needs keyboard input, so it is not run by the checker.

```c
// nocheck
int n;
double fee;
scanf("%d", &n);      /* & is required: scanf needs the address */
scanf("%lf", &fee);   /* %lf for double in scanf */
```

In real labs you type a number and press Enter. `scanf` returns how many values it read; checking that `scanf(...) == 1` catches bad input such as letters. Lesson samples use fixed values so they can be checked automatically.

> warn: Common mistake: forgetting `&` in `scanf("%d", &n)` is the #1 C lab bug. `printf` never needs `&` for simple values.

> tip: Exam tip: with `-Wall`, the compiler checks every specifier against its argument and warns on a mismatch. Never ignore those warnings.

?? What does `%d` match in printf? | double | int* | char | d = decimal integer.
?? Why does scanf need `&variable`? | Style | So scanf knows where to store the value* | To make it faster | Addresses tie into pointers later.
?? Which specifier reads a double with scanf? | %d | %f | %lf* | scanf needs %lf to store 8 bytes into a double.

Q: What happens if you pass `printf("%d", 3.14)`?
A: Undefined behaviour. 3.14 is passed as a double, but `%d` makes printf fetch an int, so it prints garbage. Always match the specifier to the type; `-Wall` warns about this mismatch.
T: IO


---

## Operators and expressions

Arithmetic `+ - * / %`, comparisons `== != < >`, and logic `&& || !` build expressions. **Precedence** matches maths: `*` before `+`.

Why it matters: "predict the output" questions in campus tests are full of integer division, `%` and `++`. Each one is a single rule, and knowing the rule is the whole answer.

## Operator groups

| Group | Operators | Result |
|---|---|---|
| Arithmetic | `+ - * / %` | A number |
| Relational | `== != < > <= >=` | 1 (true) or 0 (false) |
| Logical | `&&` (AND), two bars (OR), `!` (NOT) | 1 or 0 |
| Assignment | `= += -= *=` | Stores a value |
| Increment | `++ --` | Adds or subtracts 1 |

In C, a true comparison gives the `int` value 1 and a false one gives 0.

## Modulo for even roll numbers

| `n % 2` | Meaning |
|---|---|
| 0 | Even |
| 1 | Odd (for positive n) |

## Average of three unit tests

```c
#include <stdio.h>

int main(void) {
  int t1 = 16, t2 = 18, t3 = 15;
  int sum = t1 + t2 + t3;
  int avg = sum / 3;
  double exact = sum / 3.0;
  printf("Sum: %d\n", sum);
  printf("Integer average: %d\n", avg);
  printf("Exact average: %.2f\n", exact);
  return 0;
}
```

```output
Sum: 49
Integer average: 16
Exact average: 16.33
```

The sum is 49. With both operands `int`, `49 / 3` gives 16, not 16.33: integer division throws away the fraction. Writing `3.0` makes one operand a `double`, so the division keeps decimals. Use `double` whenever the question asks for decimals.

## Precedence, comparisons and logic

```c
#include <stdio.h>

int main(void) {
  int marks = 72, attendance = 80;
  printf("%d\n", 2 + 3 * 4);
  printf("%d\n", 17 % 5);
  printf("%d\n", marks >= 35);
  printf("%d\n", marks >= 35 && attendance >= 75);
  printf("%d\n", !(marks > 90));
  return 0;
}
```

```output
14
2
1
1
1
```

`3 * 4` runs before the addition. Each comparison prints 1 because it is true.

## Short-circuit, step by step

1. In `a && b`, C evaluates `a` first.
2. If `a` is false, the answer must be false, so `b` is skipped.
3. In `a || b`, if `a` is true, `b` is skipped.

That is why `if (n != 0 && total / n > 40)` is safe: the division never runs when `n` is 0.

> warn: Common mistake: `=` assigns, `==` compares. Writing `if (x = 5)` instead of `if (x == 5)` stores 5 and is always true — a classic viva trap. `-Wall` warns about it.

> tip: Exam tip: in "find the output" questions, first circle every division and check whether both sides are `int`. That single check catches most trick questions.

?? What is `17 % 5`? | 2* | 3 | 5 | Remainder after division is 2.
?? Which operator tests equality? | = | ==* | := | Single equals assigns.
?? With `int sum = 49`, what is `sum / 3`? | 16.33 | 16* | 17 | Integer division drops the fraction.

Q: What is short-circuit evaluation for `&&` and `||`?
A: If the left operand of `&&` is false, the right is not evaluated; if the left of `||` is true, the right is skipped. This matters when the right side could crash, such as dividing by a value that might be zero.
T: Operators


---

## if, else and else-if

**Selection** chooses a path. Syllabus favourite: pass if marks ≥ 35, grade bands for scholarships, "largest of three numbers".

Why it matters: nearly every first-semester lab sheet has at least one if-else program, and viva examiners love to change the input and ask "now which branch runs?".

## How if works

1. C evaluates the condition in brackets.
2. Any non-zero value counts as **true**; 0 counts as **false**.
3. If true, the `if` block runs; otherwise the `else` block (if any) runs.
4. Execution continues after the whole statement.

## Pass or fail

```c
#include <stdio.h>

int main(void) {
  int marks = 42;
  if (marks >= 35) {
    printf("Pass\n");
  } else {
    printf("Fail\n");
  }
  return 0;
}
```

```output
Pass
```

## Else-if ladder

| Marks | Grade |
|---|---|
| ≥ 90 | A |
| ≥ 75 | B |
| ≥ 35 | C |
| else | F |

Checks run top to bottom and stop at the first true one, so put the highest band first.

```c
#include <stdio.h>

char grade_for(int marks) {
  if (marks >= 90) {
    return 'A';
  } else if (marks >= 75) {
    return 'B';
  } else if (marks >= 35) {
    return 'C';
  } else {
    return 'F';
  }
}

int main(void) {
  int list[4] = {95, 75, 60, 20};
  for (int i = 0; i < 4; i++) {
    printf("%d -> %c\n", list[i], grade_for(list[i]));
  }
  return 0;
}
```

```output
95 -> A
75 -> B
60 -> C
20 -> F
```

## Largest of three (nested logic)

```c
#include <stdio.h>

int main(void) {
  int a = 48, b = 91, c = 67;
  int big;
  if (a >= b && a >= c) {
    big = a;
  } else if (b >= c) {
    big = b;
  } else {
    big = c;
  }
  printf("Largest = %d\n", big);
  return 0;
}
```

```output
Largest = 91
```

If `a` is not the largest, only `b` and `c` remain, so one more comparison is enough.

> warn: Common mistake: a semicolon after the condition, as in `if (marks >= 35);`. That empty statement is the whole `if` body, so the block below always runs.

> tip: Trace with one concrete `marks` value on paper before coding in exams. Boundary values (34, 35, 75, 90) catch most mistakes.

?? When marks are 34, what prints in the pass/fail sample? | Pass | Fail* | A | Below 35.
?? Braces `{ }` around one-line if bodies — why use them? | Optional style | Prevent bugs when adding a second line* | Faster CPU | Always brace in professional C.
?? In C, which value of a condition counts as false? | 1 | 0* | -1 | Only zero is false; any non-zero value is true.

Q: What is dangling else?
A: An `else` binds to the nearest `if` without braces, which can surprise you when nesting — use braces to make intent clear.
T: Decisions


---

## switch and break

**switch** compares one integer expression against many **case** labels. Use it for menu choices: 1 = Add, 2 = Subtract, 3 = Exit.

Why it matters: menu-driven calculator and "day of the week" programs are standard lab questions, and "what happens without break?" is a standard viva question.

## Rules of switch

- The expression must be an integer type (`int`, `char`, `enum`), not `float` or a string.
- Each `case` label must be a constant, such as `3` or `'A'`.
- Two cases cannot have the same value.
- `default` runs when no case matches; it is optional.
- `break` leaves the switch. Without it, execution falls through to the next case.

## Day-of-week label

```c
#include <stdio.h>

int main(void) {
  int day = 3;
  switch (day) {
    case 1: printf("Mon\n"); break;
    case 2: printf("Tue\n"); break;
    case 3: printf("Wed\n"); break;
    default: printf("Other\n");
  }
  return 0;
}
```

```output
Wed
```

## Menu calculator with char cases

```c
#include <stdio.h>

int main(void) {
  int a = 20, b = 4;
  char ops[4] = {'+', '-', 'x', '?'};
  for (int i = 0; i < 4; i++) {
    switch (ops[i]) {
      case '+': printf("%d + %d = %d\n", a, b, a + b); break;
      case '-': printf("%d - %d = %d\n", a, b, a - b); break;
      case 'x': printf("%d x %d = %d\n", a, b, a * b); break;
      default:  printf("Unknown option %c\n", ops[i]);
    }
  }
  return 0;
}
```

```output
20 + 4 = 24
20 - 4 = 16
20 x 4 = 80
Unknown option ?
```

## Useful fall-through: grouping cases

Several labels can share one body. Here the vowel check groups five cases.

```c
#include <stdio.h>

int main(void) {
  char letters[3] = {'e', 'k', 'u'};
  for (int i = 0; i < 3; i++) {
    switch (letters[i]) {
      case 'a': case 'e': case 'i': case 'o': case 'u':
        printf("%c is a vowel\n", letters[i]);
        break;
      default:
        printf("%c is a consonant\n", letters[i]);
    }
  }
  return 0;
}
```

```output
e is a vowel
k is a consonant
u is a vowel
```

## switch vs else-if

| Use switch | Use else-if |
|---|---|
| One variable vs fixed values | Ranges like marks ≥ 75 |
| Menu options 1, 2, 3 | Conditions on several variables |

> warn: Common mistake: without **break**, execution **falls through** to the next case. With `day = 2` and no breaks, the program would print Tue, Wed and Other.

> note: Viva note: a `break` inside a switch only leaves the switch, not an enclosing loop. That is why the menu loop above keeps running after each case.

?? What does `break` do inside switch? | Exits the program | Leaves the switch* | Restarts loop | Stops fall-through.
?? Can switch use floating-point cases? | Yes always | No — cases must be integer-like* | Only char | switch needs constant integer cases.
?? In the vowel sample, what prints for k? | k is a vowel | k is a consonant* | Nothing | No case matches, so default runs.

Q: switch vs else-if — when prefer switch?
A: When comparing one variable to many constant values; else-if when ranges overlap or conditions mix types.
T: Decisions


---

## while and do-while loops

**while** checks the condition **before** each repetition. **do-while** runs the body **at least once**, then checks — good for menus.

Why it matters: digit problems (sum of digits, reverse a number, palindrome check) are always `while` loops, because you do not know in advance how many rounds you need. They appear in almost every lab exam.

## while vs do-while

| | while | do-while |
|---|---|---|
| Condition checked | Before the body | After the body |
| Minimum runs | 0 | 1 |
| Semicolon at the end | No | Yes: `} while (x < 5);` |
| Typical use | Digit loops, reading until end | Menus, "try again?" prompts |

## Sum 1 to 5

```c
#include <stdio.h>

int main(void) {
  int sum = 0, n = 1;
  while (n <= 5) {
    sum += n;
    n++;
  }
  printf("Sum=%d\n", sum);
  return 0;
}
```

```output
Sum=15
```

## Sum and reverse of digits

```c
#include <stdio.h>

int main(void) {
  int n = 4729;
  int sum = 0, rev = 0;
  while (n > 0) {
    int d = n % 10;
    sum += d;
    rev = rev * 10 + d;
    n /= 10;
  }
  printf("Digit sum=%d Reverse=%d\n", sum, rev);
  return 0;
}
```

```output
Digit sum=22 Reverse=9274
```

## Trace table

| Round | n before | d = n % 10 | sum | rev | n after |
|---|---|---|---|---|---|
| 1 | 4729 | 9 | 9 | 9 | 472 |
| 2 | 472 | 2 | 11 | 92 | 47 |
| 3 | 47 | 7 | 18 | 927 | 4 |
| 4 | 4 | 4 | 22 | 9274 | 0 |

`% 10` takes the last digit and `/ 10` removes it. When `n` becomes 0 the condition fails and the loop ends.

## do-while prints once even when false

```c
#include <stdio.h>

int main(void) {
  int x = 10;
  do {
    printf("Body once\n");
  } while (x < 5);
  return 0;
}
```

```output
Body once
```

`x < 5` is false from the start, yet the body ran once because the check comes after it.

> warn: Common mistake: an infinite loop when you forget `n++` (or `n /= 10`) in a `while`. Trace the variable that must move toward the exit; press Ctrl+C to stop a runaway program.

> tip: Exam tip: for a palindrome number, reverse it with the loop above and compare with a saved copy of the original. Save the copy first, because the loop destroys `n`.

?? What is sum after the first while loop? | 5 | 15* | 0 | 1+2+3+4+5.
?? When does do-while differ from while? | Never | do-while always runs body at least once* | do-while is faster | Entry vs exit check.
?? What is the reverse of 4729 in the sample? | 4729 | 9274* | 22 | Each round adds the last digit to rev.

Q: What is an infinite loop and how do you fix it?
A: The condition never becomes false; fix by ensuring the loop body updates variables that eventually falsify the condition, or use `break` with a clear exit rule.
T: Loops


---

## for loops and nested loops

A **for** loop packs initialise, test and update in one line: `for (int i = 0; i < n; i++)`. Use it when the repetition count is known — tables, arrays, patterns.

Why it matters: star patterns, multiplication tables and "sum of first n numbers" are fixed questions in board practicals and first-year labs. Nested loops for patterns are almost guaranteed in at least one exam.

## The order of a for loop

1. **Initialise** once: `int i = 1`.
2. **Test**: if `i <= 5` is false, leave the loop.
3. Run the **body**.
4. **Update**: `i++`, then go back to step 2.

## Table of 7 (first five lines)

```c
#include <stdio.h>

int main(void) {
  for (int i = 1; i <= 5; i++) {
    printf("7 x %d = %d\n", i, 7 * i);
  }
  return 0;
}
```

```output
7 x 1 = 7
7 x 2 = 14
7 x 3 = 21
7 x 4 = 28
7 x 5 = 35
```

## Nested loops: a star triangle

The outer loop picks the **row**; the inner loop prints that many stars.

```c
#include <stdio.h>

int main(void) {
  int rows = 4;
  for (int r = 1; r <= rows; r++) {
    for (int c = 1; c <= r; c++) {
      printf("*");
    }
    printf("\n");
  }
  return 0;
}
```

```output
*
**
***
****
```

| Row r | Inner loop runs | Prints |
|---|---|---|
| 1 | 1 time | one star |
| 2 | 2 times | two stars |
| 4 | 4 times | four stars |

The inner loop restarts from `c = 1` on every row. The `printf("\n")` sits outside the inner loop, after each row.

## Other loop shapes

| Loop | Runs for |
|---|---|
| `for (i = 0; i < 10; i++)` | 0 to 9, ten times |
| `for (i = 1; i <= 10; i++)` | 1 to 10, ten times |
| `for (i = 10; i >= 1; i--)` | 10 down to 1 |
| `for (i = 2; i <= 20; i += 2)` | Even numbers 2 to 20 |

## break and continue

- `break` leaves the loop at once, e.g. stop searching when a roll number is found.
- `continue` skips the rest of this round and moves to the update step.

> note: C99 lets you declare `int i` inside `for`, and the variable exists only inside the loop. Very old compilers (C89) want declarations at the start of a block.

> warn: Common mistake: a semicolon right after the for header, as in `for (i = 1; i <= 5; i++);`. The loop then runs an empty body five times and the block below runs only once.

?? Which part of for runs first? | Update | Initialisation* | Condition | init → test → body → update → repeat.
?? What prints for the i=3 line of the table? | 21 | 7 x 3 = 21* | 7 x 3 | Third iteration.
?? How many lines does the triangle with rows = 4 print? | 1 | 4* | 10 | The outer loop runs once per row.

Q: What is off-by-one error in `for (i = 0; i <= n; i++)` vs `< n`?
A: `<= n` runs n+1 times when you meant n; align loop bound with problem statement (10 items → i < 10 if zero-based).
T: Loops


---

## Functions and parameters

A **function** names a reusable block. **Parameters** receive arguments; **return** sends a value back. Recursion appears in factorial and Fibonacci questions.

Why it matters: lab questions say "write a function to find the factorial" or "use a user-defined function", and marks are lost if everything sits in `main`. Recursion questions also appear in nearly every university paper.

## Parts of a function

| Part | Example | Purpose |
|---|---|---|
| Prototype | `int gst(int price, int rate);` | Tells the compiler the shape before use |
| Definition | `int gst(int price, int rate) { ... }` | The actual steps |
| Call | `gst(850, 5)` | Runs it with real values |
| Return type | `int`, `double`, `void` | What comes back (`void` = nothing) |

## GST helper

```c
#include <stdio.h>

int gst(int price, int rate_percent) {
  return price * rate_percent / 100;
}

int main(void) {
  int ticket = 850;
  int tax = gst(ticket, 5);
  printf("GST=%d Total=%d\n", tax, ticket + tax);
  return 0;
}
```

```output
GST=42 Total=892
```

850 × 5 is 4250, and 4250 / 100 in integer maths is 42.

## Prototype, void function and recursion

```c
#include <stdio.h>

int factorial(int n);
void print_line(int width);

int main(void) {
  print_line(12);
  for (int i = 1; i <= 5; i++) {
    printf("%d! = %d\n", i, factorial(i));
  }
  print_line(12);
  return 0;
}

int factorial(int n) {
  if (n <= 1) {
    return 1;
  }
  return n * factorial(n - 1);
}

void print_line(int width) {
  for (int i = 0; i < width; i++) {
    printf("-");
  }
  printf("\n");
}
```

```output
------------
1! = 1
2! = 2
3! = 6
4! = 24
5! = 120
------------
```

The prototypes at the top let `main` call functions defined below it.

## How factorial(3) unfolds

1. `factorial(3)` needs `3 * factorial(2)`.
2. `factorial(2)` needs `2 * factorial(1)`.
3. `factorial(1)` hits the base case and returns 1.
4. Results come back: 2 × 1 = 2, then 3 × 2 = 6.

## Call by value

C copies each argument into the parameter. Changing the parameter inside the function does not change the caller's variable. To change the caller's variable you need pointers, covered in Part 4.

> warn: Common mistake: recursion without a base case, or with one that is never reached. The calls never stop and the program crashes with a stack overflow.

> tip: Exam tip: write the prototype before `main` even if the function is short. Examiners check for it, and it prevents "implicit declaration" errors in strict compilers.

?? What does `return` do? | Stops main only | Gives a value back and exits the function* | Prints | Caller can use the value.
?? In the GST sample, what is tax? | 42* | 850 | 5 | 850 × 5 / 100 = 42 in integer maths.
?? What does a void function return? | 0 | Nothing* | An int | void means no return value.

Q: What is recursion?
A: A function that calls itself with a smaller problem until a base case stops it; needs a clear base to avoid stack overflow.
T: Functions


---

## One-dimensional arrays

An **array** stores many values of the same type with one name: `int marks[5];`. Index **0** is the first seat — off-by-one errors lose marks in vivas.

Why it matters: highest marks, class average, linear search and counting passes are all array programs, and they make up a big share of first-semester lab exams.

## Array basics

| Code | Meaning |
|---|---|
| `int marks[5];` | Five ints, values unknown (garbage) |
| `int marks[5] = {16, 19, 14, 18, 15};` | Five ints, all set |
| `int marks[5] = {0};` | All five set to 0 |
| `marks[2]` | Third element (index 2) |
| Valid indices | 0 to 4 |

Elements sit next to each other in memory, which is why indexing is fast.

## Highest of five test scores

```c
#include <stdio.h>

int main(void) {
  int marks[5] = {16, 19, 14, 18, 15};
  int best = marks[0];
  for (int i = 1; i < 5; i++) {
    if (marks[i] > best) best = marks[i];
  }
  printf("Highest=%d\n", best);
  return 0;
}
```

```output
Highest=19
```

| Index | Value |
|---|---|
| 0 | 16 |
| 1 | 19 |
| 2 | 14 |
| 3 | 18 |
| 4 | 15 |

## Passing an array to a function

```c
#include <stdio.h>

double average(const int a[], int n) {
  int sum = 0;
  for (int i = 0; i < n; i++) {
    sum += a[i];
  }
  return (double)sum / n;
}

int search(const int a[], int n, int key) {
  for (int i = 0; i < n; i++) {
    if (a[i] == key) return i;
  }
  return -1;
}

int main(void) {
  int marks[] = {72, 85, 64, 90, 78};
  int n = sizeof(marks) / sizeof(marks[0]);
  printf("Count=%d\n", n);
  printf("Average=%.1f\n", average(marks, n));
  printf("90 found at index %d\n", search(marks, n, 90));
  printf("50 found at index %d\n", search(marks, n, 50));
  return 0;
}
```

```output
Count=5
Average=77.8
90 found at index 3
50 found at index -1
```

`sizeof(marks) / sizeof(marks[0])` is 20 / 4 = 5 here, because `marks` is a real array declared in the same function. Inside `average`, the parameter `a` is only a pointer, so the length must be passed as `n`. `-1` is the usual "not found" answer because it can never be a valid index.

## Steps of linear search

1. Start at index 0.
2. Compare each element with the key.
3. If equal, return the index immediately.
4. If the loop ends, return -1.

> tip: `sizeof(arr)/sizeof(arr[0])` counts elements only for a real array in the same scope. Once the array is passed to a function it decays to a pointer, and the same expression gives the wrong answer — pass the length as a separate parameter.

> warn: Common mistake: `for (i = 0; i <= 5; i++)` on `int a[5]`. The last round reads `a[5]`, which is outside the array — undefined behaviour with no error message.

?? Valid indices for `int a[5]`? | 1..5 | 0..4* | 0..5 | Five elements, last index 4.
?? What does the highest-score sample print? | 16 | 19* | 15 | Loop finds maximum.
?? Why does `average` take a separate `n` parameter? | Style only | An array parameter is a pointer and loses its length* | C forbids sizeof | Decay drops the size, so pass it.

Q: What happens if you access `a[5]` when size is 5?
A: Undefined behaviour — no bounds checking in C; you may read garbage, corrupt other variables or crash.
T: Arrays


---

## Strings as char arrays

C has no built-in `string` type. Text is a `char` array ending with **`'\0'`** (the null character). `"Ravi"` stores R, a, v, i, `'\0'` — five bytes for four letters.

Why it matters: "string length without strlen", "reverse a string" and "count vowels" are lab classics, and every one of them depends on understanding the `'\0'` at the end.

## What `char name[] = "Anita";` stores

| Index | 0 | 1 | 2 | 3 | 4 | 5 |
|---|---|---|---|---|---|---|
| Char | A | n | i | t | a | `'\0'` |

The array has 6 bytes; the string length is 5.

## Greet a student

```c
#include <stdio.h>

int main(void) {
  char name[] = "Anita";
  printf("Hello, %s\n", name);
  return 0;
}
```

```output
Hello, Anita
```

`%s` prints characters until it reaches `'\0'`.

## Useful functions in `<string.h>`

| Function | Does |
|---|---|
| `strlen(s)` | Length, not counting `'\0'` |
| `strcpy(dst, src)` | Copy src into dst (dst must be big enough) |
| `strcat(dst, src)` | Append src to dst |
| `strcmp(a, b)` | 0 if equal, negative or positive otherwise |

## Length by hand, strlen, and a copy

```c
#include <stdio.h>
#include <string.h>

int my_length(const char s[]) {
  int n = 0;
  while (s[n] != '\0') {
    n++;
  }
  return n;
}

int main(void) {
  char city[] = "Pune";
  char copy[20];
  strcpy(copy, city);
  strcat(copy, " Junction");
  printf("my_length=%d strlen=%zu sizeof=%zu\n", my_length(city), strlen(city), sizeof(city));
  printf("copy=%s\n", copy);
  printf("compare=%d\n", strcmp(city, "Pune") == 0);
  return 0;
}
```

```output
my_length=4 strlen=4 sizeof=5
copy=Pune Junction
compare=1
```

`strlen` counts 4 letters, but `sizeof` counts 5 bytes because it includes `'\0'`. `copy` needs 14 bytes: 13 for "Pune Junction" plus 1 for `'\0'`, and 20 is enough.

## Comparing strings

- `if (a == b)` compares **addresses**, not text — it is almost always wrong.
- `if (strcmp(a, b) == 0)` compares the characters.

> warn: Common mistake: `strcpy` or `strcat` into an array too small to hold the text plus `'\0'`. It writes past the end of the array (buffer overflow) — a security topic for later, but labs mention it.

> note: Viva note: `scanf("%s", name)` stops at the first space, so "Ravi Kumar" gives only "Ravi". Labs use `fgets` to read a full line.

?? How does C know where a string ends? | Newline | The null character `'\0'`* | Space | A zero byte marks the end of the text.
?? Which printf specifier for a string? | %d | %s* | %c | s = string.
?? For `char city[] = "Pune";`, what is `sizeof(city)`? | 4 | 5* | 8 | Four letters plus the terminator.

Q: Difference between `char *p = "hi"` and `char a[] = "hi"`?
A: `p` points to a string literal, which may be in read-only memory; modifying it is undefined behaviour. `a` is your own array with a copy of the text, so you may change its characters.
T: Strings


---

## Mini project — class marks report

Combine arrays, loops and functions: print each student's total, grade and the class average. Same idea as a board practical or a first C lab.

Why it matters: the end-of-semester lab exam usually has one "report" question like this. It tests whether you can join small pieces — arrays, loops, functions, if-else — into one working program.

## Specification

| Student | Three marks |
|---|---|
| Asha | 40, 38, 42 |
| Bilal | 35, 36, 34 |
| Charu | 28, 30, 25 |

For each student print the total out of 150 and a result: **Pass** if the total is at least 105 (70%), else **Retest**. Then print the class average with two decimals and the topper.

## Plan

1. Store marks in a 2D array `marks[3][3]`: row = student, column = subject.
2. Write `total3` for one row.
3. Loop over rows: compute total, decide result, track the best.
4. Print the average using `double`.

## Solution

```c
#include <stdio.h>

#define STUDENTS 3
#define SUBJECTS 3

int total3(const int row[]) {
  int sum = 0;
  for (int j = 0; j < SUBJECTS; j++) {
    sum += row[j];
  }
  return sum;
}

int main(void) {
  const char *names[STUDENTS] = {"Asha", "Bilal", "Charu"};
  int marks[STUDENTS][SUBJECTS] = {
    {40, 38, 42},
    {35, 36, 34},
    {28, 30, 25},
  };
  int class_sum = 0;
  int best = 0;
  for (int i = 0; i < STUDENTS; i++) {
    int t = total3(marks[i]);
    class_sum += t;
    if (t > total3(marks[best])) best = i;
    printf("%-6s total=%3d %s\n", names[i], t, t >= 105 ? "Pass" : "Retest");
  }
  printf("Class average=%.2f\n", (double)class_sum / STUDENTS);
  printf("Topper=%s\n", names[best]);
  return 0;
}
```

```output
Asha   total=120 Pass
Bilal  total=105 Pass
Charu  total= 83 Retest
Class average=102.67
Topper=Asha
```

## Check by hand

| Student | Total | ≥ 105? |
|---|---|---|
| Asha | 40 + 38 + 42 = 120 | Pass |
| Bilal | 35 + 36 + 34 = 105 | Pass (exactly 105) |
| Charu | 28 + 30 + 25 = 83 | Retest |

Class sum = 308, and 308 / 3 = 102.67. With integer division you would print 102.

## New pieces used here

- `marks[i]` is one row of the 2D array, passed to `total3` like a 1D array.
- `cond ? "Pass" : "Retest"` is the **ternary operator**, a short if-else that gives a value.
- `%-6s` left-aligns the name in 6 columns; `%3d` right-aligns the total.
- `#define STUDENTS 3` keeps the size in one place.

> warn: Common mistake: printing `class_sum / STUDENTS` with `%d` and calling it the average. Both are `int`, so the fraction is lost. Cast one side to `double` first.

> tip: Exam tip: write the hand-check table in your answer sheet. If the program has a small bug, the examiner can still see your logic was right.

?? Asha's total? | 105 | 120* | 40 | 40+38+42.
?? Class average printed? | 102 | 102.67* | 120 | 308 / 3 with a double.
?? Bilal's total is exactly 105. What result prints? | Retest | Pass* | Nothing | The rule is at least 105, so >= includes it.

Q: How would you scale this to N students without N separate arrays?
A: Use `int marks[N][3]` or an array of `struct` with name and scores, and loop with one index `i`; only the `#define` changes.
T: Projects


---

## Pointers — addresses and *

A **pointer** holds a **memory address**. `&x` is "address of x"; `*p` reads the value at the address in `p`. Pointers unlock arrays, strings, `scanf`, and dynamic memory.

Why it matters: pointers are the topic interviewers use to separate students who memorised C from students who understand it. Every "find the output" paper has at least one `*` and `&` question.

## Two operators, opposite jobs

| Symbol | Name | Read as | Example |
|---|---|---|---|
| `&` | Address-of | "address of" | `&fee` |
| `*` in a declaration | Pointer type | "pointer to" | `int *p;` |
| `*` in an expression | Dereference | "value at" | `*p` |

## Picture it

Think of hostel rooms. `fee` is a room with 1500 inside. `&fee` is the room number. `p` is a slip of paper with that room number written on it. `*p` means "go to the room written on the slip and look inside".

## See a value through a pointer

```c
#include <stdio.h>

int main(void) {
  int fee = 1500;
  int *p = &fee;
  printf("value=%d\n", *p);
  printf("fee via name=%d\n", fee);
  return 0;
}
```

```output
value=1500
fee via name=1500
```

Printing the address itself with `%p` gives a different hex number on each run, so lesson samples print values.

## Change a variable through a pointer

```c
#include <stdio.h>

int main(void) {
  int fee = 1500;
  int *p = &fee;
  *p = *p + 250;
  printf("fee after late fine=%d\n", fee);
  int *q = p;
  *q = 2000;
  printf("fee after revision=%d\n", fee);
  printf("p and q equal? %d\n", p == q);
  printf("pointer size=%zu bytes\n", sizeof(p));
  return 0;
}
```

```output
fee after late fine=1750
fee after revision=2000
p and q equal? 1
pointer size=8 bytes
```

Writing to `*p` changes `fee` itself, because `p` holds the address of `fee`. Copying `p` into `q` gives a second slip with the same room number. A pointer on a 64-bit laptop is 8 bytes, whatever type it points to.

## NULL: a pointer to nothing

- `int *p = NULL;` means "points nowhere yet".
- Always test `if (p != NULL)` before using a pointer that might be empty.
- Dereferencing `NULL` crashes the program on most systems.

> warn: Common mistake: using an uninitialised pointer, as in `int *p; *p = 5;`. `p` holds a garbage address, so the write lands somewhere random — undefined behaviour and often a crash. Initialise pointers to a real address or `NULL`.

> tip: Exam tip: read `int *p = &fee;` right to left as "p is a pointer to int, holding the address of fee". Saying it aloud in viva shows you understand the declaration.

?? What type is `&fee` when fee is an int? | int | pointer to int* | float | The address of an int has type int pointer.
?? In the second sample, what is fee after the late fine? | 1500 | 1750* | 250 | Writing through p changes fee itself.
?? What should an unused pointer be set to? | 0.0 | NULL* | Any number | NULL means points nowhere and can be tested.

Q: Why does scanf need addresses?
A: scanf must write into the caller's variables; only pointers carry those locations across function boundaries.
T: Pointers


---

## Pointers and arrays

An array name **decays** to a pointer to its first element in most expressions: `marks` behaves like `&marks[0]`. `marks[i]` is defined as `*(marks + i)` — the formula examiners draw on boards.

Why it matters: understanding this link explains why arrays passed to functions lose their size, why `scanf("%s", name)` needs no `&`, and how pointer questions in placement tests work.

## Equivalent forms

| Subscript form | Pointer form | Meaning |
|---|---|---|
| `marks[0]` | `*marks` | First element |
| `marks[i]` | `*(marks + i)` | Element at index i |
| `&marks[i]` | `marks + i` | Address of element i |

## Same sum two ways

```c
#include <stdio.h>

int main(void) {
  int marks[3] = {10, 20, 30};
  int sum_index = marks[0] + marks[1] + marks[2];
  int sum_ptr = *(marks + 0) + *(marks + 1) + *(marks + 2);
  printf("sum_index=%d sum_ptr=%d\n", sum_index, sum_ptr);
  return 0;
}
```

```output
sum_index=60 sum_ptr=60
```

## Where an array is not a pointer

```c
#include <stdio.h>

void show_size(int *a) {
  printf("inside function: %zu bytes (a pointer)\n", sizeof(a));
}

int main(void) {
  int runs[4] = {45, 52, 38, 61};
  int *p = runs;
  printf("sizeof(runs)=%zu\n", sizeof(runs));
  printf("sizeof(p)=%zu\n", sizeof(p));
  printf("p[3]=%d\n", p[3]);
  printf("same address? %d\n", p == &runs[0]);
  show_size(runs);
  return 0;
}
```

```output
sizeof(runs)=16
sizeof(p)=8
p[3]=61
same address? 1
inside function: 8 bytes (a pointer)
```

## What the output teaches

1. `sizeof(runs)` is the whole array: 4 ints × 4 bytes = 16.
2. `sizeof(p)` is just the pointer: 8 bytes on a 64-bit laptop.
3. You can use `p[3]` on a pointer too; it means `*(p + 3)`.
4. `p` and `&runs[0]` hold the same address.
5. Inside `show_size`, the parameter is a pointer, so its size is 8 — the array size is lost. Writing the parameter as `int a[]` means exactly the same as `int *a`; clang even warns if you take `sizeof` of such a parameter, which is why the sample uses `int *a`.

## Things you cannot do with an array name

- Assign to it: `runs = p;` is a compile error.
- Increment it: `runs++` is an error. A pointer variable `p++` is fine.

> warn: Common mistake: computing `sizeof(a) / sizeof(a[0])` inside a function to get the length. `a` is a pointer there, so you get 8 / 4 = 2 regardless of the real array. Pass the length as a parameter.

> tip: Draw boxes: index row under values; an arrow from the pointer moves right by `sizeof(int)` bytes each `+1`.

?? Which pointer form equals marks[2]? | marks + 2 alone | The value at address marks + 2* | Address of marks only | Subscripting adds the offset and then reads the value.
?? Printed sums in the first sample? | 60 and 60* | 30 | 10 | Both expressions equal 60.
?? What is sizeof(runs) for four ints of 4 bytes? | 4 | 8 | 16* | The whole array: 4 × 4 bytes.

Q: What is the difference between `&marks[1]` and marks+1?
A: Both point to element index 1; type is `int *` in each case for array `int marks[]`.
T: Pointers


---

## Pointer arithmetic

Adding 1 to an `int *` moves it by **sizeof(int)** bytes, not one byte. That is how you walk an array without `[]` syntax in viva answers.

Why it matters: "if p holds address 1000 and points to int, what is p + 1?" is a fixed placement aptitude question. The answer is 1004, not 1001, and you only get it right if you know how pointer steps scale.

## Allowed operations

| Operation | Example | Result |
|---|---|---|
| Pointer + int | `p + 2` | Address two elements ahead |
| Pointer − int | `p - 1` | Address one element back |
| `p++`, `p--` | `p++` | Move to next / previous element |
| Pointer − pointer | `q - p` | Number of elements between them |
| Compare | `p < end` | Which comes first in the array |
| Pointer + pointer | `p + q` | Not allowed |

## Step size depends on the type

| Pointer type | Size of element | p = 1000, then p + 1 = |
|---|---|---|
| `char *` | 1 | 1001 |
| `int *` | 4 | 1004 |
| `double *` | 8 | 1008 |

## Walk an array with an offset

```c
#include <stdio.h>

int main(void) {
  int runs[3] = {45, 52, 38};
  int *p = runs;
  int sum = 0;
  for (int i = 0; i < 3; i++) {
    sum += *(p + i);
  }
  printf("Innings total=%d\n", sum);
  return 0;
}
```

```output
Innings total=135
```

## Walk with p++ and an end pointer

```c
#include <stdio.h>

int main(void) {
  int runs[5] = {45, 52, 38, 61, 12};
  int *start = runs;
  int *end = runs + 5;
  int count50 = 0;
  for (int *p = start; p < end; p++) {
    if (*p >= 50) count50++;
  }
  int *last = end - 1;
  printf("Fifties=%d\n", count50);
  printf("Last innings=%d\n", *last);
  printf("Elements between=%td\n", end - start);
  printf("Byte gap for one step=%td\n", (char *)(start + 1) - (char *)start);
  return 0;
}
```

```output
Fifties=2
Last innings=12
Elements between=5
Byte gap for one step=4
```

## How the loop runs

1. `p` starts at `runs[0]` and `end` points one past the last element.
2. Each round reads `*p`, then `p++` moves 4 bytes to the next int.
3. When `p` reaches `end`, the condition `p < end` fails.
4. `end - start` is 5 elements, printed with `%td` (the type is `ptrdiff_t`).

Casting both to `char *` measures the distance in bytes, which shows one `int` step is 4 bytes.

> warn: Common mistake: walking past the end of the array. Pointing to one past the last element (like `end`) is allowed, but reading `*end` is undefined behaviour. Stay inside the same array object.

> tip: Exam tip: for "p + n" address questions, multiply n by the element size and add it to the starting address: 1000 + 3 × 4 = 1012 for an int pointer.

?? Total runs in the first sample? | 52 | 135* | 45 | 45+52+38.
?? If an int pointer holds 1000, what does p + 1 hold? | 1001 | 1004* | 1000 | One int step is 4 bytes here.
?? What does end minus start give in the second sample? | 20 bytes | 5 elements* | 1 | Pointer difference counts elements, not bytes.

Q: Can you subtract two pointers?
A: Yes, when both point into the same array (or one past its end); the difference is element count, not bytes, and its type is `ptrdiff_t`.
T: Pointers


---

## Pointers as function parameters

C passes arguments **by value** — the function gets copies. To change the caller's variable, pass a **pointer**: `void increment(int *x)`.

Why it matters: "write a function to swap two numbers" is asked in almost every lab and interview, and the wrong version (without pointers) compiles fine but does nothing. Pointers are also how one function can hand back more than one result.

## Value vs pointer parameters

| | Pass by value | Pass a pointer |
|---|---|---|
| Call | `try_swap(x, y)` | `swap(&x, &y)` |
| Function gets | Copies of the values | Addresses of x and y |
| Can change caller's x? | No | Yes, through `*a` |

## Swap that fails, swap that works

```c
#include <stdio.h>

void try_swap(int a, int b) {
  int t = a;
  a = b;
  b = t;
}

void swap(int *a, int *b) {
  int t = *a;
  *a = *b;
  *b = t;
}

int main(void) {
  int x = 3, y = 7;
  try_swap(x, y);
  printf("after try_swap: x=%d y=%d\n", x, y);
  swap(&x, &y);
  printf("after swap: x=%d y=%d\n", x, y);
  return 0;
}
```

```output
after try_swap: x=3 y=7
after swap: x=7 y=3
```

`try_swap` exchanged its own copies, which vanished when it returned. `swap` wrote through the addresses into `x` and `y`.

## Returning two results: min and max of marks

```c
#include <stdio.h>

void min_max(const int a[], int n, int *lo, int *hi) {
  *lo = a[0];
  *hi = a[0];
  for (int i = 1; i < n; i++) {
    if (a[i] < *lo) *lo = a[i];
    if (a[i] > *hi) *hi = a[i];
  }
}

int main(void) {
  int marks[5] = {67, 88, 45, 92, 71};
  int lowest, highest;
  min_max(marks, 5, &lowest, &highest);
  printf("Lowest=%d Highest=%d\n", lowest, highest);
  return 0;
}
```

```output
Lowest=45 Highest=92
```

## Reading the signature

1. `const int a[]` — the array arrives as a pointer; `const` promises not to change the marks.
2. `int n` — the length, because the pointer does not know it.
3. `int *lo, int *hi` — **output parameters**: the function fills them in.
4. The caller passes `&lowest` and `&highest`, the addresses of its own variables.

> note: Arrays passed to functions decay to pointers, so the function can change the caller's array elements even without `&`. Add `const` when it should only read them.

> warn: Common mistake: calling `swap(x, y)` instead of `swap(&x, &y)`. The ints are then treated as addresses. clang rejects this with an "incompatible integer to pointer conversion" error (an error by default in current clang, even without `-Wall`) — do not silence it with a cast.

?? After swap, x is? | 3 | 7* | 0 | Values exchanged via pointers.
?? Why `&x` in the swap call? | Required to pass addresses* | Faster | Syntax sugar | The function needs pointers to modify x.
?? What does try_swap change in main? | Both x and y | Nothing* | Only x | It swaps its own copies.

Q: What is pass by reference in C?
A: There is no reference type like C++; you simulate it with pointers to the original variables.
T: Pointers


---

## Mini project — sort three numbers

Placement warm-up: take three integers (here: fixed), print them in ascending order. It uses comparisons and swaps — the same moves as bubble sort's inner step. Then we grow it into a full bubble sort.

Why it matters: "sort three numbers without arrays" and "write bubble sort" are both common lab and interview questions. The swap-through-pointers idea from the last lesson is the whole trick.

## Plan

1. Compare a and b; swap if a is bigger. Now a ≤ b.
2. Compare a and c; swap if a is bigger. Now a is the smallest.
3. Compare b and c; swap if b is bigger. Now a ≤ b ≤ c.

## Part 1: sort three

```c
#include <stdio.h>

void swap(int *x, int *y) {
  int t = *x;
  *x = *y;
  *y = t;
}

void order3(int *a, int *b, int *c) {
  if (*a > *b) swap(a, b);
  if (*a > *c) swap(a, c);
  if (*b > *c) swap(b, c);
}

int main(void) {
  int a = 42, b = 7, c = 19;
  order3(&a, &b, &c);
  printf("%d %d %d\n", a, b, c);
  return 0;
}
```

```output
7 19 42
```

Inside `order3`, `a`, `b` and `c` are already pointers, so they go straight into `swap` without `&`.

## Trace with 42, 7, 19

| Step | Compare | Swap? | a, b, c after |
|---|---|---|---|
| 1 | 42 > 7 | Yes | 7, 42, 19 |
| 2 | 7 > 19 | No | 7, 42, 19 |
| 3 | 42 > 19 | Yes | 7, 19, 42 |

## Part 2: bubble sort of cricket scores

```c
#include <stdio.h>

void swap(int *x, int *y) {
  int t = *x;
  *x = *y;
  *y = t;
}

void bubble_sort(int a[], int n) {
  for (int pass = 0; pass < n - 1; pass++) {
    int swapped = 0;
    for (int i = 0; i < n - 1 - pass; i++) {
      if (a[i] > a[i + 1]) {
        swap(&a[i], &a[i + 1]);
        swapped = 1;
      }
    }
    if (!swapped) break;
  }
}

int main(void) {
  int scores[6] = {64, 12, 88, 45, 30, 71};
  bubble_sort(scores, 6);
  for (int i = 0; i < 6; i++) {
    printf(i < 5 ? "%d " : "%d", scores[i]);
  }
  printf("\n");
  return 0;
}
```

```output
12 30 45 64 71 88
```

## Why it works

- Each pass compares neighbours and pushes the largest remaining value to the end.
- After pass 1 the last element is final, so the inner loop stops one earlier each time (`n - 1 - pass`).
- If a whole pass makes no swap, the array is sorted and `break` ends early.
- Worst case: about n²/2 comparisons, so it is O(n²) — fine for lab sizes, slow for big data.

> warn: Common mistake: inner loop `i < n` instead of `i < n - 1`. Then `a[i + 1]` reads one element past the end of the array — undefined behaviour.

> tip: Trace on paper with three boxes before coding — interviewers ask for a trace, not memorised code.

?? Smallest printed first? | 7* | 42 | 19 | After ordering ascending.
?? Which idea is reused from the earlier lesson? | switch | swap via pointers* | malloc | Pointer parameters change the caller's variables.
?? After the first bubble-sort pass, which value is in the last position? | 12 | 71 | 88* | Each pass pushes the largest remaining value to the end.

Q: What is bubble sort in one line?
A: Repeatedly swap adjacent out-of-order pairs until the largest values bubble to the end each pass.
T: Projects


---

## struct — group related fields

A **struct** groups fields of different types under one name: name, roll, marks. College records, library books and cricket scorecards all map cleanly to `struct`.

Why it matters: "store details of N students and print the topper" is one of the most common end-semester lab questions, and it is almost impossible to write neatly without an array of structs.

## struct vocabulary

| Term | Example | Meaning |
|---|---|---|
| Definition | `struct Student { int roll; int marks; };` | Describes the shape |
| Variable | `struct Student s;` | One actual record |
| Member access | `s.marks` | Dot with a struct variable |
| Arrow access | `p->marks` | With a pointer to a struct; same as `(*p).marks` |
| typedef | `typedef struct Student Student;` | Lets you write `Student s;` |

## One student

```c
#include <stdio.h>

struct Student {
  int roll;
  int marks;
};

int main(void) {
  struct Student s = {.roll = 101, .marks = 78};
  printf("Roll %d marks %d\n", s.roll, s.marks);
  return 0;
}
```

```output
Roll 101 marks 78
```

`.roll = 101` is a **designated initialiser** (C99): you name each field, so the order does not matter.

## An array of structs and a pointer

```c
#include <stdio.h>

typedef struct {
  char name[20];
  int roll;
  double cgpa;
} Student;

void add_bonus(Student *s, double bonus) {
  s->cgpa += bonus;
}

int main(void) {
  Student batch[3] = {
    {"Divya", 11, 8.4},
    {"Imran", 12, 9.1},
    {"Lakshmi", 13, 7.6},
  };
  add_bonus(&batch[2], 0.2);
  int top = 0;
  for (int i = 1; i < 3; i++) {
    if (batch[i].cgpa > batch[top].cgpa) top = i;
  }
  for (int i = 0; i < 3; i++) {
    printf("%-8s %d %.1f\n", batch[i].name, batch[i].roll, batch[i].cgpa);
  }
  printf("Topper: %s\n", batch[top].name);
  printf("sizeof(Student)=%zu\n", sizeof(Student));
  return 0;
}
```

```output
Divya    11 8.4
Imran    12 9.1
Lakshmi  13 7.8
Topper: Imran
sizeof(Student)=32
```

## What the program shows

1. `batch[i].name` — pick a record with `[i]`, then a field with `.`.
2. `add_bonus` gets a pointer, so `s->cgpa` changes the caller's record.
3. On a typical 64-bit laptop the size is 32: 20 bytes of name plus 4 of roll is 24, already a multiple of 8, so the `double` fits right after. In other layouts the compiler adds **padding** bytes so a `double` starts at an 8-byte boundary. Never assume `sizeof` equals the sum of the fields.

## struct vs array

- Array: many values of the **same** type (60 marks).
- struct: a few values of **different** types that belong together (one student).
- Array of structs: many students, each with mixed fields.

> warn: Common mistake: forgetting the semicolon after the closing brace of a struct definition: `struct Student { ... };`. The error message then points to the next line, which confuses beginners.

> tip: Exam tip: use `->` whenever the left side is a pointer and `.` when it is a struct variable. If you write `p.marks` with a pointer, the compiler error says exactly that.

?? How do you access the marks field of struct variable s? | s.marks* | marks.s | Student.marks | Dot after the variable name.
?? Printed line in the first sample? | 101 only | Roll 101 marks 78* | 78 only | Both fields formatted.
?? With a pointer p to a struct, which accesses cgpa? | p.cgpa | p->cgpa* | cgpa.p | The arrow is for pointers to structs.

Q: struct vs array — when struct?
A: When fields have different types or meanings (name + id + fee); array when many items of the same type.
T: Structures


---

## File I/O with fprintf and fscanf

A `FILE *` connects your program to a file on disk. `fopen`, `fprintf` / `fscanf`, `fclose`. Lab projects store fees, attendance or cricket stats between runs this way.

Why it matters: without files, every value disappears when the program ends. "Store student records in a file and display them" is a standard final-lab question, and examiners check that you test `fopen` for failure and close the file.

## File modes

| Mode | Opens for | If the file exists | If it does not |
|---|---|---|---|
| `"r"` | Reading | Read from the start | `fopen` returns NULL |
| `"w"` | Writing | **Emptied** first | Created |
| `"a"` | Appending | Write at the end | Created |
| `"r+"` | Read and write | Kept | Returns NULL |

## Write then read one value

```c
#include <stdio.h>

int main(void) {
  FILE *f = fopen("fee.txt", "w");
  if (f == NULL) {
    printf("Cannot open fee.txt\n");
    return 1;
  }
  fprintf(f, "%d", 2500);
  fclose(f);

  f = fopen("fee.txt", "r");
  if (f == NULL) {
    printf("Cannot open fee.txt\n");
    return 1;
  }
  int fee = 0;
  if (fscanf(f, "%d", &fee) != 1) {
    printf("Bad data\n");
  }
  fclose(f);
  printf("Fee=%d\n", fee);
  return 0;
}
```

```output
Fee=2500
```

## Steps every file program follows

1. `fopen` the file and check the pointer is not `NULL` (wrong path, no permission).
2. Read or write with `fprintf`, `fscanf`, `fgets` or `fputs`.
3. Check what the read functions return.
4. `fclose` the file so buffered data is written and the handle is released.

## Many lines: a hostel cricket league file

```c
#include <stdio.h>

int main(void) {
  FILE *f = fopen("scores.txt", "w");
  if (f == NULL) return 1;
  fprintf(f, "Aarav 64\nKiran 88\n");
  fclose(f);

  f = fopen("scores.txt", "a");
  if (f == NULL) return 1;
  fprintf(f, "Sameer 45\n");
  fclose(f);

  f = fopen("scores.txt", "r");
  if (f == NULL) return 1;
  char name[20];
  int runs, total = 0, lines = 0;
  while (fscanf(f, "%19s %d", name, &runs) == 2) {
    printf("%s scored %d\n", name, runs);
    total += runs;
    lines++;
  }
  fclose(f);
  remove("scores.txt");
  printf("Players=%d Total=%d\n", lines, total);
  return 0;
}
```

```output
Aarav scored 64
Kiran scored 88
Sameer scored 45
Players=3 Total=197
```

`fscanf` returns the number of items it filled. When it cannot read both a name and a number (at the end of the file it returns `EOF`), the loop stops. `%19s` stops the name from overflowing the 20-byte array. Finally `remove` deletes the practice file so your folder stays clean.

> warn: Common mistake: opening an existing file with `"w"` when you meant `"a"`. Mode `"w"` empties the file first, so all old records are lost silently.

> note: Viva note: forgetting `fclose` can leave the last writes sitting in a memory buffer, and every open file uses a handle that the system limits. Always close what you open.

?? After the first program runs, what prints? | 0 | Fee=2500* | 2500 alone | It reads back what was written.
?? Which mode opens a file for writing and empties it first? | "r" | "w"* | "a" | w creates or truncates the file.
?? What does fopen return when a file cannot be opened? | 0 bytes | NULL* | -1 | Always test for NULL before using the pointer.

Q: Text vs binary mode `"rb"` / `"wb"`?
A: Text may translate newlines on Windows; binary reads bytes as-is — needed for images and exact byte layouts.
T: Files


---

## Dynamic memory — malloc and free

A local array has a size fixed when you write the code. **malloc** asks for a block of heap memory at run time; **free** gives it back. Placement questions love "why free" and "what is a dangling pointer".

Why it matters: when the class size is only known while the program runs (40 students today, 65 tomorrow), you need dynamic memory. Linked lists, the next big topic in Data Structures, are built entirely with `malloc`.

## The four functions in `<stdlib.h>`

| Function | Does | Starting values |
|---|---|---|
| `malloc(bytes)` | Allocates a block | Garbage |
| `calloc(count, size)` | Allocates count × size bytes | All zero |
| `realloc(p, bytes)` | Grows or shrinks a block | Old values kept |
| `free(p)` | Releases the block | — |

All allocation functions return `NULL` if they fail.

## Allocate five integers

```c
#include <stdio.h>
#include <stdlib.h>

int main(void) {
  int *arr = malloc(5 * sizeof(int));
  if (!arr) return 1;
  for (int i = 0; i < 5; i++) arr[i] = (i + 1) * 10;
  printf("third=%d\n", arr[2]);
  free(arr);
  return 0;
}
```

```output
third=30
```

## A class whose size is decided at run time

```c
#include <stdio.h>
#include <stdlib.h>

int main(void) {
  int n = 4;
  int *marks = calloc(n, sizeof *marks);
  if (marks == NULL) return 1;
  int given[4] = {55, 72, 81, 66};
  for (int i = 0; i < n; i++) marks[i] = given[i];

  int *bigger = realloc(marks, 6 * sizeof *marks);
  if (bigger == NULL) {
    free(marks);
    return 1;
  }
  marks = bigger;
  marks[4] = 90;
  marks[5] = 47;
  n = 6;

  int sum = 0;
  for (int i = 0; i < n; i++) sum += marks[i];
  printf("Students=%d Sum=%d Average=%.2f\n", n, sum, (double)sum / n);
  free(marks);
  marks = NULL;
  return 0;
}
```

```output
Students=6 Sum=411 Average=68.50
```

## Step by step

1. `calloc(n, sizeof *marks)` makes room for 4 ints, all zero.
2. Two students join late, so `realloc` grows the block to 6 ints. The result goes into a new variable first: if `realloc` fails it returns `NULL` but the old block is still valid and must still be freed.
3. `free(marks)` returns the memory; `marks = NULL` makes sure we cannot use the freed address by accident.

## Stack vs heap

- **Stack**: local variables, freed automatically when the function returns, limited size.
- **Heap**: `malloc`ed memory, lives until you `free` it, much larger.

> warn: Common mistakes: a **memory leak** is `malloc` without a matching `free`, so memory is lost until the program ends. A **dangling pointer** is a pointer that still holds the address of memory that has been freed; using it (use-after-free) is undefined behaviour. Set pointers to `NULL` after `free`.

> tip: Exam tip: write `malloc(n * sizeof *p)` instead of `malloc(n * 4)`. It stays correct on every machine and even if you later change the type of `p`.

?? What is the third element in the first sample? | 20 | 30* | 10 | arr[2] is the third element: (2+1) × 10.
?? Why check `if (!arr)` after malloc? | Style | malloc can fail and return NULL* | Required by the compiler | Handle out-of-memory safely.
?? What is a dangling pointer? | A pointer set to NULL | A pointer still holding the address of freed memory* | A pointer to a char | Using it after free is undefined behaviour.

Q: Difference between stack and heap?
A: Stack for local automatic variables, fast and scoped; heap for manual lifetime via malloc/free, survives until freed.
T: Memory


---

## #define, macros and headers

The **preprocessor** runs before compilation: `#include` copies headers in, `#define` substitutes text, and `#ifdef` can switch code on or off.

Why it matters: "what is the output" questions with macros are placement favourites, because a macro is pure text replacement and the answer is often surprising. Header guards also appear in every multi-file project.

## Common directives

| Directive | Does | Example |
|---|---|---|
| `#include <file>` | Paste a system header | `#include <stdio.h>` |
| `#include "file"` | Paste your own header (searched in your folder first) | `#include "marks.h"` |
| `#define NAME value` | Constant macro | `#define PASS 35` |
| `#define F(x) ...` | Function-like macro | `#define SQ(x) ((x) * (x))` |
| `#ifdef / #ifndef / #endif` | Include code only if a name is (not) defined | Header guards, debug prints |

## Macro for exam pass mark

```c
#include <stdio.h>

#define PASS 35

int main(void) {
  int marks = 40;
  if (marks >= PASS) {
    printf("Pass threshold=%d\n", PASS);
  }
  return 0;
}
```

```output
Pass threshold=35
```

Before compiling, every `PASS` becomes `35`.

## Why brackets matter in macros

```c
#include <stdio.h>

#define SQ_BAD(x) x * x
#define SQ(x) ((x) * (x))
#define MAX(a, b) ((a) > (b) ? (a) : (b))
#define DEBUG

int main(void) {
  printf("SQ_BAD(1 + 2) = %d\n", SQ_BAD(1 + 2));
  printf("SQ(1 + 2) = %d\n", SQ(1 + 2));
  printf("MAX(64, 88) = %d\n", MAX(64, 88));
#ifdef DEBUG
  printf("debug build\n");
#endif
  return 0;
}
```

```output
SQ_BAD(1 + 2) = 5
SQ(1 + 2) = 9
MAX(64, 88) = 88
debug build
```

## How SQ_BAD(1 + 2) expands

1. The preprocessor copies the text: `1 + 2 * 1 + 2`.
2. `*` runs first: `2 * 1 = 2`.
3. Then the additions: `1 + 2 + 2 = 5`.

With brackets, `SQ(1 + 2)` becomes `((1 + 2) * (1 + 2))` = 9. Remove `#define DEBUG` and the debug line disappears from the program completely.

## Macro vs const vs function

- A macro has no type and is replaced as text, so errors can be strange.
- `const int PASS = 35;` has a type the compiler checks.
- A function evaluates each argument once; `MAX(i++, j)` may increment `i` twice.

> warn: Common mistake: macro arguments without brackets. `#define SQ(x) x*x` then `SQ(1+2)` gives `1+2*1+2` = 5, not 9. Bracket every argument and the whole body.

> tip: Exam tip: for any macro output question, write the expanded text on paper first, then apply precedence. Never calculate the macro "as a function".

?? What prints in the first sample? | 40 | Pass threshold=35* | PASS | The macro is replaced with 35.
?? Where does `#include <stdio.h>` look? | Your folder only | The standard system include path* | Internet | Angle brackets mean system headers.
?? What is SQ_BAD(1 + 2) with the unbracketed macro? | 9 | 5* | 6 | Text expands to 1 + 2 times 1 + 2.

Q: Header guard purpose?
A: `#ifndef FOO_H` / `#define FOO_H` / `#endif` prevents double inclusion when files include each other.
T: Preprocessor


---

## Mini project — save a student record

Write `struct` records to a text file and read them back — the typical semester lab file question. This project joins structs, arrays, loops, functions and file I/O.

Why it matters: the final C lab exam at many colleges is "create a student database in a file": add records, display them, find one. If you can build this, you can handle that question in the time given.

## Specification

| Requirement | How |
|---|---|
| One record = roll and marks | `struct Record { int roll; int marks; };` |
| Save every record | One line per record: `roll marks` |
| Read them all back | Loop until `fscanf` stops returning 2 |
| Report | Print each record and the class average |
| Be safe | Check `fopen` and `fscanf` results |

## Part 1: one record, with every result checked

```c
#include <stdio.h>

struct Record {
  int roll;
  int marks;
};

int main(void) {
  struct Record s = {42, 88};
  FILE *f = fopen("rec.txt", "w");
  if (f == NULL) {
    printf("Cannot create rec.txt\n");
    return 1;
  }
  fprintf(f, "%d %d", s.roll, s.marks);
  fclose(f);

  struct Record r = {0, 0};
  f = fopen("rec.txt", "r");
  if (f == NULL) {
    printf("Cannot open rec.txt\n");
    return 1;
  }
  if (fscanf(f, "%d %d", &r.roll, &r.marks) != 2) {
    printf("rec.txt is damaged\n");
    fclose(f);
    return 1;
  }
  fclose(f);
  printf("Read roll=%d marks=%d\n", r.roll, r.marks);
  return 0;
}
```

```output
Read roll=42 marks=88
```

`fscanf` returns how many values it filled. Anything other than 2 means the file is missing data, so we stop instead of printing zeros.

## Part 2: a whole class

```c
#include <stdio.h>

struct Record {
  int roll;
  int marks;
};

int save_all(const char *path, const struct Record list[], int n) {
  FILE *f = fopen(path, "w");
  if (f == NULL) return 0;
  for (int i = 0; i < n; i++) {
    fprintf(f, "%d %d\n", list[i].roll, list[i].marks);
  }
  fclose(f);
  return 1;
}

int load_all(const char *path, struct Record out[], int max) {
  FILE *f = fopen(path, "r");
  if (f == NULL) return -1;
  int n = 0;
  while (n < max && fscanf(f, "%d %d", &out[n].roll, &out[n].marks) == 2) {
    n++;
  }
  fclose(f);
  return n;
}

int main(void) {
  struct Record cls[4] = {{1, 72}, {2, 91}, {3, 58}, {4, 84}};
  if (!save_all("class.txt", cls, 4)) {
    printf("Save failed\n");
    return 1;
  }
  struct Record back[10];
  int n = load_all("class.txt", back, 10);
  if (n < 0) {
    printf("Load failed\n");
    return 1;
  }
  int sum = 0;
  for (int i = 0; i < n; i++) {
    printf("Roll %d: %d\n", back[i].roll, back[i].marks);
    sum += back[i].marks;
  }
  printf("Loaded %d records, average %.2f\n", n, (double)sum / n);
  remove("class.txt");
  return 0;
}
```

```output
Roll 1: 72
Roll 2: 91
Roll 3: 58
Roll 4: 84
Loaded 4 records, average 76.25
```

## Design choices

1. `save_all` and `load_all` return a status, so `main` decides what to print on failure.
2. `n < max` in the loop stops a long file from overflowing the `back` array.
3. Sum is 72 + 91 + 58 + 84 = 305, and 305 / 4 = 76.25 with a `double`.
4. `remove` deletes the practice file at the end.

## Extend it

- Add a `char name[20]` field and read it with `%19s`.
- Write a `find_roll` function that returns the marks for one roll number, or -1.

> warn: Common mistake: using the data after an unchecked `fscanf`. If the file is empty or damaged, the variables keep their old values (here zeros), and the report prints wrong numbers with no error.

> note: Production apps use CSV, JSON or a database — the exam pattern is plain-text fields separated by spaces.

?? Marks read back in Part 1? | 42 | 88* | 0 | The second field is marks.
?? Which functions connect a struct to disk here? | printf only | fprintf and fscanf* | malloc | File APIs persist data.
?? What does load_all return if the file cannot be opened? | 0 | -1* | 4 | -1 signals failure; 0 would mean an empty file.

Q: How would you store many students?
A: Loop: write each struct on one line, or binary `fwrite` of an array with count in header — trade text readability vs speed.
T: Projects


---

## Practice problems — 10 drills

Attempt each problem before reading the solutions. The style matches board practicals and campus coding rounds: fixed input, exact output, one main idea each.

Why it matters: the C lab exam gives you about 30 minutes per program. These drills cover the topics that appear most often, so timing yourself here shows which lesson needs a second read.

## How the drills are graded

| Problems | Level | Lessons used |
|---|---|---|
| 1–3 | Easy | Loops, operators |
| 4–6 | Medium | Digit loops, arrays, strings |
| 7–8 | Medium | Pointers, structs |
| 9–10 | Exam style | Files, viva explanation |

## Problems

1. Print the even numbers 2 to 20 on one line, separated by spaces. *Hint: start at 2, step by 2.*
2. Factorial of 6 — print `720`. *Hint: the product starts at 1.*
3. Count the digits in `n = 50210` without strings. *Hint: divide by 10 until 0.*
4. Reverse the digits of `n = 1234` and print `4321`. *Hint: `rev = rev * 10 + n % 10`.*
5. Linear search: find `38` in `{12, 38, 45}`; print its index, or -1. *Hint: return as soon as it matches.*
6. String length without `strlen`. *Hint: count until `'\0'`.*
7. Pointer: double each element of `int a[3] = {1, 2, 3}` by walking a pointer. *Hint: `for (int *p = a; p < a + 3; p++)`.*
8. A `struct` with a 20-char name and marks — print the fields (fixed data). *Hint: `%s` for the name.*
9. Count the lines in a file. *Hint: read with `fgets` until it returns `NULL`.*
10. Viva: explain why `scanf("%d", n)` (without `&`) crashes. *Hint: what does scanf need to write into?*

> tip: For written papers, show `#include` and `main` even when only asked for a loop body — partial marks.

> warn: Common mistake: in problem 4, changing `n` and later printing it as "original number". Save a copy before the loop if you need it again, as in a palindrome check.

## Solutions

### 1. Even numbers 2 to 20

```c
#include <stdio.h>

int main(void) {
  for (int i = 2; i <= 20; i += 2) {
    printf(i < 20 ? "%d " : "%d\n", i);
  }
  return 0;
}
```

```output
2 4 6 8 10 12 14 16 18 20
```

### 2. Factorial 6

```c
#include <stdio.h>

int main(void) {
  int f = 1;
  for (int i = 1; i <= 6; i++) f *= i;
  printf("%d\n", f);
  return 0;
}
```

```output
720
```

### 3. Count digits

```c
#include <stdio.h>

int main(void) {
  int n = 50210, count = 0;
  do {
    count++;
    n /= 10;
  } while (n > 0);
  printf("Digits=%d\n", count);
  return 0;
}
```

```output
Digits=5
```

A `do-while` also gives the right answer (1) for `n = 0`, which a plain `while` would count as 0 digits.

### 4. Reverse digits

```c
#include <stdio.h>

int main(void) {
  int n = 1234, rev = 0;
  while (n > 0) {
    rev = rev * 10 + n % 10;
    n /= 10;
  }
  printf("%d\n", rev);
  return 0;
}
```

```output
4321
```

### 5. Linear search

```c
#include <stdio.h>

int find(const int a[], int n, int key) {
  for (int i = 0; i < n; i++) {
    if (a[i] == key) return i;
  }
  return -1;
}

int main(void) {
  int a[3] = {12, 38, 45};
  printf("38 at %d\n", find(a, 3, 38));
  printf("50 at %d\n", find(a, 3, 50));
  return 0;
}
```

```output
38 at 1
50 at -1
```

### 6. String length by hand

```c
#include <stdio.h>

int main(void) {
  char s[] = "Hostel";
  int len = 0;
  while (s[len] != '\0') len++;
  printf("Length=%d\n", len);
  return 0;
}
```

```output
Length=6
```

### 7. Double through a pointer

```c
#include <stdio.h>

int main(void) {
  int a[3] = {1, 2, 3};
  for (int *p = a; p < a + 3; p++) {
    *p *= 2;
  }
  printf("%d %d %d\n", a[0], a[1], a[2]);
  return 0;
}
```

```output
2 4 6
```

### 8. struct with a name

```c
#include <stdio.h>

struct Student {
  char name[20];
  int marks;
};

int main(void) {
  struct Student s = {"Nandini", 86};
  printf("Name=%s Marks=%d\n", s.name, s.marks);
  return 0;
}
```

```output
Name=Nandini Marks=86
```

### 9. Count lines in a file

```c
#include <stdio.h>

int main(void) {
  FILE *f = fopen("lines.txt", "w");
  if (f == NULL) return 1;
  fprintf(f, "Mon: Maths\nTue: Physics\nWed: C Lab\n");
  fclose(f);

  f = fopen("lines.txt", "r");
  if (f == NULL) return 1;
  char buf[100];
  int lines = 0;
  while (fgets(buf, sizeof buf, f) != NULL) {
    lines++;
  }
  fclose(f);
  remove("lines.txt");
  printf("Lines=%d\n", lines);
  return 0;
}
```

```output
Lines=3
```

The loop structure is "read one line; if that worked, count it; repeat". `fgets` returns `NULL` at the end of the file. (Lines longer than the buffer would be counted twice; 100 bytes is plenty here.)

### 10. Why scanf needs &

`scanf` must write the number into the caller's variable, so it needs that variable's **address**. `scanf("%d", n)` passes the *value* of `n` (often garbage, since it is not set yet). `scanf` treats that value as an address and writes there — undefined behaviour, usually a crash. `scanf("%d", &n)` passes the real address. With `-Wall`, the compiler warns that `%d` expects an `int *` but got an `int`.

?? Factorial output? | 120 | 720* | 6 | 6! = 720.
?? Missing & in scanf causes? | Faster input | Undefined behaviour / crash* | Compiler error always | Classic viva answer.
?? What does the pointer drill print? | 1 2 3 | 2 4 6* | 2 2 2 | Each element is doubled in place.

Q: What is the output of `printf("%zu", sizeof(char));`?
A: `1`. `sizeof(char)` is 1 by definition in C, on every system. `sizeof` gives a value of type `size_t`, so the correct specifier is `%zu`; printing it with `%d` is a type mismatch that `-Wall` reports.
T: Practice


# TAB 3 — HTML (`html`)

**Structure web pages with tags, forms, tables and accessible semantic HTML**

## Module map

### Part 1: Start here

- Start here — what HTML does — `html-start-here` (`010-start-here.md`)
- Document skeleton — html, head, body — `html-document-structure` (`020-document-structure.md`)

### Part 2: Core tags

- Headings, paragraphs and emphasis — `html-text-headings` (`030-text-headings.md`)
- Links and images — `html-links-images` (`040-links-images.md`)
- Ordered and unordered lists — `html-lists` (`050-lists.md`)
- Tables for marks and timetables — `html-tables` (`060-tables.md`)
- Forms — input, label, button — `html-forms-basic` (`070-forms-basic.md`)

### Part 3: Semantics and layout

- Semantic HTML5 tags — `html-semantic` (`080-semantic-html.md`)
- iframe, audio and video — `html-media-embed` (`090-media-embed.md`)
- div, span and grouping — `html-div-span` (`100-div-span.md`)
- Mini project — weekly timetable page — `html-mini-timetable` (`110-mini-timetable.md`)
- Meta tags, charset and viewport — `html-meta-viewport` (`120-meta-viewport.md`)

### Part 4: Quality and practice

- Accessibility essentials — `html-accessibility` (`130-accessibility.md`)
- Practice — 10 page-building drills — `html-practice-problems` (`140-practice.md`)

## Lessons


---

## Start here — what HTML does

Every college portal you use, from the fee payment page to the results page, is built on HTML. Your first web practical, and most viva questions in a web designing paper, start here. Learn the basics well and CSS, JavaScript and PHP become much easier.

**HTML** (HyperText Markup Language) describes the **structure** of a web page: headings, paragraphs, links, forms and tables. The browser reads HTML and draws the page. CSS adds colour and layout later; JavaScript adds behaviour.

## Three languages, three jobs

| Language | Job | Canteen menu example |
|---|---|---|
| HTML | Structure and meaning | "This is a heading, this is a list of dishes" |
| CSS | Look and layout | Red heading, two columns |
| JavaScript | Behaviour | Total updates when you tick a dish |

## Your first page

```html
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <title>Canteen Menu</title>
  </head>
  <body>
    <h1>Sunrise College Canteen</h1>
    <p>Today's special: Masala dosa for Rs 40.</p>
  </body>
</html>
```

```output
Tab title: Canteen Menu
Big heading: Sunrise College Canteen
Paragraph: Today's special: Masala dosa for Rs 40.
```

## How to run it (all free tools)

1. Open any text editor. VS Code is a good choice; Notepad also works.
2. Type the page above and save it as `menu.html`. Make sure it is not saved as `menu.html.txt`.
3. Double-click the file, or right-click and choose **Open with** a browser.
4. Edit, save, and press refresh in the browser to see changes.

## Tags and elements

A **tag** is a name in angle brackets, like `<p>`. Most tags come in pairs: an opening `<p>` and a closing `</p>`. The opening tag, the content and the closing tag together make an **element**. Extra information goes in **attributes**, written as `name="value"` inside the opening tag, such as `lang="en"`.

> warn: A common first-day mistake is saving the file as `menu.html.txt` because Windows hides extensions. Turn on "File name extensions" in File Explorer so you can see the real name.

> tip: Close every tag you open, in reverse order. `<p><strong>Hi</strong></p>` is right; `<p><strong>Hi</p></strong>` is wrong nesting and loses marks in practicals.

?? HTML is mainly used for? | Styling colours | Describing page structure* | Storing data in SQL | HTML gives structure; CSS paints it.
?? Which file extension is typical for a web page? | .css | .html* | .exe | Browsers expect .html or .htm.
?? In `<html lang="en">`, what is `lang="en"`? | A tag | An attribute* | A comment | Attributes add extra information inside an opening tag.

Q: What is the difference between HTML and HTTP?
A: HTML is the document format that describes a page. HTTP is the protocol a browser uses to request that document from a server and receive it. You can open an HTML file from your disk without HTTP, but a website is delivered over HTTP or HTTPS.
T: Start here

Q: Is HTML a programming language?
A: No. HTML is a markup language: it labels content (heading, list, table) but has no variables, loops or conditions. Logic comes from JavaScript in the browser or PHP on the server.
T: Start here


---

## Document skeleton — html, head, body

In every HTML practical exam, the examiner first checks the skeleton: DOCTYPE, `html`, `head` and `body`. Missing pieces cost easy marks, and a missing DOCTYPE can even change how the page looks. Learn this shape once and type it from memory.

## The parts of the skeleton

| Part | What it does |
|---|---|
| `<!DOCTYPE html>` | Tells the browser to use standard HTML5 mode |
| `<html lang="en">` | Root element; `lang` names the page language |
| `<head>` | Information about the page, not shown in the page area |
| `<meta charset="utf-8">` | Text encoding, so Hindi, Tamil and the rupee sign show correctly |
| `<title>` | Text in the browser tab and in bookmarks |
| `<body>` | Everything the user sees |

## Minimal valid page

```html
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <title>Fee Receipt</title>
  </head>
  <body>
    <h1>Lakeview Institute</h1>
    <p>Semester fee paid: Rs 12,500</p>
    <p>Receipt number: 4471</p>
  </body>
</html>
```

```output
Browser tab title: Fee Receipt
Heading: Lakeview Institute
Two paragraphs: the fee paid and the receipt number
```

## How the browser reads it, step by step

1. It sees `<!DOCTYPE html>` and switches to standards mode.
2. It reads `head`: sets the encoding, puts "Fee Receipt" in the tab.
3. It reads `body` from top to bottom and draws each element in order.
4. Indentation does not change the result; it only helps humans read the nesting.

## Parent, child and sibling

Elements nest inside each other like a family tree. `html` is the parent of `head` and `body`. `head` and `body` are siblings. The `h1` and both `p` elements are children of `body`. CSS and JavaScript use this tree, called the **DOM**, so clean nesting matters later.

> warn: If you leave out `<!DOCTYPE html>`, browsers switch to "quirks mode" and copy old, buggy layout rules. The page may look fine on your laptop and odd elsewhere. Always put the DOCTYPE on line 1.

> note: `<meta charset="utf-8">` should be the first thing inside `head`, so the browser knows the encoding before it reads any text.

?? Where does visible page text go? | head | body* | meta | Only body content is drawn in the page area.
?? What sets the browser tab text? | h1 | title inside head* | p | The title element lives in head.
?? What happens without `<!DOCTYPE html>`? | Page will not open | Browser uses quirks mode* | Text turns red | Quirks mode copies old browser bugs.

Q: What does `lang="en"` on the html element help with?
A: Screen readers choose the right pronunciation, search engines know the page language, and browsers can offer translation. Use `lang="hi"` for a Hindi page.
T: Structure

Q: Why is the head not shown on the page?
A: The head holds metadata: title, encoding, links to CSS files and meta tags. The browser uses it to set up the page; only body content is painted.
T: Structure


---

## Headings, paragraphs and emphasis

Headings are how a blind student's screen reader jumps through a page, and how search engines understand it. Board and university papers often ask "difference between strong and b" or "how many h1 tags". Getting headings right is also the base for good CSS later.

## The core text tags

| Tag | Meaning | Default look |
|---|---|---|
| `h1` | Main title of the page (one per page) | Largest, bold |
| `h2` to `h6` | Sub-sections, each level inside the one above | Smaller each level |
| `p` | A paragraph | Space above and below |
| `strong` | Important text | Bold |
| `em` | Stressed text (changes meaning when read aloud) | Italic |
| `br` | Line break inside text, like an address | No box |
| `hr` | Change of topic | Horizontal line |

## Cricket score update

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Inter-house Final</title>
</head>
<body>
  <h1>Inter-house Final</h1>
  <h2>First innings</h2>
  <p>House <strong>Blue</strong> scored <em>187</em> runs in 20 overs.</p>
  <h2>Second innings</h2>
  <p>House Green chased it down with 2 balls left.</p>
  <hr />
  <p>Ground office<br />Riverside College<br />Pune</p>
</body>
</html>
```

```output
Large heading: Inter-house Final
Two smaller h2 headings, each followed by a paragraph
"Blue" in bold, "187" in italic
A line, then the address on three lines
```

## Build an outline, not a font size chart

Think of headings like the contents page of a textbook:

- `h1` Inter-house Final
- `h2` First innings
- `h2` Second innings

Do not jump from `h1` to `h4` because `h4` "looks the right size". Pick the level by meaning; change the size with CSS.

> warn: Using `<br>` again and again to make space between paragraphs is a common mistake. Use separate `p` elements and set spacing with CSS margin.

> note: Viva answer: `strong` means the text is important and screen readers may stress it; `b` only makes text bold with no extra meaning. Likewise `em` means stress and `i` is just italic style.

?? How many h1 elements should one page ideally have? | Many | One main h1* | Zero | One h1 gives a clear main title for screen readers and search engines.
?? Which tag marks a paragraph? | div | p* | span | p is the paragraph element.
?? A heading after h2 that belongs inside that section should be? | h1 | h3* | h5 | Go one level deeper; do not skip levels.

Q: Why not use h1 just because it looks big?
A: Headings define the document outline that screen readers and search engines use. If you need big text, use the correct heading level and change its size with CSS.
T: Text


---

## Links and images

Links join pages into a website; images make notices and portfolios readable. Practical exams nearly always ask for a "home page with a link and an image", and the alt attribute is a favourite viva question. Getting paths right is the most common lab problem.

## Anchor and image attributes

| Element | Attribute | Purpose |
|---|---|---|
| `a` | `href` | Where the link goes |
| `a` | `target="_blank"` | Open in a new tab (use sparingly) |
| `img` | `src` | Path of the image file |
| `img` | `alt` | Text read aloud, and shown if the image fails |
| `img` | `width`, `height` | Reserve space so the page does not jump while loading |

`img` is a **void element**: it has no closing tag and no content.

## Link to the syllabus and show the logo

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>BCA Department</title>
</head>
<body>
  <img src="images/logo.png" alt="Lakeview Institute logo" width="120" height="40" />
  <h1>BCA Department</h1>
  <p><a href="https://example.edu/bca-syllabus.pdf">Download BCA syllabus (PDF)</a></p>
  <p><a href="fees.html">Fee structure</a> | <a href="../index.html">College home</a></p>
  <p><a href="mailto:office@example.edu">Email the office</a></p>
  <p><a href="#contact">Jump to contact</a></p>
  <h2 id="contact">Contact</h2>
  <p>Room 12, Admin block</p>
</body>
</html>
```

```output
Logo image, or its alt text if images/logo.png is missing
Heading: BCA Department
Four links: syllabus PDF, fee page, college home, email office
A "Jump to contact" link that scrolls to the Contact heading
```

## Kinds of paths

- **Absolute URL**: full address with scheme and host, `https://example.edu/bca-syllabus.pdf`.
- **Relative path**: from the current file. `fees.html` is in the same folder; `images/logo.png` is in a sub-folder; `../index.html` is one folder up.
- **Fragment**: `#contact` jumps to the element with `id="contact"` on the same page.
- **mailto:** opens the email app with the address filled in.

> warn: Paths are case-sensitive on most web servers. `Logo.PNG` and `logo.png` are different files there, even if Windows treats them as the same. Keep file names lowercase with no spaces.

> tip: Write `alt` as if you were describing the image on the phone. For a purely decorative image, use an empty `alt=""` so screen readers skip it; for an informative image, never leave it empty.

?? Which attribute holds a link's destination? | src | href* | link | Anchors use href; images use src.
?? Why add alt to img? | Faster load | Accessibility and fallback text* | Only for SEO | Screen readers read alt, and it shows if the image breaks.
?? `../index.html` means? | Same folder | One folder up* | Root of the internet | `..` is the parent folder.

Q: What is the difference between a relative and an absolute URL?
A: An absolute URL includes the scheme and host, like `https://example.edu/fees.html`, and works from anywhere. A relative URL is resolved from the current page's location, like `fees.html` or `../index.html`, so it keeps working when you move the whole site folder.
T: Links


---

## Ordered and unordered lists

Lists are everywhere on college sites: exam-day checklists, lab steps, menu items and the navigation bar itself. Examiners like to ask which list type fits a situation and how to nest one list inside another. Choosing the right list also helps screen readers say "list, 3 items".

## Three list types

| List | Tags | Use when | Example |
|---|---|---|---|
| Unordered | `ul` + `li` | Order does not matter | Things to carry to the exam hall |
| Ordered | `ol` + `li` | Order matters | Steps to compile a C program |
| Description | `dl` + `dt` + `dd` | Term and its meaning | Glossary of HTML terms |

Useful `ol` attributes: `start="5"` begins counting at 5, `reversed` counts down, and `type="a"` or `type="i"` uses letters or Roman numerals.

## Exam day checklist and lab steps

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Exam Checklist</title>
</head>
<body>
  <h2>Carry to the exam hall</h2>
  <ul>
    <li>Hall ticket</li>
    <li>College ID card</li>
    <li>Two blue pens
      <ul>
        <li>One spare refill</li>
      </ul>
    </li>
  </ul>

  <h2>Lab steps for Practical 3</h2>
  <ol>
    <li>Open VS Code</li>
    <li>Save the file as <code>marks.html</code></li>
    <li>Open it in a browser</li>
  </ol>

  <h2>Glossary</h2>
  <dl>
    <dt>Tag</dt>
    <dd>A name in angle brackets, such as &lt;p&gt;.</dd>
    <dt>Attribute</dt>
    <dd>Extra information inside an opening tag.</dd>
  </dl>
</body>
</html>
```

```output
Bulleted list of three items; the pens item has an indented sub-bullet
Numbered list 1, 2, 3 of lab steps
Glossary: each term with its meaning indented below it
```

## How nesting works

1. Open the outer `li` for "Two blue pens".
2. Inside that same `li`, open a new `ul`.
3. Close the inner `ul`, then close the outer `li`.

The inner list must sit **inside an `li`**, never directly inside the outer `ul`.

> warn: Putting text or a `p` directly inside `ul` or `ol` without an `li` is invalid. The only children allowed in `ul` and `ol` are `li` elements (plus script and template).

> tip: Navigation bars are usually a `ul` of links inside `nav`. In the CSS course you will remove the bullets and lay the items in a row.

?? ul shows items with? | Numbers | Bullets* | Table borders | ul is an unordered, bulleted list.
?? Which element is a valid direct child of ul? | p | li* | div | Only li items belong directly inside ul or ol.
?? To number a list starting from 5, use? | `<ol start="5">`* | `<ul start="5">` | `<li value="first">` | The start attribute sets the first number of an ol.

Q: When should you use ol instead of ul?
A: When the order carries meaning: steps of a procedure, rankings in a quiz, or numbered questions. If you could shuffle the items without changing the meaning, use ul.
T: Lists

Q: What is a description list used for?
A: For pairs of a term and its description, such as a glossary, an FAQ, or student details like "Roll number: 21BCA07". dt holds the term and dd holds the description.
T: Lists


---

## Tables for marks and timetables

Marks sheets, timetables, fee structures and train schedules are all tabular data. "Create a table of student marks" is one of the most common HTML practical questions, and merged cells with `colspan` and `rowspan` show up in almost every exam.

## Table tags

| Tag | Meaning |
|---|---|
| `table` | The whole table |
| `caption` | Title of the table (first child of table) |
| `thead`, `tbody`, `tfoot` | Header, body and footer row groups |
| `tr` | One row |
| `th` | Header cell; add `scope="col"` or `scope="row"` |
| `td` | Data cell |
| `colspan="2"` | Cell spreads across 2 columns |
| `rowspan="2"` | Cell spreads down 2 rows |

## Unit test marks

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Unit Test Marks</title>
</head>
<body>
  <table>
    <caption>Unit Test 1 marks, BSc Semester 2 (out of 50)</caption>
    <thead>
      <tr><th scope="col">Student</th><th scope="col">Maths</th><th scope="col">Physics</th><th scope="col">Total</th></tr>
    </thead>
    <tbody>
      <tr><th scope="row">Ananya</th><td>42</td><td>38</td><td>80</td></tr>
      <tr><th scope="row">Rohit</th><td>35</td><td>44</td><td>79</td></tr>
    </tbody>
    <tfoot>
      <tr><th scope="row">Class average</th><td>38.5</td><td>41</td><td>79.5</td></tr>
    </tfoot>
  </table>
</body>
</html>
```

```output
Caption above the table
Header row: Student, Maths, Physics, Total
Ananya 42 38 80, Rohit 35 44 79
Footer row: Class average 38.5 41 79.5
```

Check the numbers: Ananya 42 + 38 = 80, Rohit 35 + 44 = 79, Maths average (42 + 35) / 2 = 38.5, Physics average (38 + 44) / 2 = 41.

## Merging cells

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Lab Slots</title>
</head>
<body>
  <table>
    <caption>Monday lab slots</caption>
    <tr><th scope="col">Time</th><th scope="col">Batch A</th><th scope="col">Batch B</th></tr>
    <tr><td>9 to 10</td><td colspan="2">Common lecture in Hall 1</td></tr>
    <tr><td>10 to 11</td><td rowspan="2">Physics lab</td><td>Chemistry lab</td></tr>
    <tr><td>11 to 12</td><td>Maths tutorial</td></tr>
  </table>
</body>
</html>
```

```output
Row 9 to 10: one cell across both batches
Physics lab cell spans the 10 to 11 and 11 to 12 rows for Batch A
```

In the last row there are only two `td` cells, because the `rowspan` cell above already fills Batch A.

> warn: The most common mistake is a wrong cell count after `colspan` or `rowspan`. Count columns in every row: each row must add up to the same total, or the table shifts.

> tip: Use tables only for data. For page layout, use CSS grid or flexbox; layout tables confuse screen readers.

?? th vs td? | th is a header cell, td is a data cell* | They are the same | th only in tbody | Browsers also bold and centre th by default.
?? Which tag makes a row? | td | tr* | table | tr groups the cells of one row.
?? A cell with `colspan="3"` takes the place of? | 3 rows | 3 columns* | 3 tables | colspan spreads across columns.

Q: Why not use a table for the whole page layout?
A: Layout tables make screen readers announce rows and columns that mean nothing, and they are hard to change for mobile. Use CSS grid or flexbox for layout and keep tables for real data.
T: Tables


---

## Forms — input, label, button

Admission forms, hostel leave requests and feedback forms are the main way a website talks to students. In the PHP course you will process these forms on a server, so the HTML has to be correct first. Labels and input types are frequent viva questions.

## Key form pieces

| Piece | Purpose |
|---|---|
| `form action="..." method="post"` | Where and how the data is sent |
| `label for="id"` | Visible caption tied to one control |
| `input type="text"` | Single-line text |
| `input type="email"`, `"tel"`, `"number"`, `"date"` | Typed input with phone keyboards and checks |
| `input type="radio"` with the same `name` | Pick one option |
| `input type="checkbox"` | Tick any number of options |
| `select` + `option` | Drop-down list |
| `textarea` | Multi-line text |
| `fieldset` + `legend` | Group related controls with a title |
| `button type="submit"` | Send the form |

## Hostel admission enquiry

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Hostel Enquiry</title>
</head>
<body>
  <h1>Hostel admission enquiry</h1>
  <form action="/enquiry" method="post">
    <p>
      <label for="name">Student name</label>
      <input id="name" name="name" type="text" required />
    </p>
    <p>
      <label for="email">Email</label>
      <input id="email" name="email" type="email" required />
    </p>
    <p>
      <label for="year">Year of study</label>
      <input id="year" name="year" type="number" min="1" max="4" />
    </p>
    <fieldset>
      <legend>Room type</legend>
      <input id="single" name="room" type="radio" value="single" />
      <label for="single">Single (Rs 60,000 per year)</label>
      <input id="shared" name="room" type="radio" value="shared" checked />
      <label for="shared">Shared (Rs 40,000 per year)</label>
    </fieldset>
    <p>
      <label for="city">Home city</label>
      <select id="city" name="city">
        <option>Nagpur</option>
        <option>Indore</option>
        <option>Other</option>
      </select>
    </p>
    <p>
      <input id="mess" name="mess" type="checkbox" value="yes" />
      <label for="mess">I want the mess plan</label>
    </p>
    <button type="submit">Send enquiry</button>
  </form>
</body>
</html>
```

```output
Labelled fields for name, email and year
"Room type" box with two radio buttons, Shared selected
City drop-down, a mess plan checkbox and a Send enquiry button
Submitting with an empty name or a bad email shows a browser warning
```

## What reaches the server

Each control sends `name=value`. Here the server gets `name`, `email`, `year`, `room` (only the chosen radio), `city`, and `mess` only if the box is ticked. A control without a `name` is not sent at all.

> warn: `method="get"` puts every field in the URL, like `?name=Asha&email=...`. That is fine for a search box, but never for passwords or personal data. Use `post` for those.

> note: `id` pairs the label with the control; `name` is the key the server sees. They are often the same text, but they do different jobs. Radio buttons share one `name` but each has its own `id`.

?? What links a label to its input? | label for equal to the input id* | name equal to class | href | Clicking the label then focuses the input.
?? What does the required attribute do? | Hides the field | Browser blocks submit while it is empty* | Emails the server | It is an HTML5 client-side check.
?? Radio buttons in one group must share the same? | id | name* | value | A shared name makes them one pick-one group.

Q: Explain GET vs POST in one line each.
A: GET appends the fields to the URL, so it can be bookmarked but is visible and limited in size; POST sends the fields in the request body, which suits passwords, personal data and large inputs.
T: Forms

Q: Is HTML validation with required enough to keep bad data out?
A: No. Users can switch it off or send requests directly. It is a convenience; the server (PHP later) must validate everything again.
T: Forms


---

## Semantic HTML5 tags

A page built only from `div` tags looks the same to a sighted user, but a blind student's screen reader cannot tell the menu from the main content. HTML5 added tags that say what each region **is**. University papers often ask "list five semantic elements of HTML5 and their use".

## Landmark and content tags

| Tag | Role | College site example |
|---|---|---|
| `header` | Introductory content or banner | Logo and college name |
| `nav` | Main navigation links | Home, Fees, Results |
| `main` | The primary content, once per page | Admissions notice |
| `section` | Thematic group with its own heading | "Courses offered" |
| `article` | Self-contained piece that could stand alone | One news item |
| `aside` | Related but secondary content | Important dates box |
| `footer` | Closing info for the page or section | Address and contact |

## College home page

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Riverside College</title>
</head>
<body>
  <header>
    <h1>Riverside College</h1>
  </header>
  <nav>
    <ul>
      <li><a href="fees.html">Fees</a></li>
      <li><a href="results.html">Results</a></li>
    </ul>
  </nav>
  <main>
    <section>
      <h2>Admissions 2026</h2>
      <p>Forms for BA, BCom and BSc are open till 30 June.</p>
    </section>
    <section>
      <h2>Campus news</h2>
      <article>
        <h3>Cricket team wins zonal trophy</h3>
        <p>The team beat Hillside College by 24 runs.</p>
      </article>
    </section>
    <aside>
      <h2>Important dates</h2>
      <p>Hall tickets released on 2 May.</p>
    </aside>
  </main>
  <footer>
    <p>Contact: office@example.edu</p>
  </footer>
</body>
</html>
```

```output
Banner with the college name, a list of navigation links
Main area: Admissions section, Campus news with one article, Important dates box
Footer with the contact email
Screen readers list these regions as landmarks the user can jump between
```

## How to choose, step by step

1. Is it the main content of this page? Use `main`, only once.
2. Would it still make sense copied onto another site? Use `article`.
3. Is it a themed part of the page with a heading? Use `section`.
4. Is it a side note? Use `aside`.
5. None of these, just a styling box? Use `div`.

> warn: A common mistake is using `section` as a styling wrapper with no heading. If a box has no heading and no meaning, it should be a `div`.

> tip: Exam answer for "why semantic HTML": better accessibility (landmarks), better search engine understanding, and code that is easier for other developers to read.

?? Which tag wraps the primary content of a page? | div | main* | section | main is the primary landmark and appears once.
?? nav typically contains? | Images only | Links to major parts of the site* | CSS rules | nav holds main navigation links.
?? A single news post that could stand alone is best marked as? | section | article* | aside | article is self-contained content.

Q: What is the difference between article and section?
A: An article is self-contained and makes sense on its own, like a blog post or news item. A section is a thematic group inside a document, usually with a heading, that may not make sense on its own.
T: Semantics


---

## iframe, audio and video

Department sites often host recorded lectures, viva audio clips and a campus map. HTML5 can play media without any plugin, and exams ask about the `controls` attribute, fallback text and the `iframe` tag. Doing it well also means captions for students with hearing loss.

## Media elements

| Element | Use | Key attributes |
|---|---|---|
| `video` | Lecture recordings | `controls`, `width`, `poster`, `muted`, `preload` |
| `audio` | Pronunciation clips, podcasts | `controls` |
| `source` | Offer the same media in more than one format | `src`, `type` |
| `track` | Captions or subtitles file (.vtt) | `kind`, `src`, `srclang`, `label` |
| `iframe` | Show another page inside yours, like a map | `src`, `title`, `loading` |

## Embed a revision video with captions

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>HTML Revision</title>
</head>
<body>
  <h2>HTML revision, lecture 4</h2>
  <video controls width="320" poster="lecture4.jpg" preload="metadata">
    <source src="lecture4.webm" type="video/webm" />
    <source src="lecture4.mp4" type="video/mp4" />
    <track kind="captions" src="lecture4-en.vtt" srclang="en" label="English" default />
    <p>Your browser cannot play this video. <a href="lecture4.mp4">Download the MP4</a>.</p>
  </video>

  <h2>Pronunciation clip</h2>
  <audio controls src="viva-tips.mp3">
    <p>Your browser cannot play audio. <a href="viva-tips.mp3">Download the clip</a>.</p>
  </audio>

  <h2>How to reach the campus</h2>
  <iframe src="https://example.edu/campus-map.html" title="Map to Riverside College campus" width="320" height="200" loading="lazy"></iframe>
</body>
</html>
```

```output
Video player showing lecture4.jpg until played, with play, pause, volume and a CC button
Audio player with controls
A 320 by 200 box showing the campus map page
If a format is not supported, the browser tries the next source; if none work, the fallback text and link show
```

## How the browser picks a source

1. It reads the `source` elements from top to bottom.
2. It plays the first one whose `type` it supports.
3. If none work, it shows the fallback content inside the element.

## About autoplay

Avoid `autoplay`. A video that starts by itself surprises users, wastes mobile data and disturbs screen reader users. Browsers also block autoplay **with sound** until the user has interacted with the site. If a silent background clip really must start on its own, use `autoplay` together with `muted` (and `playsinline` for iPhones), and still give controls to pause it.

> warn: Common mistake: adding `autoplay` and expecting the lecture to start with sound. Modern browsers block it, so the video just sits there, and you lose marks for poor accessibility. Let the user press play.

> tip: Always give an `iframe` a `title`. Screen readers announce it, so the user knows what the embedded frame contains before entering it.

?? What does the controls attribute on video add? | Download only | Play, pause and volume buttons* | Subtitles always | It shows the browser's built-in player controls.
?? Text placed inside the video element is shown when? | Always as a caption | The browser cannot play the video* | Only on mobile | It is fallback content.
?? If a silent clip must start by itself, which pair do browsers allow? | autoplay and loop | autoplay and muted* | controls and poster | Browsers allow muted autoplay but block autoplay with sound.

Q: Why lazy-load images and iframes with loading="lazy"?
A: The browser delays loading them until the user scrolls near them. This saves mobile data and makes the first screen load faster, which matters for students on slow connections.
T: Media

Q: What is the track element for?
A: It links a WebVTT text file of captions or subtitles to a video. Captions help deaf and hard-of-hearing students and anyone watching in a noisy hostel corridor.
T: Media


---

## div, span and grouping

Sometimes no semantic tag fits: you just need a box to colour, or a single word to highlight. That is what `div` and `span` are for. "Block vs inline elements" is a classic two-mark question, and `class` and `id` are what CSS and JavaScript hook onto.

## Block vs inline

| | Block (`div`, `p`, `h1`, `ul`, `table`) | Inline (`span`, `a`, `strong`, `em`, `img`) |
|---|---|---|
| Starts on a new line | Yes | No, flows inside text |
| Default width | Full width of the parent | Only as wide as its content |
| Can contain | div: block and inline elements; p and h1–h6: only text and inline elements | Text and other inline elements |
| Typical use | Sections, cards, wrappers | Words or phrases inside a sentence |

## class and id

- `class` can be shared by many elements, and one element can have several: `class="notice urgent"`.
- `id` must be **unique** on the page. Use it for link targets (`#results`) and one-off hooks.

## A notice board

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Notice Board</title>
</head>
<body>
  <h1>Notice board</h1>
  <div class="notice urgent">
    <p>Semester exam on <span class="date">12 December</span> in Hall A.</p>
    <p>Reporting time: <span class="time">9:30 am</span>.</p>
  </div>
  <div class="notice" id="library">
    <p>Library closes at <span class="time">6 pm</span> this week.</p>
  </div>
  <p><a href="#library">Go to the library notice</a></p>
</body>
</html>
```

```output
Two notice blocks stacked one below the other
Dates and times look like normal text for now; CSS will colour the spans
The link scrolls to the library notice
```

Without CSS, `div` and `span` change nothing you can see. They only group content so that a rule like `.urgent { border: 2px solid red; }` can style it in the next course.

## Decision list

1. Is there a semantic tag for it (`nav`, `article`, `strong`, `time`)? Use that.
2. Is it a box around blocks, only for styling? Use `div`.
3. Is it a few words inside a sentence, only for styling? Use `span`.

> warn: Do not nest a block inside an inline element, like `<span><div>...</div></span>`. It is invalid and browsers may move things around. Also avoid "div soup": ten wrapper divs where one or a semantic tag would do.

> note: Viva tip: `div` and `span` have no meaning of their own. That is exactly why they are useful as neutral hooks, and why they should be your last choice, not your first.

?? span is? | A block container | An inline container* | A heading | span groups text inside a line.
?? The class attribute is used for? | JavaScript only | Hooks for CSS and JavaScript* | Encryption | Style sheets and scripts select elements by class.
?? How many elements may share one id on a page? | Any number | Only one* | Two | ids must be unique within a page.

Q: What is the difference between a block and an inline element?
A: A block element starts on a new line and stretches across the full width of its parent, like p or div. An inline element sits inside a line of text and is only as wide as its content, like span, a or em.
T: Layout


---

## Mini project — weekly timetable page

A class timetable page is one of the most common HTML practical files and mini projects. It brings together everything so far: skeleton, semantic landmarks, a data table with merged cells, links and a footer. In the CSS course you will style this exact page, so build it carefully.

## What the finished page needs

| Requirement | HTML used |
|---|---|
| Correct skeleton and tab title | DOCTYPE, `html lang`, `head`, `title` |
| Page banner and links | `header`, `nav`, `ul` |
| Timetable with a title | `table`, `caption`, `thead`, `tbody` |
| Header cells that screen readers understand | `th scope="col"` and `scope="row"` |
| A lunch break across all days | `rowspan` |
| Contact details | `footer` |

## The complete page

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>BCA Year 1 Timetable</title>
</head>
<body>
  <header>
    <h1>BCA Year 1, Section A</h1>
    <p>Hillside College of Computer Studies</p>
  </header>
  <nav>
    <ul>
      <li><a href="index.html">Home</a></li>
      <li><a href="syllabus.html">Syllabus</a></li>
    </ul>
  </nav>
  <main>
    <h2>Weekly timetable</h2>
    <table>
      <caption>Monday to Wednesday, Room 204</caption>
      <thead>
        <tr><th scope="col">Day</th><th scope="col">9 to 10</th><th scope="col">10 to 11</th><th scope="col">11 to 11:30</th><th scope="col">11:30 to 12:30</th></tr>
      </thead>
      <tbody>
        <tr><th scope="row">Mon</th><td>HTML lab</td><td>C programming</td><td rowspan="3">Break</td><td>Maths</td></tr>
        <tr><th scope="row">Tue</th><td>C programming</td><td>English</td><td>HTML lab</td></tr>
        <tr><th scope="row">Wed</th><td>Maths</td><td>Digital logic</td><td>Library</td></tr>
      </tbody>
    </table>
    <p>Lab sessions are in Computer Lab 2.</p>
  </main>
  <footer>
    <p>Class coordinator: Ms. Kavya Rao, room 110</p>
  </footer>
</body>
</html>
```

```output
Header with the class and college name, then Home and Syllabus links
Table with caption "Monday to Wednesday, Room 204"
Five columns; the Break cell stretches down Mon, Tue and Wed
Footer with the coordinator's name
```

## Build it step by step

1. Type the skeleton and check the tab title in the browser.
2. Add `header`, `nav` and `footer`, then `main` with the `h2`.
3. Write the header row first and count the columns: five.
4. Fill Monday with all five cells, using `rowspan="3"` on Break.
5. Tuesday and Wednesday get only **four** cells each, because Break already fills that column.
6. Open the page and check every row lines up.

> warn: The most common error here is writing five cells in the Tuesday and Wednesday rows. The last cell of each of those rows is pushed into a sixth column that does not exist. After a `rowspan`, leave that cell out of the rows below.

> note: The viewport meta tag is included so the page is readable on a phone; lesson 12 explains it. In the CSS course you will centre this table, colour the header row and stripe the rows.

?? Which tag gives the table a title that assistive technology reads? | h2 | caption* | nav | caption names the data table.
?? Which landmarks does this page use? | None | header, nav, main and footer* | Only table | Landmarks give the page a clear outline.
?? With `rowspan="3"` on Monday's Break cell, how many cells does Tuesday's row hold? | Five | Four* | Three | The Break cell already fills that column for Tuesday.

Q: What would you add before publishing this page on the internet?
A: Working links, a shared CSS file, a favicon, a meta description, alt text for any images, and a quick check in the W3C validator and on a phone.
T: Projects


---

## Meta tags, charset and viewport

Most students open college sites on a phone. Without one meta tag, your page shows up tiny and zoomed out on mobile. Other meta tags decide whether Hindi text shows correctly and what appears when someone shares your link in a class chat group.

## Common head tags

| Tag | What it does |
|---|---|
| `<meta charset="utf-8">` | Unicode text: Hindi, Tamil, the rupee sign ₹, emoji |
| `<meta name="viewport" content="width=device-width, initial-scale=1">` | Phone uses its real width instead of pretending to be a 980px desktop |
| `<meta name="description" content="...">` | One-line summary that search results may show |
| `<link rel="stylesheet" href="styles.css">` | Connects your CSS file |
| `<link rel="icon" href="favicon.png">` | Small icon in the browser tab |
| `<meta property="og:title" content="...">` | Title in link previews on social and chat apps |

## Mobile-friendly head

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Free HTML Notes | Riverside College</title>
  <meta name="description" content="Free HTML notes and practice questions for BCA and BSc students." />
  <meta property="og:title" content="Free HTML Notes" />
  <meta property="og:description" content="Notes and practice questions for first-year students." />
  <meta property="og:image" content="https://example.edu/images/notes-cover.png" />
  <link rel="icon" href="favicon.png" />
  <link rel="stylesheet" href="styles.css" />
</head>
<body>
  <h1>HTML notes</h1>
  <p>हिंदी में भी नोट्स उपलब्ध हैं। Fee for printed copy: ₹50.</p>
</body>
</html>
```

```output
Text is readable on a phone without pinching
Hindi sentence and the ₹ sign display correctly
Tab shows the favicon and the title
A shared link shows the og:title, description and image in the preview card
```

## What the viewport tag changes

1. Without it, a phone lays the page out about 980px wide, then shrinks it to fit the screen, so text looks tiny.
2. With `width=device-width`, the layout width equals the phone's own width (for example 390 CSS pixels).
3. `initial-scale=1` starts at 100% zoom.
4. Your CSS media queries in the next course only work properly once this is in place.

> warn: Do not add `maximum-scale=1` or `user-scalable=no` to stop zooming. Students with low vision need to pinch-zoom, and blocking it is an accessibility failure.

> tip: Keep the description to one honest sentence, around 150 characters. Stuffing it with keywords does not help and looks bad in search results.

?? The viewport meta tag mainly fixes? | Printer layout | Scaling on mobile screens* | SQL injection | width=device-width makes phones use their real width.
?? charset utf-8 allows? | Only English letters | Unicode text including Hindi and the ₹ sign* | Running .exe files | UTF-8 covers almost every script in use.
?? Which tags control a link's preview card in chat apps? | Open Graph og tags* | h1 tags | alt text | og:title, og:description and og:image build the preview.

Q: Why are Open Graph tags useful?
A: They control the title, description and image shown when someone shares your page link on social media or chat apps. Without them, the app guesses and the preview may look broken.
T: Meta


---

## Accessibility essentials

In any class there may be a student who is blind and uses a screen reader, one with low vision who zooms to 200%, and one who cannot use a mouse. **Accessibility** (a11y) means your page works for all of them. Exams and project reviews now mention WCAG, the Web Content Accessibility Guidelines: contrast, labels and keyboard order.

## Quick checklist

| Check | Why it matters | How |
|---|---|---|
| `lang` on `html` | Screen reader picks the right voice | `<html lang="en">` |
| Text alternatives | Blind users hear what images show | `alt` on every informative `img` |
| Labels on inputs | Field name is announced | `label for` matching `id` |
| Real buttons and links | Work with Tab, Enter and Space | `button`, `a href` |
| Logical headings | Users jump by heading | `h1` then `h2`, no skipped levels |
| Contrast | Readable in sunlight and with low vision | At least 4.5:1 for normal text (WCAG AA) |
| Visible focus | Keyboard users see where they are | Never remove the focus outline without a replacement |
| Skip link | Jump past repeated menus | First focusable element in `body` |

## Keyboard-friendly fee page

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Fee Portal</title>
</head>
<body>
  <a href="#main">Skip to content</a>
  <header>
    <nav>
      <ul>
        <li><a href="index.html">Home</a></li>
        <li><a href="results.html">Results</a></li>
        <li><a href="hostel.html">Hostel</a></li>
      </ul>
    </nav>
  </header>
  <main id="main">
    <h1>Fee portal</h1>
    <img src="fee-chart.png" alt="Bar chart: tuition Rs 30,000, hostel Rs 40,000, exam fee Rs 2,000" width="300" height="180" />
    <form action="/pay" method="post">
      <label for="roll">Roll number</label>
      <input id="roll" name="roll" type="text" autocomplete="off" required />
      <button type="submit">Pay fees</button>
    </form>
  </main>
</body>
</html>
```

```output
First Tab press focuses "Skip to content"; Enter jumps to the main area
Next Tab goes to the Roll number field, then the Pay fees button
Screen reader reads the chart's alt text and says "Roll number, edit text, required"
```

## Test it yourself in five minutes

1. Put the mouse away and press Tab through the page. Can you reach and use everything?
2. Zoom the browser to 200%. Is all text still readable without sideways scrolling?
3. Turn on your phone's built-in screen reader and listen to the page once.
4. Check that every image, field and button is announced with a sensible name.

> warn: A `div` with a click handler is not a button. It cannot be reached with Tab and does nothing on Enter unless you add `tabindex`, a role and key handlers yourself. Use a real `button` element.

> tip: The first rule of ARIA is "do not use ARIA if a native HTML element does the job". `<button>` already has the right role, focus and keyboard behaviour built in.

?? A skip link helps users to? | Improve SEO only | Bypass repeated navigation* | Download faster | It jumps straight to the main content.
?? Why use a real button instead of a div with onclick? | They are always the same | button has built-in keyboard support and role* | div is better | Native elements come with focus, Enter and Space handling.
?? Minimum WCAG AA contrast for normal body text? | 2:1 | 4.5:1* | 10:1 | Large text may use 3:1; normal text needs 4.5:1.

Q: What is ARIA used for?
A: ARIA attributes such as `aria-label` or `aria-expanded` describe a role or state when HTML alone cannot express it, for example a custom tab panel. Use native HTML elements first and add ARIA only when needed.
T: Accessibility

Q: Why must the skip link be the first focusable element?
A: Keyboard users press Tab from the top of the page. If the skip link comes after the menu, they have already tabbed through every menu link before reaching it, which defeats its purpose.
T: Accessibility


---

## Practice — 10 page-building drills

These ten drills match the kind of questions set in HTML practical exams and lab records. Try each one in VS Code first, open it in a browser, and only then read the solution. Every solution is a complete page you can save and run.

## Checklist for every drill

| Check | Look for |
|---|---|
| Skeleton | DOCTYPE, `html lang`, `meta charset`, `title` |
| Headings | Exactly one `h1`, no skipped levels |
| Nesting | Tags closed in reverse order |
| Forms | Every input has a `label` |
| Images | Meaningful `alt` |

## Problems

1. A page titled "My Portfolio" with one `h1` showing your name and a short paragraph about you. Hint: the title goes in `head`, the `h1` in `body`.
2. An ordered list of three skills you are learning, with the third skill having two sub-points. Hint: the inner list goes inside an `li`.
3. A table of two friends with columns Name and City, plus a caption. Hint: use `th scope="col"`.
4. A link that opens the syllabus PDF in a new tab safely. Hint: `target="_blank"` with `rel="noopener"`.
5. An image of the college gate with meaningful `alt` text and fixed width and height. Hint: describe what a visitor would learn from the photo.
6. A contact form with email, message and a submit button (no backend needed). Hint: `textarea` for multiple lines.
7. A quote from your principal marked with `blockquote`, with the speaker's name in a `figcaption`, both wrapped in a `figure`. Hint: `cite` names a work, so use plain text for the person.
8. A page with two `section` elements: About and Projects, each with its own `h2`. Hint: sections need headings.
9. A Hindi page: `lang="hi"`, utf-8, and one Hindi sentence. Hint: `lang` goes on the `html` element.
10. Viva: explain void elements and give three examples in a page. Hint: void elements never have a closing tag.

> warn: The most common mistake in practicals is forgetting `meta charset` and `lang`. The page may still open, but examiners check the skeleton first.

> tip: Before you show the examiner, press Tab through the page and paste the code into the W3C validator if you have internet. Fix every error it lists.

?? Why add rel="noopener" with target="_blank"? | None | Older browsers let the new page access window.opener* | Slower | Modern browsers imply noopener, but adding it protects older ones.
?? textarea vs input type text? | They are the same | textarea is for multiple lines* | textarea is deprecated | Long messages need textarea.
?? Which of these is a void element? | p | br* | li | br has no content and no closing tag.

Q: What is the difference between HTML validation and browser rendering?
A: Validation checks your markup against the HTML rules. Browsers silently repair broken markup (and use quirks mode if the DOCTYPE is missing), so a page can look fine yet be invalid — validate before deploy.
T: Practice

## Solutions

**1. Portfolio page.** The tab text comes from `title`; the visible name comes from the one `h1`.

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>My Portfolio</title>
</head>
<body>
  <h1>Asha Kulkarni</h1>
  <p>First-year BCA student at Riverside College. I enjoy web design and cricket.</p>
</body>
</html>
```

```output
Tab: My Portfolio
Heading: Asha Kulkarni, followed by one paragraph
```

**2. Nested ordered list.** The sub-list sits inside the third `li`, before its closing tag.

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>My Skills</title>
</head>
<body>
  <h1>Skills I am learning</h1>
  <ol>
    <li>HTML</li>
    <li>CSS</li>
    <li>C programming
      <ul>
        <li>Loops</li>
        <li>Arrays</li>
      </ul>
    </li>
  </ol>
</body>
</html>
```

```output
1. HTML  2. CSS  3. C programming, with two bullets under it: Loops, Arrays
```

**3. Friends table.** Caption first, then a header row, then one row per friend.

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Friends</title>
</head>
<body>
  <h1>My friends</h1>
  <table>
    <caption>Friends and their home cities</caption>
    <tr><th scope="col">Name</th><th scope="col">City</th></tr>
    <tr><td>Ravi</td><td>Bhopal</td></tr>
    <tr><td>Meera</td><td>Kochi</td></tr>
  </table>
</body>
</html>
```

```output
Caption, then a two-column table: Ravi Bhopal, Meera Kochi
```

**4. Safe new-tab link.** `noopener` stops the new page from controlling yours through `window.opener`. Telling the user it opens a new tab is good accessibility.

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Syllabus</title>
</head>
<body>
  <h1>BCA syllabus</h1>
  <p><a href="https://example.edu/bca-syllabus.pdf" target="_blank" rel="noopener">Open syllabus PDF (opens in a new tab)</a></p>
</body>
</html>
```

```output
Link text shown; clicking opens the PDF in a new tab
```

**5. Image with alt.** The alt describes what the photo tells a visitor, not "image" or the file name.

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Campus</title>
</head>
<body>
  <h1>Our campus</h1>
  <img src="gate.jpg" alt="Main gate of Riverside College with the college name in blue letters" width="400" height="250" />
</body>
</html>
```

```output
The gate photo, or the alt sentence if gate.jpg is missing
```

**6. Contact form.** Each control has a label; `type="email"` gives a basic format check.

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Contact</title>
</head>
<body>
  <h1>Contact me</h1>
  <form action="#" method="post">
    <p>
      <label for="email">Email</label>
      <input id="email" name="email" type="email" required />
    </p>
    <p>
      <label for="msg">Message</label>
      <textarea id="msg" name="msg" rows="4" required></textarea>
    </p>
    <button type="submit">Send</button>
  </form>
</body>
</html>
```

```output
Email field, a four-line message box and a Send button
Empty fields or a bad email are blocked by the browser
```

**7. Quote.** The `figcaption` outside the `blockquote`, inside a `figure`, holds who said it (the standard keeps attribution outside the quote).

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Principal's Message</title>
</head>
<body>
  <h1>Message from the principal</h1>
  <figure>
    <blockquote>
      <p>Practise a little every day and the exam will feel easy.</p>
    </blockquote>
    <figcaption>Dr. S. Menon, Principal, Riverside College</figcaption>
  </figure>
</body>
</html>
```

```output
Indented quote with the principal's name below it
```

**8. Two sections.** Each section has an `h2`, so the outline is h1, h2, h2.

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Asha Kulkarni</title>
</head>
<body>
  <h1>Asha Kulkarni</h1>
  <section>
    <h2>About</h2>
    <p>BCA student who likes building small websites.</p>
  </section>
  <section>
    <h2>Projects</h2>
    <p>Class timetable page and a canteen menu page.</p>
  </section>
</body>
</html>
```

```output
Main heading, then About and Projects, each with one paragraph
```

**9. Hindi page.** `lang="hi"` sets the language; utf-8 lets the Devanagari text display.

```html
<!DOCTYPE html>
<html lang="hi">
<head>
  <meta charset="utf-8" />
  <title>मेरा परिचय</title>
</head>
<body>
  <h1>मेरा परिचय</h1>
  <p>मैं रिवरसाइड कॉलेज में बीसीए की छात्रा हूँ।</p>
</body>
</html>
```

```output
Hindi heading and sentence shown correctly; screen readers use a Hindi voice
```

**10. Void elements.** A void element has no content, so it has no closing tag. Examples: `br`, `hr`, `img`, `input`, `meta`, `link`. In HTML5 the trailing slash, as in `<br />`, is optional.

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Void Elements</title>
</head>
<body>
  <h1>Void elements</h1>
  <p>Room 12<br />Admin block</p>
  <hr />
  <img src="tick.png" alt="Green tick" width="20" height="20" />
  <label for="roll">Roll number</label>
  <input id="roll" name="roll" type="text" />
</body>
</html>
```

```output
Address on two lines, a horizontal rule, a small image and a labelled text box
```


# TAB 4 — CSS (`css`)

**Colour, layout, flexbox, grid and responsive pages that pair with your HTML**

## Module map

### Part 1: Start here

- Start here — CSS paints the page — `css-start-here` (`010-start-here.md`)
- Selectors — who gets the style — `css-selectors` (`020-selectors.md`)

### Part 2: Core styling

- Colour and typography — `css-typography-colors` (`030-typography-colors.md`)
- The box model — `css-box-model` (`040-box-model.md`)
- Style lists and tables — `css-lists-tables` (`050-lists-tables.md`)
- display — block, inline, flex — `css-display` (`060-display.md`)
- Backgrounds and borders — `css-backgrounds` (`070-backgrounds.md`)

### Part 3: Layout

- Flexbox layout — `css-flexbox` (`080-flexbox.md`)
- CSS Grid basics — `css-grid` (`090-grid.md`)
- position and z-index — `css-position` (`100-position.md`)
- px, rem, em, and % — `css-units` (`110-units.md`)
- Pseudo-classes and pseudo-elements — `css-pseudo-classes` (`120-pseudo.md`)
- Mini project — style the HTML timetable — `css-mini-timetable` (`130-mini-timetable.md`)
- Responsive design with media queries — `css-media-queries` (`140-media-queries.md`)

### Part 4: Advanced CSS

- Transitions and simple motion — `css-transitions` (`150-transitions.md`)
- CSS variables (custom properties) — `css-custom-properties` (`160-variables.md`)
- Specificity and the cascade — `css-specificity-cascade` (`170-specificity.md`)
- Practice — 10 styling drills — `css-practice-problems` (`180-practice.md`)

## Lessons


---

## Start here — CSS paints the page

A plain HTML page looks like a typed exam answer: black text, blue links, no layout. CSS turns it into the college site you actually want to use. Web designing practicals almost always ask you to "style the page using an external stylesheet", and the word "cascading" is a favourite viva question.

**CSS** (Cascading Style Sheets) controls **how** HTML looks: colours, fonts, spacing and layout. HTML is the skeleton; CSS is the skin and furniture.

## Anatomy of a rule

```
selector { property: value; }
h1       { color: navy;     }
```

- The **selector** picks which elements to style.
- Each **declaration** is a property and a value, ending with a semicolon.
- Declarations sit inside curly braces `{ }`.

## Three ways to add CSS

| Method | Where it goes | When to use |
|---|---|---|
| External file | `<link rel="stylesheet" href="styles.css">` in `head` | Real projects; one file styles every page |
| Internal | `<style>` element in `head` | Single-page demos |
| Inline | `style=""` attribute on one tag | Quick test only |

## Page and stylesheet together

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Canteen Menu</title>
  <link rel="stylesheet" href="styles.css" />
</head>
<body>
  <h1>Sunrise College Canteen</h1>
  <p>Masala dosa: Rs 40</p>
  <p>Veg thali: Rs 70</p>
</body>
</html>
```

```css
body {
  font-family: system-ui, sans-serif;
  line-height: 1.5;
  color: #1a1a1a;
  margin: 2rem;
}

h1 {
  color: #b45309;
}
```

```output
Page uses the system font with comfortable line spacing and a 2rem margin
Heading in dark orange; menu lines in near-black text
```

Save the CSS as `styles.css` in the same folder as the HTML file. Refresh the browser after each change.

## How the browser applies it

1. It reads the HTML and finds the `link` tag.
2. It downloads `styles.css`.
3. For every element, it collects all rules whose selector matches.
4. If two rules set the same property, the cascade picks a winner (more in the specificity lesson).

> warn: A missing semicolon breaks the next declaration too. `color: red background: yellow;` is read as one invalid value, so neither property applies. End every declaration with `;`.

> tip: If a style does not show, check the `href` path first, then open the browser's DevTools (F12) and look at the Styles panel to see which rules matched.

?? CSS mainly controls? | Database | Presentation* | Server routing | CSS handles look and layout.
?? Best practice for a site with many pages? | Inline styles only | One external stylesheet* | A style attribute on every word | One CSS file is reused by every page.
?? In `h1 { color: navy; }`, what is `color`? | Selector | Property* | Value | color is the property; navy is its value.

Q: What does "cascading" mean in CSS?
A: Styles can come from the browser's defaults, your stylesheets and inline styles. When several rules set the same property on an element, the cascade decides the winner using origin and importance, specificity, and finally source order.
T: Start here


---

## Selectors — who gets the style

Every CSS rule begins with a selector, and most "my style is not working" problems in the lab are really selector problems. Examiners like to ask the difference between a class and an id, and between `nav a` and `nav > a`.

## Selector types

| Selector | Example | Matches |
|---|---|---|
| Type | `p` | Every `p` element |
| Class | `.notice` | Elements with `class="notice"` |
| Id | `#header` | The one element with `id="header"` |
| Descendant | `nav a` | Any `a` inside `nav`, at any depth |
| Child | `nav > ul` | `ul` that is a direct child of `nav` |
| Group | `h1, h2` | Both h1 and h2 |
| Attribute | `input[type="email"]` | Email inputs only |
| Combined | `p.notice` | A `p` that also has class notice |
| Universal | `*` | Every element (use sparingly) |

## Notice board markup

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Notices</title>
  <link rel="stylesheet" href="notices.css" />
</head>
<body>
  <h1 id="page-title">Exam notices</h1>
  <p class="notice">Hall tickets: collect from <strong>Room 12</strong>.</p>
  <p class="notice urgent">Practical exam moved to <strong>Friday</strong>.</p>
  <p>General information for all years.</p>
</body>
</html>
```

## Styling it

```css
#page-title {
  text-align: center;
}

.notice {
  background: #fff3cd;
  padding: 0.75rem;
  border-radius: 8px;
}

.notice strong {
  color: #b45309;
}

.notice.urgent {
  border-left: 6px solid #c92a2a;
}
```

```output
Centred heading
Both notices in yellow-tint boxes with rounded corners; bold words in amber-brown
Only the urgent notice gets a red bar on its left
The last paragraph stays plain
```

Note the difference: `.notice.urgent` (no space) means one element with **both** classes; `.notice .urgent` (with a space) means an `.urgent` element **inside** a `.notice`.

> warn: Do not style everything with ids. An id can be used only once per page, and its high specificity makes it hard to override later. Use classes for anything reusable.

> tip: Class names are case-sensitive. `.Notice` will not match `class="notice"`. Use lowercase names with hyphens, like `fee-card`.

?? `.notice` selects? | The element with id notice | Elements with class notice* | All strong elements | A leading dot means class.
?? Which selector has higher specificity? | .notice | #main* | p | Id beats class, and class beats element.
?? `.notice.urgent` with no space matches? | An urgent element inside a notice | One element with both classes* | Any notice | Joined selectors must all match the same element.

Q: What is the difference between the descendant selector `nav a` and the child selector `nav > a`?
A: `nav a` matches every link anywhere inside nav, even inside a ul and li. `nav > a` matches only links that are direct children of nav, so a link inside nav > ul > li is not matched.
T: Selectors


---

## Colour and typography

Students read long notes pages on small phone screens, often in bright sunlight. Good font size, line height and contrast make the difference between notes you can study from and notes you skip. Colour formats like hex and rgb are common one-mark questions.

## Colour formats

| Format | Example | Notes |
|---|---|---|
| Name | `teal` | 140+ named colours |
| Hex | `#0b7285` | Red, green, blue pairs in base 16 |
| Short hex | `#0bf` | Same as `#00bbff`; each digit is doubled |
| rgb | `rgb(11 114 133)` | 0 to 255 per channel |
| rgb with alpha | `rgb(0 0 0 / 0.5)` | Last value is opacity, 0 to 1 |
| hsl | `hsl(190 85% 28%)` | Hue angle, saturation, lightness |

## Typography properties

| Property | Example | Effect |
|---|---|---|
| `font-family` | `Georgia, serif` | List of fonts; last is a generic fallback |
| `font-size` | `1.125rem` | Text size |
| `font-weight` | `700` | 400 is normal, 700 is bold |
| `line-height` | `1.6` | Space between lines (no unit = times the font size) |
| `text-align` | `center` | Left, right, center, justify |
| `text-transform` | `uppercase` | Change letter case |

## Marks card styles

```css
body {
  font-family: system-ui, "Segoe UI", Roboto, sans-serif;
  font-size: 1rem;
  line-height: 1.6;
  color: #212529;
}

h1 {
  color: #0b7285;
  font-size: 1.75rem;
  font-weight: 800;
  letter-spacing: -0.02em;
}

p.subtitle {
  color: #495057;
  font-style: italic;
}

.grade-a {
  color: hsl(140 60% 30%);
  font-weight: 700;
}
```

```output
Body text 16px with comfortable 1.6 line spacing
Teal, extra-bold 28px heading
Grey italic subtitle; "A" grades in dark green bold
```

At the default 16px root size, `1.75rem` is 16 times 1.75 = 28px.

> warn: Light grey text on white looks stylish but often fails WCAG contrast. Normal text needs a contrast ratio of at least 4.5:1 against its background; check with the contrast tool in your browser's DevTools.

> note: Always end `font-family` with a generic family like `sans-serif` or `serif`. If none of the named fonts are installed on a student's phone, the browser still picks something sensible.

?? rem is relative to? | Parent element | Root html font size* | Viewport width | rem scales with the root font size.
?? Which property makes text bold? | font-style | font-weight* | text-align | weight 400 is normal and 700 is bold.
?? `#0bf` is short for? | #000bff | #00bbff* | #0b0b0f | Each digit of a three-digit hex is doubled.

Q: Why not use only px for all font sizes?
A: If a student increases the default font size in browser settings, sizes in rem grow with it, while fixed px sizes stay small. rem respects the user's choice, which helps students with low vision.
T: Typography


---

## The box model

"Explain the CSS box model with a diagram" appears in almost every web designing exam. It is also why your two "50% wide" boxes refuse to sit side by side in the lab. Once you can do the width arithmetic in your head, layout stops being guesswork.

## Four layers of every box

```
┌ margin ───────────────────┐
│ ┌ border ───────────────┐ │
│ │ ┌ padding ──────────┐ │ │
│ │ │     content       │ │ │
│ │ └───────────────────┘ │ │
│ └───────────────────────┘ │
└───────────────────────────┘
```

| Layer | What it is | Has background colour? |
|---|---|---|
| Content | Text or image | Yes |
| Padding | Space inside the border | Yes, same as content |
| Border | Line around the padding | Its own colour |
| Margin | Space outside, pushing other boxes away | No, always transparent |

## Worked example: how wide is the card?

Settings: `width: 280px`, `padding: 16px`, `border: 2px`.

| box-sizing | Content width | Total width on screen |
|---|---|---|
| `content-box` (default) | 280px | 280 + 16 + 16 + 2 + 2 = 316px |
| `border-box` | 280 − 32 − 4 = 244px | 280px |

With the default, padding and border are **added** to the width. With `border-box`, they are taken **from inside** it.

## Fee card styles

```css
*,
*::before,
*::after {
  box-sizing: border-box;
}

.card {
  width: 280px;
  padding: 16px;
  border: 2px solid #dee2e6;
  margin: 12px auto;
  background: #f8f9fa;
}

.card h2 {
  margin: 0 0 8px;
}
```

```output
Every element uses border-box sizing
The card is exactly 280px wide on screen, centred, with a grey border
Its heading has no top margin and 8px below it
```

## Shorthand order

Margin and padding shorthands go **clockwise from the top**: top, right, bottom, left.

- `margin: 10px;` all four sides.
- `margin: 10px 20px;` top and bottom 10, left and right 20.
- `margin: 0 0 8px;` top 0, left and right 0, bottom 8.
- `margin: 1px 2px 3px 4px;` top 1, right 2, bottom 3, left 4.

> warn: Exam trick question: with the default `content-box`, `width: 280px` plus padding and border gives a box wider than 280px. Two "50%" boxes with padding then overflow and wrap onto a new line. Set `box-sizing: border-box` to avoid it.

> note: Vertical margins between two stacked blocks **collapse**: a 20px bottom margin above a 30px top margin leaves a 30px gap, not 50px. Horizontal margins never collapse.

?? With border-box, a width of 280px includes? | Only content | Content, padding and border* | Margin too | Margin is always outside the width.
?? What does `margin: 12px auto` do to a block with a set width? | Left aligns it | Centres it horizontally* | Hides it | Equal auto margins on left and right centre the block.
?? content-box, width 200px, padding 10px, border 1px: total width? | 200px | 222px* | 211px | 200 + 10 + 10 + 1 + 1 = 222px.

Q: What are collapsing margins?
A: When two vertical margins of block elements touch, they merge into one margin equal to the larger of the two (for positive values). So 20px and 30px give a 30px gap. Horizontal margins do not collapse.
T: Box model


---

## Style lists and tables

A raw HTML marks table has double borders and cramped cells; nobody wants to read it. Practical exams often ask you to "style the result table with borders, padding and alternate row colours". Lists need styling too, from custom bullets to clean menus.

## Useful properties

| Property | Applies to | Example |
|---|---|---|
| `border-collapse: collapse` | table | One shared line between cells |
| `border-spacing: 4px` | table (separate mode) | Gap between cell borders |
| `padding` | th, td | Breathing room inside cells |
| `text-align: right` | td | Line up numbers |
| `:nth-child(even)` | tr | Zebra stripes |
| `list-style-type` | ul, ol | disc, circle, square, decimal, lower-roman |
| `list-style: none` | ul | Remove markers |

## Marks table

```css
table {
  border-collapse: collapse;
  width: 100%;
  max-width: 360px;
}

caption {
  font-weight: 700;
  margin-bottom: 0.5rem;
}

th,
td {
  border: 1px solid #ced4da;
  padding: 8px 12px;
  text-align: left;
}

th {
  background: #e7f5ff;
}

td.marks {
  text-align: right;
}

tbody tr:nth-child(even) {
  background: #f8f9fa;
}
```

```output
Single grey grid lines; full width up to 360px; bold caption
Light blue header row; marks column right-aligned
Every second body row lightly shaded
```

Right-aligning numbers makes 9, 42 and 100 line up by their last digit, so totals are easy to compare.

## Styled lists

```css
ol.steps {
  list-style-type: lower-roman;
  padding-left: 1.5rem;
}

ul.checklist {
  list-style: none;
  padding-left: 0;
}

ul.checklist li::before {
  content: "✓ ";
  color: #2b8a3e;
}
```

```output
Lab steps numbered i, ii, iii
Checklist items with a green tick instead of a bullet
```

> warn: Without `border-collapse: collapse`, putting a border on both `table` and each cell gives double lines with gaps. That is the most common "my table looks ugly" mistake.

> tip: If the header row is not inside a `thead`, the browser puts it in the same `tbody` as the data rows, and it counts as row 1 for `nth-child`. Put header rows in `thead` and stripe `tbody tr`, so the stripes start with the first data row.

?? What does `border-collapse: collapse` do? | Doubles the borders | Merges cell borders into single lines* | Rounds the cells | Adjacent borders share one line.
?? Which selector shades every second row? | tr:first-child | tr:nth-child(even)* | tr:last-child | nth-child(even) matches rows 2, 4, 6 and so on.
?? list-style: none on a ul removes? | The items | The bullet markers* | The text colour | Items stay, markers go.

Q: How does zebra-striping help?
A: Alternating row backgrounds guide the eye along a wide row, so a student scanning a long marks sheet does not slip to the wrong line. Use `tbody tr:nth-child(even)` with a very light colour.
T: Tables


---

## display — block, inline, flex

Why does `width` do nothing on a link? Why do your menu items stack instead of sitting in a row? The answer is the `display` property. It decides how an element takes up space, and it is the switch that turns on flexbox and grid later in this course.

## The main display values

| Value | New line? | width and height? | Typical elements |
|---|---|---|---|
| `block` | Yes | Yes | div, p, h1, ul |
| `inline` | No | Ignored | span, a, strong |
| `inline-block` | No | Yes | Buttons, badges |
| `none` | Removed from layout | Not applicable | Hidden menus |
| `flex` | Yes (container) | Yes | Toolbars, nav bars |
| `grid` | Yes (container) | Yes | Card layouts |

## Horizontal navigation bar

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>College Nav</title>
  <link rel="stylesheet" href="nav.css" />
</head>
<body>
  <nav>
    <ul>
      <li><a href="index.html">Home</a></li>
      <li><a href="fees.html">Fees</a></li>
      <li><a href="results.html">Results</a></li>
    </ul>
  </nav>
  <p>Hostel fee: <span class="badge">Due 15 July</span></p>
</body>
</html>
```

```css
nav ul {
  list-style: none;
  padding: 0;
  margin: 0;
  display: flex;
  gap: 1rem;
}

nav a {
  display: block;
  padding: 0.5rem 0.75rem;
  text-decoration: none;
  color: #1864ab;
}

.badge {
  display: inline-block;
  padding: 0.125rem 0.5rem;
  background: #ffe8cc;
  border-radius: 4px;
}
```

```output
Home, Fees and Results in one row with a gap, no bullets
Each link has a padded clickable area
The badge sits inside the sentence but keeps its padding and rounded box
```

Making each `a` a block means the whole padded area is clickable, which is easier to tap on a phone.

## Hiding things

| Rule | Takes space? | Read by screen readers? |
|---|---|---|
| `display: none` | No | No |
| `visibility: hidden` | Yes, an empty gap stays | No |
| `opacity: 0` | Yes | Yes, still there |

> warn: Setting `width` or `height` on a plain inline element like `span` or `a` does nothing, and vertical padding overlaps nearby lines. Change it to `inline-block` or `block` first.

> note: `display: flex` affects the **children** of the element, not the element itself. Put it on the `ul`, and the `li` items line up in a row.

?? display: flex on a ul makes its items? | A vertical stack only | A row, with gap support* | A table | The default flex direction is row.
?? Which value hides an element and removes its space? | visibility: hidden | display: none* | opacity: 0 | The other two keep the space.
?? To give a span a width and still keep it in the line of text, use? | display: inline | display: inline-block* | display: none | inline-block flows inline but accepts width and height.

Q: Give a use case for inline-block.
A: Small buttons or badges that sit side by side within a line of text but still need their own padding, width and height, such as a "New" tag next to a notice title.
T: Display


---

## Backgrounds and borders

Fest posters, notice cards and profile photos all rely on backgrounds, borders and shadows. A well-styled card can lift a mini project from "works" to "looks finished", which is where the extra marks are. But colourful backgrounds are also where most contrast mistakes happen.

## Background and border properties

| Property | Example | What it does |
|---|---|---|
| `background-color` | `#fff9db` | Solid fill |
| `background-image` | `url("campus.jpg")` | Picture behind the content |
| `background-size` | `cover` | Scale image to fill the box (may crop) |
| `background-position` | `center` | Which part of the image stays in view |
| `background-repeat` | `no-repeat` | Stop tiling |
| `linear-gradient()` | `linear-gradient(135deg, #5f3dc4, #7950f2)` | Smooth colour blend |
| `border` | `2px dashed #adb5bd` | Width, style, colour |
| `border-radius` | `12px` or `50%` | Round corners; 50% on a square makes a circle |
| `box-shadow` | `0 8px 24px rgb(0 0 0 / 0.15)` | x, y, blur, colour |

## Fest banner and profile photo

```css
.hero {
  background-color: #5f3dc4;
  background-image: linear-gradient(135deg, #5f3dc4, #7950f2);
  color: #fff;
  padding: 2rem;
  border-radius: 12px;
  box-shadow: 0 8px 24px rgb(0 0 0 / 0.15);
}

.campus {
  min-height: 200px;
  background-color: #495057;
  background-image: url("campus.jpg");
  background-size: cover;
  background-position: center;
  background-repeat: no-repeat;
}

.avatar {
  width: 96px;
  height: 96px;
  border-radius: 50%;
  border: 3px solid #fab005;
  object-fit: cover;
}
```

```output
Purple gradient banner with white text, rounded corners and a soft shadow
Campus photo filling a 200px-tall strip, centred, not repeated
Square profile image shown as a circle with a gold ring
```

## Why the fallback colour?

Both `.hero` and `.campus` set `background-color` as well as an image. If the image fails to load on a slow hostel Wi-Fi, the white text still sits on a dark colour and stays readable.

## Reading the box-shadow

`0 8px 24px rgb(0 0 0 / 0.15)` means:

1. 0 horizontal offset.
2. 8px downward offset.
3. 24px blur, so the edge is soft.
4. Black at 15% opacity.

> warn: White text on a light yellow or a busy photo fails accessibility. WCAG AA needs at least 4.5:1 contrast for normal text. Add a dark fallback colour or a dark gradient overlay behind text on images.

> tip: Keep shadows subtle and use one style across the site. Five different heavy shadows make a page look messy, and examiners notice consistency.

?? border-radius: 50% on a square image gives? | Square corners | A circle* | An oval always | Half the width on each corner makes a circle.
?? background-size: cover does what? | Tiles the image | Scales it to fill the box, cropping if needed* | Shows it at original size | contain would fit it without cropping.
?? Why set a background-color along with a background image? | It is required | Fallback if the image fails to load* | It makes the image sharper | Text stays readable on the fallback colour.

Q: What is the difference between opacity and an rgb colour with alpha?
A: opacity fades the whole element, including its text and children. An alpha colour like `rgb(0 0 0 / 0.5)` makes only that background or border colour see-through, while the text stays fully opaque.
T: Backgrounds


---

## Flexbox layout

Centring a login box, spacing out a navigation bar, or putting a fee amount at the far right of a row used to need ugly tricks. Flexbox does it in three lines. It is the layout tool you will use most, and "justify-content vs align-items" is a standard viva question.

## Two axes

- The **main axis** runs along `flex-direction` (a row, left to right, by default).
- The **cross axis** runs across it (top to bottom for a row).
- `justify-content` aligns items on the **main** axis; `align-items` on the **cross** axis.

| Container property | Common values | Effect |
|---|---|---|
| `display` | `flex` | Turns on flexbox for the children |
| `flex-direction` | `row`, `column` | Direction of the main axis |
| `justify-content` | `flex-start`, `center`, `space-between` | Spread along the main axis |
| `align-items` | `stretch`, `center`, `flex-start` | Position across the axis |
| `flex-wrap` | `nowrap`, `wrap` | Allow items onto new lines |
| `gap` | `1rem` | Space between items |

| Item property | Example | Effect |
|---|---|---|
| `flex` | `1` | Grow to share the free space |
| `flex-shrink` | `0` | Do not shrink below its size |
| `order` | `-1` | Change visual order (not reading order) |

## Centre a login card

```css
.page {
  min-height: 100vh;
  display: flex;
  justify-content: center;
  align-items: center;
  background: #f1f3f5;
}

.login {
  width: 320px;
  padding: 1.5rem;
  background: #fff;
  border-radius: 8px;
}
```

```output
Card centred horizontally and vertically on a full-height grey page
```

## A fee row with the amount pushed right

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Fee Summary</title>
  <link rel="stylesheet" href="fees.css" />
</head>
<body>
  <ul class="fees">
    <li class="fee-row"><span>Tuition</span><span>Rs 30,000</span></li>
    <li class="fee-row"><span>Hostel</span><span>Rs 40,000</span></li>
    <li class="fee-row total"><span>Total</span><span>Rs 70,000</span></li>
  </ul>
</body>
</html>
```

```css
.fees {
  list-style: none;
  padding: 0;
  max-width: 320px;
}

.fee-row {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 0.5rem 0;
  border-bottom: 1px solid #dee2e6;
}

.fee-row.total {
  font-weight: 700;
}
```

```output
Each row: label on the left, amount on the far right
Rows separated by thin lines; Total row in bold (30,000 + 40,000 = 70,000)
```

`space-between` puts the first item at the start, the last at the end, and shares the leftover space between them.

> warn: `align-items: center` only centres vertically if the container is taller than its items. On `.page`, that is why `min-height: 100vh` is there; without a height, there is nothing to centre within.

> tip: Use `gap` instead of margins on each item. It only adds space **between** items, so there is no extra space after the last one to remove.

?? With the default row direction, justify-content: center centres items? | Vertically | Horizontally* | Both ways | It works on the main axis, which is horizontal for a row.
?? min-height: 100vh means? | 100 pixels | At least the full viewport height* | Font height | 1vh is 1% of the viewport height.
?? Which value places the first and last items at the two ends? | center | space-between* | stretch | Leftover space goes between the items.

Q: When should you prefer grid over flex?
A: Use grid for two-dimensional layouts where rows and columns must line up together, like a gallery or a page with header, sidebar and main. Use flex for one-dimensional rows or columns such as toolbars, nav bars or centring a single box.
T: Flexbox


---

## CSS Grid basics

Subject cards on a dashboard, a photo gallery from the college fest, or a page with header, sidebar and footer: these are rows **and** columns at once. CSS Grid builds them without floats or tables. Exam papers now ask about `fr` units and `grid-template-areas`.

## Grid vocabulary

| Term | Meaning |
|---|---|
| Grid container | The parent with `display: grid` |
| Grid item | Each direct child |
| Track | One row or one column |
| `fr` | A fraction of the leftover space |
| `repeat(3, 1fr)` | Three equal columns |
| `minmax(200px, 1fr)` | At least 200px, otherwise share space |
| `gap` | Space between rows and columns |
| `grid-column: span 2` | Item covers two columns |

## Three-column subject cards

```css
.subjects {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 1rem;
}

.subject {
  padding: 1rem;
  background: #e7f5ff;
  border-radius: 8px;
}

.subject.project {
  grid-column: span 2;
}
```

```output
Cards in three equal columns with 1rem gaps
The project card stretches across two columns
```

## Working out 1fr

Container 960px wide, three columns, two gaps of 16px:

1. Gaps use 2 × 16 = 32px.
2. Free space is 960 − 32 = 928px.
3. Each `1fr` column is 928 ÷ 3 ≈ 309.3px.

With `grid-template-columns: 2fr 1fr` instead, one gap of 16px leaves 944px; the columns are about 629.3px and 314.7px.

## Page layout with named areas

```css
.layout {
  display: grid;
  grid-template-columns: 220px 1fr;
  grid-template-areas:
    "header header"
    "sidebar main"
    "footer footer";
  gap: 1rem;
}

.layout header {
  grid-area: header;
}

.layout aside {
  grid-area: sidebar;
}

.layout main {
  grid-area: main;
}

.layout footer {
  grid-area: footer;
}
```

```output
Header across the top, 220px sidebar on the left, main content filling the rest, footer across the bottom
```

The area map reads like a picture of the page, which makes it easy to change later.

> warn: Three fixed columns squeeze each card to about 100px on a 375px phone. Either add a media query (later in this course) or use `repeat(auto-fit, minmax(200px, 1fr))`, which drops to fewer columns automatically.

> tip: Each row of `grid-template-areas` must have the same number of names, and every area must be a rectangle. An L-shaped area makes the whole rule invalid and the layout silently ignored.

?? 1fr in grid-template-columns means? | One pixel | One fraction of the free space* | One row | fr shares leftover space after fixed sizes and gaps.
?? gap in a grid sets? | Border width | Space between rows and columns* | Font size | It replaces margins between cells.
?? grid-column: span 2 makes an item? | Two rows tall | Cover two columns* | Twice as bold | span counts tracks along that axis.

Q: What is grid-template-areas used for?
A: It names regions of the layout, like header, sidebar and main, in a text map. Items are then placed with grid-area, so the page structure is readable at a glance and easy to rearrange in a media query.
T: Grid


---

## position and z-index

A "New" badge on the corner of a notice card, a header that stays visible while you scroll the timetable, a chat button fixed at the bottom of the screen: all of these use `position`. Exams ask you to compare the five values, especially fixed vs absolute.

## The five position values

| Value | In normal flow? | Offsets (`top`, `left`...) measured from | Example |
|---|---|---|---|
| `static` (default) | Yes | Offsets ignored | Normal paragraphs |
| `relative` | Yes, space kept | Its own normal spot | Small nudge; anchor for children |
| `absolute` | No | Nearest positioned ancestor | Badge on a card corner |
| `fixed` | No | The viewport | Help button on screen |
| `sticky` | Yes, always (space kept) | Scroll container, once `top` is reached | Table header while scrolling |

"Positioned" means any value other than `static`.

## Badge on a notice card

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Notices</title>
  <link rel="stylesheet" href="position.css" />
</head>
<body>
  <article class="card">
    <span class="badge">New</span>
    <h2>Library timings changed</h2>
    <p>Open 8 am to 8 pm during exams.</p>
  </article>
  <a class="help" href="help.html">Help</a>
</body>
</html>
```

```css
.card {
  position: relative;
  padding: 1rem;
  border: 1px solid #dee2e6;
  border-radius: 8px;
}

.badge {
  position: absolute;
  top: -10px;
  right: 12px;
  padding: 2px 8px;
  background: #e03131;
  color: #fff;
  border-radius: 999px;
}

.help {
  position: fixed;
  right: 1rem;
  bottom: 1rem;
  z-index: 10;
  padding: 0.75rem 1rem;
  background: #1971c2;
  color: #fff;
  border-radius: 999px;
}

h2.section {
  position: sticky;
  top: 0;
  background: #fff;
}
```

```output
Red "New" pill sitting on the top-right edge of the card
Blue Help button stays at the bottom-right corner while the page scrolls
(The h2.section rule makes section headings stick on a longer page; this short page has none.)
```

## How the badge finds its place

1. `.badge` is absolute, so it leaves the normal flow.
2. The browser looks up the tree for the nearest positioned ancestor.
3. `.card` is `position: relative`, so offsets are measured from the card.
4. Without that, the badge would be measured from the page and fly to the top-right of the whole screen.

> warn: `position: sticky` silently fails if you forget `top` (or another offset), or if an ancestor has `overflow: hidden`. Check both before blaming the browser.

> note: `z-index` only works on positioned elements (and flex or grid items). A higher value paints on top, but only within the same stacking context. Keep a small scale, like 1 for sticky headers, 10 for floating buttons, 100 for modals.

?? position: sticky needs? | position fixed as well | An offset such as top: 0* | A float | The offset is the threshold where it starts to stick.
?? z-index controls? | Font size | Stacking order* | Width | Higher values paint on top within the same stacking context.
?? An absolute element is positioned relative to? | The body always | Its nearest positioned ancestor* | The previous sibling | If none exists, it uses the initial containing block.

Q: What is the difference between fixed and absolute?
A: fixed is measured from the viewport, so it stays in the same spot on screen while the page scrolls. absolute is measured from the nearest positioned ancestor, so it scrolls along with that ancestor.
T: Position


---

## px, rem, em, and %

The same notes page is opened on a 5-inch phone, a hostel laptop and a projector in the seminar hall. Units decide whether your sizes adapt or break. "rem vs em" is a common question, and many students get the arithmetic wrong in exams.

## Unit cheat sheet

| Unit | Relative to | Example at default settings |
|---|---|---|
| `px` | Fixed CSS pixel | `16px` is always 16px |
| `rem` | Root (`html`) font size | `1.5rem` = 24px when the root is 16px |
| `em` | For `font-size`: the parent's font size. For other properties: the element's own font size | `2em` padding on 20px text = 40px |
| `%` | Usually the parent (containing block) | `50%` width inside a 400px parent = 200px |
| `vw` | 1% of viewport width | `50vw` on a 390px phone = 195px |
| `vh` | 1% of viewport height | `100vh` = full screen height |

## Consistent spacing scale

```css
html {
  font-size: 100%;
}

.card {
  padding: 1rem;
  margin-bottom: 1.5rem;
  width: 50%;
}

.card h3 {
  font-size: 1.25rem;
  margin-bottom: 0.5em;
}

.card .btn {
  font-size: 0.875rem;
  padding: 0.5em 1em;
}
```

```output
Root follows the user's browser setting (16px by default)
Card padding 16px, gap below it 24px, half the width of its parent
Heading 20px with 10px below it
Button text 14px, padding 7px top and bottom, 14px left and right
```

## Working it out at the default 16px root

1. `.card` padding: 1 × 16 = 16px. Margin: 1.5 × 16 = 24px.
2. `h3` font size: 1.25 × 16 = 20px.
3. `h3` margin uses **em**, so its own size: 0.5 × 20 = 10px.
4. `.btn` font size: 0.875 × 16 = 14px; padding 0.5 × 14 = 7px and 1 × 14 = 14px.

If a student sets the browser font to 20px, every rem and em value above grows by the same ratio. Fixed px values would not.

## The em compounding trap

```css
.menu {
  font-size: 1.2em;
}
```

```output
A .menu inside a .menu is 1.2 × 1.2 = 1.44 times the outer text size
```

Each nested `em` font size multiplies the parent's, so deep nesting quickly gets huge. `rem` does not compound, which is why it is preferred for font sizes.

> warn: Writing `html { font-size: 16px; }` overrides the student's own browser setting, so rem sizes no longer grow for users who need larger text. Use `100%` or leave the root alone.

> tip: Use rem for font sizes and page spacing, and em for padding inside components like buttons, so the padding grows with the button's own text.

?? At a 16px root, 1.25rem equals? | 18px | 20px* | 25px | 16 times 1.25 is 20.
?? A block with width: 50% inside a 400px-wide parent is? | 50px | 200px* | 400px | Half of the containing block's width.
?? An h3 with font-size 20px and margin-bottom 0.5em has a margin of? | 8px | 10px* | 16px | em on margin uses the element's own font size.

Q: When is vw useful?
A: For things that should scale with the screen width, like a big heading on a fest landing page or a full-bleed banner. Combine it with max-width or clamp() so text does not become unreadably large on wide screens.
T: Units


---

## Pseudo-classes and pseudo-elements

Hover effects on buttons, a clear focus ring for keyboard users, striped table rows and a red star after required field labels can all be done with no extra HTML. Pseudo-classes and pseudo-elements make this possible. "Difference between `:before` and `::before`" is a common viva question.

## Pseudo-classes vs pseudo-elements

| | Pseudo-class | Pseudo-element |
|---|---|---|
| Syntax | One colon `:hover` | Two colons `::before` |
| Selects | An element in a **state** or position | A **part** of an element |
| Examples | `:hover`, `:focus-visible`, `:checked`, `:nth-child(2n)`, `:first-child`, `:not(.done)` | `::before`, `::after`, `::first-letter`, `::placeholder`, `::marker` |

## Reading nth-child

| Selector | Matches children |
|---|---|
| `:nth-child(2)` | Only the 2nd |
| `:nth-child(even)` or `:nth-child(2n)` | 2, 4, 6 ... |
| `:nth-child(odd)` or `:nth-child(2n+1)` | 1, 3, 5 ... |
| `:nth-child(3n)` | 3, 6, 9 ... |
| `:nth-child(-n+3)` | The first three |

## Links, focus and form hints

```css
a {
  color: #1864ab;
  text-underline-offset: 3px;
}

a:hover {
  color: #0b7285;
}

a:focus-visible,
button:focus-visible {
  outline: 3px solid #fab005;
  outline-offset: 2px;
}

label.required::after {
  content: " *";
  color: #c92a2a;
}

input:invalid:not(:placeholder-shown) {
  border-color: #c92a2a;
}

li.done::before {
  content: "✓ ";
  color: #2b8a3e;
}
```

```output
Links turn teal on hover
Tab focus shows a thick gold outline on links and buttons
Required field labels end with a red star
A field turns red only after the student has typed something invalid
Completed checklist items get a green tick in front
```

## How the invalid-field rule works

1. `:invalid` matches a field that fails its HTML check, such as a bad email.
2. An empty required field is also invalid, so it would be red before typing.
3. `:not(:placeholder-shown)` limits it to fields where the placeholder is hidden, which means the student has typed something. (The input needs a `placeholder` attribute for this to work.)

> warn: Never write `:focus { outline: none; }` without a replacement. Keyboard users then cannot see where they are on the page, which fails WCAG. Style `:focus-visible` instead.

> note: `::before` and `::after` need a `content` property, even an empty `content: ""` for a decorative shape, or they are not drawn at all. The single-colon form `:before` still works for old CSS2 compatibility, but use two colons for pseudo-elements.

?? :focus-visible differs from :focus because it? | Is identical | Mainly shows for keyboard focus, not every mouse click* | Works only on mobile | Browsers use heuristics to show it when a focus ring helps.
?? :nth-child(even) selects? | Only the first child | Every second child: 2, 4, 6* | Only the last | even is the same as 2n.
?? A pseudo-element is written with? | One colon | Two colons* | A hash | Two colons separate pseudo-elements from pseudo-classes.

Q: What does the content property do in ::before?
A: It supplies the generated content that the pseudo-element shows, such as a tick, a star or an empty string for a decorative shape. Without content, ::before and ::after are not rendered. Generated text is decorative, so do not put important information there.
T: Pseudo


---

## Mini project — style the HTML timetable

In the HTML course you built a BCA Year 1 timetable page. Now you style it for a practical submission: a coloured header row, zebra stripes, a highlighted break, a neat banner and a table that scrolls instead of breaking on a phone. This one file uses almost every topic from Parts 2 and 3.

## What each part of the stylesheet does

| Goal | Properties used |
|---|---|
| Clean base font and page spacing | `font-family`, `line-height`, `margin`, `padding` |
| Banner and nav in a row | `display: flex`, `gap`, `list-style: none` |
| Table card in the centre | `max-width`, `margin: auto`, `box-shadow` |
| Readable cells | `border-collapse`, `padding`, `border` |
| Header and row headers | `background`, `color`, `text-align` |
| Zebra rows and break cell | `:nth-child(even)`, a class |
| Phone friendly | `overflow-x: auto` wrapper |

## HTML hooks to add

Add a wrapper div and one class to the page from the HTML course:

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>BCA Year 1 Timetable</title>
  <link rel="stylesheet" href="timetable.css" />
</head>
<body>
  <header><h1>BCA Year 1, Section A</h1></header>
  <nav><ul><li><a href="index.html">Home</a></li><li><a href="syllabus.html">Syllabus</a></li></ul></nav>
  <main>
    <div class="table-wrap">
      <table>
        <caption>Monday to Wednesday, Room 204</caption>
        <thead><tr><th scope="col">Day</th><th scope="col">9 to 10</th><th scope="col">10 to 11</th><th scope="col">11 to 11:30</th><th scope="col">11:30 to 12:30</th></tr></thead>
        <tbody>
          <tr><th scope="row">Mon</th><td>HTML lab</td><td>C programming</td><td class="break" rowspan="3">Break</td><td>Maths</td></tr>
          <tr><th scope="row">Tue</th><td>C programming</td><td>English</td><td>HTML lab</td></tr>
          <tr><th scope="row">Wed</th><td>Maths</td><td>Digital logic</td><td>Library</td></tr>
        </tbody>
      </table>
    </div>
  </main>
</body>
</html>
```

## timetable.css

```css
*,
*::before,
*::after {
  box-sizing: border-box;
}

body {
  font-family: system-ui, sans-serif;
  line-height: 1.5;
  margin: 0;
  padding: 1.5rem;
  background: #f8f9fa;
  color: #212529;
}

header h1 {
  margin: 0 0 0.5rem;
  color: #364fc7;
}

nav ul {
  display: flex;
  gap: 1rem;
  list-style: none;
  padding: 0;
}

.table-wrap {
  max-width: 640px;
  margin: 0 auto;
  overflow-x: auto;
}

table {
  border-collapse: collapse;
  width: 100%;
  background: #fff;
  box-shadow: 0 2px 8px rgb(0 0 0 / 0.08);
}

caption {
  font-weight: 700;
  padding: 0.5rem;
}

th,
td {
  padding: 10px 14px;
  border: 1px solid #dee2e6;
  text-align: left;
}

thead th {
  background: #364fc7;
  color: #fff;
}

tbody tr:nth-child(even) {
  background: #edf2ff;
}

td.break {
  background: #fff3bf;
  text-align: center;
  font-weight: 700;
}
```

```output
Light grey page with a blue heading and nav links in a row
White table card, centred, up to 640px wide, with a soft shadow
Blue header row with white text; Tuesday's row tinted pale blue
Break cell in pale yellow, bold and centred down all three days
On a narrow phone the table scrolls sideways inside its box instead of squashing
```

## Build order

1. Link the stylesheet and set the base `body` styles. Refresh.
2. Style the table and cells; check borders are single lines.
3. Add the header colour, stripes and the break cell.
4. Shrink the browser to phone width and check the sideways scroll.

> warn: A common mistake is fixing the table itself at `width: 640px`. On a 375px phone it then sticks out of the page and the whole page scrolls sideways. Give the wrapper a `max-width` and `overflow-x: auto`, and let the table be `width: 100%` inside it.

> tip: Viva point: the stripe colour is set on the `tr`, while `td.break` colours the cell itself. A cell's own background paints on top of its row's background, so the Break cell stays yellow down all three rows. This is painting order, not a specificity contest, because the two rules target different elements.

?? What colours does the header row use? | Black on white | White text on blue* | Hidden | thead th sets a blue background and white text.
?? Which rows get the pale blue tint? | Every row | Even rows in tbody* | Only the header | tbody tr:nth-child(even) targets rows 2, 4 and so on.
?? What does overflow-x: auto on the wrapper do on a narrow screen? | Hides the table | Lets the table scroll sideways* | Shrinks the text | The wrapper scrolls instead of the whole page breaking.

Q: Where would you keep these rules in a real site?
A: In an external timetable.css (or the site's main stylesheet) linked from every timetable page. The HTML keeps only the semantic table and a few class hooks, so changing the colours means editing one file.
T: Projects


---

## Responsive design with media queries

Most students open the results page on a phone over mobile data, while the office staff use a desktop. One stylesheet has to serve both. Media queries let CSS change the layout at chosen screen widths, and "mobile-first" is a term every web exam now expects you to explain.

## Media query parts

| Part | Example | Meaning |
|---|---|---|
| At-rule | `@media` | Start a conditional block |
| Feature | `(min-width: 600px)` | Viewport is 600px or wider |
| Feature | `(max-width: 599px)` | Viewport is 599px or narrower |
| Feature | `(orientation: landscape)` | Wider than tall |
| Media type | `print` | When printing the page |
| Combine | `(min-width: 600px) and (max-width: 899px)` | Both must be true |

## Mobile-first vs desktop-first

| Approach | Base styles for | Queries use | Why |
|---|---|---|---|
| Mobile-first | Phones | `min-width` | Phones load the simplest CSS; larger screens add to it |
| Desktop-first | Desktops | `max-width` | Common in older sites |

## Subject cards: 1, 2, then 3 columns

```css
.subjects {
  display: grid;
  grid-template-columns: 1fr;
  gap: 1rem;
  padding: 1rem;
}

@media (min-width: 600px) {
  .subjects {
    grid-template-columns: repeat(2, 1fr);
  }
}

@media (min-width: 900px) {
  .subjects {
    grid-template-columns: repeat(3, 1fr);
    padding: 2rem;
  }
}
```

```output
Below 600px: one card per row
600px to 899px: two columns
900px and wider: three columns with more padding
```

## Print-friendly results page

```css
@media print {
  nav,
  .help {
    display: none;
  }

  body {
    color: #000;
    background: #fff;
  }
}
```

```output
When printed, the navigation and help button disappear; text is black on white to save ink
```

## Which rules apply at 700px?

1. The base rule sets one column.
2. `min-width: 600px` is true at 700px, so two columns override it.
3. `min-width: 900px` is false, so it is skipped.
4. Result: two columns. Order matters: keep smaller breakpoints first so larger ones can override them.

> warn: Media queries seem "not to work" on a real phone if the HTML is missing `<meta name="viewport" content="width=device-width, initial-scale=1">`. Without it, the phone pretends to be about 980px wide, so your 600px query fires and the phone gets the desktop layout shrunk down.

> tip: Pick breakpoints where your design breaks, not from a list of phone models. Test at around 360px to 390px wide, since that is what most budget phones report.

?? `@media (min-width: 600px)` applies styles when the viewport is? | Narrower than 600px | 600px or wider* | Exactly 600px | min-width sets the lower limit.
?? Mobile-first CSS starts with? | Desktop layout | Base styles for small screens* | Print styles | Then min-width queries enhance upward.
?? At a 950px-wide viewport, how many columns does the sample show? | One | Two | Three* | Both queries are true; the later 900px rule wins.

Q: What is a breakpoint?
A: A viewport width at which the layout rules change because the design stops working well, for example cards getting too narrow. It is chosen from the content, not from device names.
T: Responsive


---

## Transitions and simple motion

A button that changes colour smoothly on hover feels finished; one that snaps feels like a lab draft. Transitions add that polish with one line of CSS. But some students get dizzy or distracted by motion, so a good page also turns it off when they ask their phone or laptop to reduce motion.

## The transition property

`transition: background 0.2s ease;` has these parts:

| Part | Example | Meaning |
|---|---|---|
| Property | `background` | What to animate (avoid `all`) |
| Duration | `0.2s` or `200ms` | How long it takes |
| Timing function | `ease`, `linear`, `ease-in-out` | Speed curve |
| Delay (optional) | `0.1s` | Wait before starting |

Separate several transitions with commas: `transition: background 0.2s ease, transform 0.15s ease;`

## Good and poor properties to animate

| Smooth and cheap | Often janky or impossible |
|---|---|
| `transform` (move, scale, rotate) | `width`, `height`, `top`, `left` (force re-layout) |
| `opacity` | `display` (does not animate by default) |
| `background-color`, `color` | `font-family` |

## Button feedback with reduced motion

```css
button {
  background: #1971c2;
  color: #fff;
  border: none;
  padding: 0.6rem 1.2rem;
  border-radius: 6px;
  transition: background 0.2s ease, transform 0.15s ease;
}

button:hover,
button:focus-visible {
  background: #1864ab;
  transform: translateY(-1px);
}

@media (prefers-reduced-motion: reduce) {
  button,
  button:hover,
  button:focus-visible {
    transition: none;
    transform: none;
  }
}
```

```output
Normally: on hover or keyboard focus the button darkens and lifts 1px over a short smooth animation
With "reduce motion" turned on: the colour still changes, but instantly, and the button does not move
```

## Why the reduced-motion block lists `button:hover`

1. `button:hover` has higher specificity (one element plus one pseudo-class) than plain `button`.
2. If the media query only reset `button { transform: none; }`, the hover rule would still win and the button would still lift.
3. So the query repeats the same selectors, `button:hover` and `button:focus-visible`. Equal specificity, later in the file, so these win.

## Where the setting comes from

The student turns it on in their device: Windows (Settings, Accessibility, Visual effects, Animation effects off), macOS and iOS (Reduce motion), or Android (Remove animations). The browser then matches `prefers-reduced-motion: reduce`.

> warn: Common mistake: resetting only `button` inside the reduced-motion query. The more specific `button:hover` rule still applies the transform, so the motion stays. Repeat the state selectors, as in the sample.

> note: Transitions plus `:hover` and `:focus` states are enough for most college labs. `@keyframes` animations are used when you need several steps or a loop, like a loading spinner.

?? What does the transition property list? | Only a duration | Which properties animate, and their timing* | HTML ids | Commas separate several transitions.
?? prefers-reduced-motion reflects? | A slow network | The user's operating system accessibility setting* | An ad blocker | Users switch it on to cut down motion.
?? Why must the reduced-motion block include `button:hover`? | Hover rules cannot be overridden | button:hover is more specific than button, so it would still apply the transform* | Media queries ignore plain selectors | Matching specificity and coming later lets the reset win.

Q: What is the difference between a transition and a @keyframes animation?
A: A transition animates between two values when a property changes, such as on hover. A @keyframes animation defines several steps on a timeline and can run by itself, repeat, or loop without any state change.
T: Motion


---

## CSS variables (custom properties)

Your college changes its brand colour and suddenly 40 rules across five files need editing. With CSS custom properties you change one line. They also make dark mode a few lines of work, which is a popular addition in final-year mini projects.

## Syntax at a glance

| Task | Code |
|---|---|
| Declare | `--brand: #364fc7;` |
| Use | `color: var(--brand);` |
| Use with fallback | `color: var(--accent, #e8590c);` |
| Scope | Declared on `:root` for the whole page, or on any selector for just that part |
| Override | Redeclare on a child, a class or inside a media query |

Custom properties **inherit**, like `color` does, so a value set on `:root` reaches every element. Names are case-sensitive: `--Brand` and `--brand` are different.

## College brand tokens with dark mode

```css
:root {
  --brand: #364fc7;
  --brand-soft: #edf2ff;
  --text: #212529;
  --surface: #ffffff;
  --radius: 8px;
  --space: 1rem;
}

@media (prefers-color-scheme: dark) {
  :root {
    --brand: #91a7ff;
    --brand-soft: #1c2541;
    --text: #e9ecef;
    --surface: #121212;
  }
}

body {
  background: var(--surface);
  color: var(--text);
}

.badge {
  background: var(--brand-soft);
  color: var(--brand);
  border-radius: var(--radius);
  padding: calc(var(--space) / 4) calc(var(--space) / 2);
}

.alert {
  --brand: #c92a2a;
  border-left: 4px solid var(--brand);
  padding: var(--space);
}
```

```output
Light mode: white page, dark text, blue badge on pale blue
If the device is in dark mode: dark page, light text, lighter blue badge
Badge padding is 4px by 8px (1rem / 4 and 1rem / 2 at a 16px root)
Inside .alert, --brand is red, so its border is red while the rest of the page stays blue
```

## How var() is resolved, step by step

1. The browser looks for `--brand` on the element itself.
2. If not set there, it inherits the value from the nearest ancestor that sets it.
3. If no ancestor sets it, it uses the fallback in `var(--brand, ...)` if one is given.
4. If there is no fallback either, the declaration fails and the property falls back to its inherited value (for inherited properties like `color`) or its initial value.

> warn: Forgetting the two dashes is the classic error. `var(brand)` or declaring `brand: blue;` is invalid. A custom property always starts with `--`, and must be read with `var()`.

> tip: Name variables by role, like `--surface`, `--text`, `--danger`, not by colour, like `--blue`. When the theme changes to green, `--blue: green` would be confusing.

?? Custom properties are declared with? | $name | --name* | @name | A custom property name starts with two dashes.
?? The second argument in var(--brand, blue) is? | Required | A fallback if the variable is not set* | An animation | It is used only when the property is missing.
?? Setting --brand on .alert affects? | Every element on the page | That element and its descendants* | Only the :root | Custom properties cascade and inherit downward.

Q: How are CSS variables different from Sass variables?
A: CSS custom properties live in the browser, follow the cascade, and can change at runtime, for example in a dark mode media query or from JavaScript. Sass variables are replaced by fixed values when the Sass file is compiled, so they cannot change after the page loads.
T: Variables


---

## Specificity and the cascade

"I wrote the rule, but the colour does not change" is the most common CSS complaint in any lab. The reason is almost always the cascade: another rule is winning. Knowing how specificity is scored lets you fix it properly, and "calculate the specificity" is a standard exam question.

## How the cascade picks a winner

When two declarations set the same property on the same element, the browser checks, in order:

1. **Origin and importance**: `!important` declarations beat normal ones; your stylesheet beats browser defaults.
2. **Specificity**: the more specific selector wins.
3. **Source order**: if still tied, the rule that comes later wins.

An inline `style=""` attribute beats any selector in a stylesheet (unless the stylesheet uses `!important`).

## Scoring specificity as (A, B, C)

| Column | Counts | Examples |
|---|---|---|
| A | Id selectors | `#welcome` |
| B | Classes, attributes, pseudo-classes | `.intro`, `[type="email"]`, `:hover` |
| C | Element types, pseudo-elements | `p`, `li`, `::before` |
| (none) | Universal selector and combinators | `*`, `>`, space, `+` |

Compare column A first; only if equal, compare B; then C. A single id (1,0,0) beats any number of classes, like (0,11,0).

## Worked scores

| Selector | Score |
|---|---|
| `p` | (0,0,1) |
| `.intro` | (0,1,0) |
| `p.intro` | (0,1,1) |
| `nav ul li a` | (0,0,4) |
| `.card .title:hover` | (0,3,0) |
| `#welcome.intro` | (1,1,0) |

## Why two rules fight

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Welcome</title>
  <link rel="stylesheet" href="cascade.css" />
</head>
<body>
  <p id="welcome" class="intro">Welcome to Lakeview Institute.</p>
  <p class="intro">Classes begin on 1 July.</p>
  <p>Fee counter opens at 10 am.</p>
</body>
</html>
```

```css
#welcome.intro {
  color: #2b8a3e;
}

.intro {
  color: #1864ab;
}

p {
  color: #212529;
}

.intro {
  color: #e8590c;
}
```

```output
First paragraph: green. #welcome.intro (1,1,0) beats everything below it, even though it comes first
Second paragraph: orange. Both .intro rules tie at (0,1,0), so the later one wins
Third paragraph: dark grey from the p rule
```

Source order only matters when specificity is equal. That is why the first rule wins for the welcome paragraph despite being written at the top.

> warn: Reaching for `!important` to "fix" a losing rule starts an arms race: the next fix needs another `!important`. Instead, raise the selector slightly, reorder the rules, or reduce the specificity of the rule that is winning.

> tip: In DevTools (F12), the Styles panel lists every matching rule for the selected element, with losing declarations struck through. That shows you exactly which rule won and why.

?? For `<p id="welcome" class="intro">`, which rule wins? | p | .intro | #welcome.intro* | It scores (1,1,0), the highest.
?? Two rules with equal specificity set the same property. Which wins? | The first one | The later one* | Neither | Source order breaks the tie.
?? What is the specificity of `nav ul li a`? | (0,1,3) | (0,0,4)* | (1,0,0) | Four element selectors; combinators add nothing.

Q: What does @layer in modern CSS help with?
A: It lets you declare cascade layers, for example reset, base, components and utilities. Layer order is checked before specificity, so a simple selector in a later layer beats a complex one in an earlier layer, which removes the need for specificity battles and most uses of !important.
T: Cascade


---

## Practice — 10 styling drills

These ten drills match what CSS practical exams and lab records ask for. Use any small page from the HTML course, link one external stylesheet, and try each drill before reading the solution. Check every result in the browser at desktop width and at phone width.

## Self-check for every drill

| Check | How |
|---|---|
| Rule applied? | DevTools Styles panel: is your rule listed and not struck through? |
| Works on a phone? | DevTools device toolbar at about 375px wide |
| Keyboard friendly? | Tab through: is focus still visible? |
| Readable? | Text contrast at least 4.5:1 |

## Problems

1. Centre the `h1` text on the page. Hint: a text property, not margin.
2. A class `.fee` that shows text in red and bold. Hint: `color` and `font-weight`.
3. A `.card` at most 400px wide, centred, with padding that does not make it wider. Hint: `margin: auto` and `box-sizing`.
4. Remove the bullets and lay the nav links in a row. Hint: flex on the `ul`.
5. Table header with a dark background and white text, single cell borders. Hint: `border-collapse`.
6. Links that are not underlined until hovered, with a visible keyboard focus. Hint: `:hover` and `:focus-visible`.
7. A two-column grid on desktop that becomes one column under 500px. Hint: mobile-first with `min-width: 500px`.
8. A notice bar that sticks to the bottom of the screen while you scroll a long page. Hint: `position: sticky` with `bottom`.
9. Define `--accent` on `:root` and use it for button backgrounds. Hint: `var()`.
10. Viva: explain the box model and calculate the total width of a box with `width: 300px; padding: 20px; border: 5px` in both box-sizing modes.

> warn: The most common practical mistake is writing the CSS correctly but linking it wrongly, such as `href="style.css"` when the file is `styles.css`. If nothing at all changes, check the link before the rules.

> tip: Comment each block in your lab record with the drill number, for example a `/* Drill 4 */` line, so the examiner can match code to question quickly.

?? margin: 0 auto on a block with a set width centres it? | Vertically | Horizontally* | On both axes | Auto left and right margins share the free space.
?? list-style: none on a ul removes? | The numbers in an ol | The bullet markers* | The border | The li items stay; only markers go.
?? content-box, width 300px, padding 20px, border 5px: total width? | 300px | 350px* | 325px | 300 + 20 + 20 + 5 + 5 = 350px.

Q: Why is !important discouraged in team projects?
A: It jumps over normal specificity, so the next person who needs to override it must also use !important. Styles become hard to predict and theme changes get painful. Fix the selector or rule order instead.
T: Practice

## Solutions

**1. Centre the heading.** `text-align` centres the text inside the block, which is full width by default.

```css
h1 {
  text-align: center;
}
```

```output
The heading text sits in the middle of the page
```

**2. Fee class.** Use it as `<span class="fee">Rs 12,500 due</span>`.

```css
.fee {
  color: #c92a2a;
  font-weight: 700;
}
```

```output
Text with class fee shows in dark red and bold
```

**3. Centred card.** `max-width` lets it shrink on phones; `border-box` keeps padding inside the 400px.

```css
.card {
  box-sizing: border-box;
  max-width: 400px;
  margin: 1rem auto;
  padding: 1.5rem;
  border: 1px solid #dee2e6;
  border-radius: 8px;
}
```

```output
Card is never wider than 400px, centred, padding included in that width
```

**4. Row of nav links.**

```css
nav ul {
  display: flex;
  gap: 1rem;
  list-style: none;
  padding: 0;
  margin: 0;
}
```

```output
Nav links in one horizontal row with 1rem between them, no bullets
```

**5. Dark table header.** White on `#212529` has a contrast ratio far above 4.5:1.

```css
table {
  border-collapse: collapse;
}

th,
td {
  border: 1px solid #adb5bd;
  padding: 8px 12px;
}

thead th {
  background: #212529;
  color: #fff;
}
```

```output
Single grid lines; header row dark grey with white text
```

**6. Underline on hover, visible focus.** Colour alone already marks links here; the underline appears as extra feedback.

```css
a {
  color: #1864ab;
  text-decoration: none;
}

a:hover {
  text-decoration: underline;
}

a:focus-visible {
  outline: 3px solid #fab005;
  outline-offset: 2px;
}
```

```output
Links plain blue; underline appears on hover; gold ring on keyboard focus
```

**7. Responsive grid.** Base is one column; at 500px and wider, two columns.

```css
.grid {
  display: grid;
  grid-template-columns: 1fr;
  gap: 1rem;
}

@media (min-width: 500px) {
  .grid {
    grid-template-columns: 1fr 1fr;
  }
}
```

```output
Under 500px: one column. 500px and wider: two equal columns
```

**8. Sticky notice bar.** Place the bar as the last child of `body`. Sticky with `bottom: 0` keeps it at the bottom of the screen while the page above scrolls, then it settles into its normal place at the end.

```css
.notice-bar {
  position: sticky;
  bottom: 0;
  padding: 0.75rem 1rem;
  background: #fff3bf;
  border-top: 2px solid #fab005;
}
```

```output
Yellow notice bar stays visible at the bottom of the screen while scrolling a long page
```

**9. Accent variable.**

```css
:root {
  --accent: #e8590c;
}

button {
  background: var(--accent);
  color: #fff;
  border: none;
  padding: 0.5rem 1rem;
  border-radius: 6px;
}
```

```output
Buttons use the orange accent; change one line in :root to recolour them all
```

**10. Box model viva.** Content, then padding, then border, then margin, from inside out. For `width: 300px; padding: 20px; border: 5px`:

| box-sizing | Content width | Width on screen |
|---|---|---|
| content-box | 300px | 300 + 20 + 20 + 5 + 5 = 350px |
| border-box | 300 − 40 − 10 = 250px | 300px |

Margin is never part of either number; it adds space outside the box.

```css
.box-a {
  box-sizing: content-box;
  width: 300px;
  padding: 20px;
  border: 5px solid #495057;
}

.box-b {
  box-sizing: border-box;
  width: 300px;
  padding: 20px;
  border: 5px solid #495057;
}
```

```output
.box-a measures 350px wide in DevTools; .box-b measures 300px with a 250px content area
```


# TAB 5 — C++ with STL (`cpp`)

**C++ from iostream to classes, STL containers and algorithms — placement and lab style**

## Module map

### Part 1: Start here

- Start here — C++ after C — `cpp-start-here` (`010-start-here.md`)
- Hello World with iostream — `cpp-hello` (`020-hello-cpp.md`)

### Part 2: C++ fundamentals

- Types, const and auto — `cpp-types-auto` (`030-types-auto.md`)
- cin, cout and formatting — `cpp-cin-cout` (`040-cin-cout.md`)
- if, loops and range-for — `cpp-control` (`050-control.md`)
- Functions and overloading — `cpp-functions` (`060-functions.md`)
- References vs pointers — `cpp-references` (`070-references.md`)
- Intro to std::vector — `cpp-vector-intro` (`080-vector-intro.md`)

### Part 3: Object-oriented C++

- Classes and objects — `cpp-classes` (`090-classes.md`)
- Constructors and destructors — `cpp-constructors` (`100-constructors.md`)
- private, getters and setters — `cpp-encapsulation` (`110-encapsulation.md`)
- Inheritance — `cpp-inheritance` (`120-inheritance.md`)
- virtual functions and overriding — `cpp-polymorphism` (`130-polymorphism.md`)
- Mini project — student roster class — `cpp-mini-oop` (`140-mini-oop.md`)

### Part 4: STL containers

- std::string in depth — `cpp-string` (`150-string.md`)
- vector — iteration and algorithms prep — `cpp-vector-stl` (`160-vector-stl.md`)
- map and set — `cpp-map` (`170-map.md`)
- STL algorithms — count, find, max — `cpp-algorithms` (`180-algorithms.md`)

### Part 5: Modern C++

- Function templates — `cpp-templates` (`190-templates.md`)
- unique_ptr and memory safety — `cpp-smart-pointers` (`200-smart-pointers.md`)
- File streams — `cpp-fstream` (`210-fstream.md`)
- try, catch and throw — `cpp-exceptions` (`220-exceptions.md`)
- Lambdas with STL — `cpp-lambda` (`230-lambda.md`)
- Mini project — STL gradebook — `cpp-mini-gradebook` (`240-mini-gradebook.md`)
- Move semantics (overview) — `cpp-move-semantics` (`250-move.md`)
- Practice — 10 C++ drills — `cpp-practice-problems` (`260-practice.md`)

## Lessons


---

## Start here — C++ after C

Most second-year lab exams and campus placement tests ask C++ questions: stream IO, classes, and STL containers like `vector` and `map`. If you already know C, you are halfway there. This course shows the C++ way of doing what you already do in C, then adds classes and the STL.

**C++** extends C with **classes**, **references**, safer abstractions and the **STL** (Standard Template Library): `vector`, `string`, `map`, `sort` and many more ready-made tools.

## What you already know from C

| C idea | C++ upgrade | Why it helps |
|---|---|---|
| `printf` / `scanf` | `std::cout` / `std::cin` | Type-safe, no `%d` mistakes |
| `char[]` strings | `std::string` | Grows by itself, `+` joins |
| Fixed arrays | `std::vector` | Knows its size, grows on demand |
| `malloc` / `free` | `std::unique_ptr` | Frees memory automatically |
| `struct` with data | `class` with data and functions | Bundles rules with data |

## Your first C++ program

```cpp
#include <iostream>
#include <string>

int main() {
  std::string college = "Riverside College";
  int fee = 45000;
  std::cout << college << " fee: Rs " << fee << "\n";
  return 0;
}
```

```output
Riverside College fee: Rs 45000
```

Notice there is no `%d` or `%s`. The `<<` operator works out the type of each value for you.

## Compile (same clang as C, different driver)

```text
clang++ -std=c++20 -Wall -Wextra -Werror -o prog main.cpp
./prog
```

- `clang++` (not `clang`) links the C++ standard library.
- `-std=c++20` picks the C++20 standard, which every sample in this course uses.
- `-Wall -Wextra -Werror` turns warnings into errors, so sloppy code does not compile.

## How this course is laid out

1. Part 1–2: IO, types, functions, references, first look at `vector`.
2. Part 3: classes, constructors, inheritance, virtual functions.
3. Part 4: STL containers and algorithms.
4. Part 5: templates, smart pointers, files, exceptions, lambdas, move.

> warn: Saving the file as `main.c` and compiling with `clang` gives errors like "unknown header iostream". Use the `.cpp` extension and `clang++`.

> tip: Every sample here is complete and was compiled with the command above, so you can paste it into VS Code and run it as is.

?? STL mainly provides? | Graphics | Containers and algorithms* | SQL drivers | vector, map, sort and friends live in the STL.
?? Which command compiles C++ in this course? | gcc main.c | clang++ -std=c++20 main.cpp* | javac main.cpp | clang++ links the C++ standard library.
?? What does -Werror do? | Hides warnings | Treats warnings as errors* | Speeds up code | Any warning stops the build.

Q: Is C++ a strict superset of C?
A: No. Most C code compiles as C++, but not all: for example C allows assigning malloc's void pointer to an int pointer without a cast, and C++ does not. Treat them as related languages with overlapping syntax.
T: Start here


---

## Hello World with iostream

The first question in almost every C++ viva is "explain each line of Hello World". Examiners want to hear the words header, namespace, stream and insertion operator. Learn them once here and you will use them in every later program.

C++ uses **streams** for IO. `std::cout` is the output stream, and `<<` pushes values into it.

```cpp
#include <iostream>

int main() {
  std::cout << "Hello from C++\n";
  return 0;
}
```

```output
Hello from C++
```

## Line by line

| Line | Meaning |
|---|---|
| `#include <iostream>` | Brings in the stream library (`cout`, `cin`) |
| `int main()` | Program starts here; returns an int to the OS |
| `std::cout` | Standard output stream from namespace `std` |
| `<<` | Insertion operator: sends the value to the stream |
| `"\n"` | Newline character |
| `return 0;` | Tells the OS the program ended normally |

Headers like `<iostream>` live in the C++ standard library — no `.h` needed in modern code.

## Chaining and using namespace

`<<` returns the stream itself, so you can chain many values in one statement. `using namespace std;` lets you skip the `std::` prefix. It is fine in small school files; in bigger projects prefer the `std::` prefix so your own names never clash with library names.

```cpp
#include <iostream>
using namespace std;

int main() {
  int runs = 87;
  cout << "Ravi scored " << runs << " runs" << endl;
  cout << "Strike rate: " << 87.0 / 60 * 100 << "\n";
  return 0;
}
```

```output
Ravi scored 87 runs
Strike rate: 145
```

`endl` prints a newline and also flushes the buffer. The strike rate prints as `145` because `cout` shows a double without trailing zeros by default.

> warn: Leaving out `return 0` from `main` is allowed in C++ (and C99+), but keep the habit. Leaving it out of any other non-void function is a bug.

> note: Viva answer for "why std::"? Standard library names live in namespace `std`, so `std::cout` means "the cout that belongs to the standard library".

?? Header for cout? | stdio.h | iostream* | vector | C++ streams header.
?? Insertion operator to cout? | >> | <<* | <<< | << sends values into the stream and can be chained.
?? What does endl do that "\n" does not? | Adds two newlines | Flushes the output buffer* | Clears the screen | endl is newline plus flush.

Q: What is a namespace?
A: A named scope that groups identifiers; `std` holds standard library names so `cout` does not collide with your own `cout` function.
T: Basics


---

## Types, const and auto

Output-prediction questions in placement tests love `auto`, integer division and `const`. One wrong guess about a type changes the printed answer, so know exactly what type each variable gets.

C++ keeps C's integer and floating types and adds **`bool`** (true/false), **`auto`** (let the compiler deduce the type from the initializer) and stricter **`const`** for values that must not change.

## Common types

| Type | Example | Typical size | Note |
|---|---|---|---|
| `int` | `1500` | 4 bytes | Whole numbers |
| `long long` | `9000000000LL` | 8 bytes | Large totals |
| `double` | `82.5` | 8 bytes | Decimals, default for `2.5` literals |
| `char` | `'A'` | 1 byte | One character |
| `bool` | `true` | 1 byte | Prints as 1 or 0 |

## Fee with const and auto

```cpp
#include <iostream>

int main() {
  const int tuition = 12000;
  auto lab = 1500;
  auto total = tuition + lab;
  std::cout << "Total Rs " << total << "\n";
  return 0;
}
```

```output
Total Rs 13500
```

`lab` is an `int` because `1500` is an int literal; `total` is `int + int`, so also `int`.

## How auto deduces, step by step

1. Look at the type of the right-hand side.
2. Drop top-level `const` and references (`const int` becomes `int`).
3. That is the variable's type, fixed for its whole life.

```cpp
#include <iostream>

int main() {
  auto avg = 245 / 3;
  auto exact = 245 / 3.0;
  bool passed = avg >= 35;
  std::cout << avg << " " << exact << " " << passed << "\n";
  std::cout << std::boolalpha << passed << "\n";
  return 0;
}
```

```output
81 81.6667 1
true
```

`245 / 3` is integer division, so `avg` is the int `81`. One `double` operand makes `exact` a double. `std::boolalpha` prints `true` instead of `1`.

> note: `auto` still has a real type at compile time — it is not a dynamic "any" type like Python. Assigning a string to `avg` later would not compile.

> warn: `const int x; x = 5;` is illegal — a const must be given its value at declaration. Also `auto avg = 245 / 3;` is int, not double; write `3.0` when you want decimals.

?? const on tuition means? | Faster CPU | Cannot reassign tuition* | Global only | A const value is fixed after initialization.
?? auto lab = 1500 deduces? | double | int* | long | 1500 is an int literal, so auto deduces int.
?? auto avg = 245 / 3 prints? | 81.6667 | 81* | 82 | Both operands are int, so integer division truncates.

Q: When should you avoid auto in exams?
A: When the type is not obvious from the right-hand side — teachers may ask you to write explicit types on paper, and explicit types make integer-versus-double mistakes easier to spot.
T: Types


---

## cin, cout and formatting

Lab programs read input with `cin` and print neat results with `cout`. Examiners also check formatting: a bill printed as `Rs 1250.5` instead of `Rs 1250.50` can cost marks. This lesson covers both.

Chain `<<` to `cout` to print, and `>>` from `cin` to read. In checked samples we use fixed values because the checker gives no keyboard input; in the lab you replace them with `cin >> x`.

## Print cricket innings

```cpp
#include <iostream>

int main() {
  int a = 45, b = 52;
  std::cout << "Innings " << a << " + " << b << " = " << (a + b) << "\n";
  return 0;
}
```

```output
Innings 45 + 52 = 97
```

The brackets around `(a + b)` matter for readability; for operators like `<<` vs `&` they matter for correctness.

## Manual input shape

This one waits for keyboard input, so it is marked `nocheck` and not run by the checker.

```cpp
// nocheck
#include <iostream>
#include <string>

int main() {
  int marks;
  std::string name;
  std::cin >> marks;
  std::getline(std::cin >> std::ws, name);
  std::cout << name << " got " << marks << "\n";
  return 0;
}
```

`std::ws` skips the newline left behind by `cin >> marks`, so `getline` reads the full name.

## Formatting with iomanip

| Manipulator | Effect |
|---|---|
| `std::fixed` | Always show decimal point |
| `std::setprecision(2)` | With `fixed`: 2 digits after the point |
| `std::setw(8)` | Pad the next value to 8 characters |
| `std::left` / `std::right` | Alignment inside `setw` |

```cpp
#include <iomanip>
#include <iostream>

int main() {
  double canteen = 1250.5;
  std::cout << std::fixed << std::setprecision(2);
  std::cout << std::left << std::setw(8) << "Item" << "Amount\n";
  std::cout << std::left << std::setw(8) << "Canteen" << canteen << "\n";
  std::cout << std::left << std::setw(8) << "Hostel" << 18000.0 << "\n";
  return 0;
}
```

```output
Item    Amount
Canteen 1250.50
Hostel  18000.00
```

`setw` applies only to the next value; `fixed` and `setprecision` stay on until changed.

> warn: `cin >> word` stops at whitespace — "Anita Rao" becomes just "Anita". Use `getline` for full names, and skip the leftover newline first.

> tip: In exams, write `#include <iomanip>` whenever you use `setw` or `setprecision`; forgetting it is a common compile error.

?? Output line total runs? | 45 | 97* | 52 | The sum is printed in the chain.
?? cin >> reads? | Whole line always | Formatted token until whitespace* | Binary | Token-based extraction stops at spaces.
?? 1250.5 with fixed and setprecision(2) prints? | 1250.5 | 1250.50* | 1251 | fixed shows exactly two decimals.

Q: Why use `\n` instead of `std::endl`?
A: `\n` prints a newline; `endl` also flushes the buffer, which is slightly slower in loops. Either is fine in small programs.
T: IO


---

## if, loops and range-for

Grading programs, bill totals and "print a pattern" questions all need decisions and loops. The C forms work unchanged in C++; the new **range-for** loop makes summing arrays and vectors shorter and harder to get wrong.

| Statement | Use when |
|---|---|
| `if / else if / else` | Choose between paths (pass, fail, distinction) |
| `switch` | One int or char against fixed values (menu choice) |
| `while` | Repeat until a condition changes |
| `for (init; cond; step)` | Counting loops, when you need the index |
| `for (int x : arr)` | Visit every element, no index needed |

## Pass mark

```cpp
#include <iostream>

int main() {
  int marks = 40;
  if (marks >= 75) std::cout << "Distinction\n";
  else if (marks >= 35) std::cout << "Pass\n";
  else std::cout << "Fail\n";
  return 0;
}
```

```output
Pass
```

Conditions are checked top to bottom; the first true one wins. Putting `>= 35` first would print Pass even for 90.

## Sum array with range-for

```cpp
#include <iostream>

int main() {
  int scores[3] = {10, 20, 30};
  int sum = 0;
  for (int s : scores) sum += s;
  std::cout << sum << "\n";
  return 0;
}
```

```output
60
```

`s` is a copy of each element in turn. To change elements, write `for (int &s : scores)`.

## Index loop and switch together

```cpp
#include <iostream>

int main() {
  int overs[4] = {6, 12, 4, 9};
  for (int i = 0; i < 4; i++) {
    std::cout << "Over " << i + 1 << ": " << overs[i];
    switch (overs[i] / 6) {
      case 0: std::cout << " quiet\n"; break;
      case 1: std::cout << " good\n"; break;
      default: std::cout << " big\n";
    }
  }
  return 0;
}
```

```output
Over 1: 6 good
Over 2: 12 big
Over 3: 4 quiet
Over 4: 9 good
```

Here the index is needed to print the over number, so a classic `for` is the right choice.

> warn: A missing `break` in `switch` makes control fall through to the next case. Add `break` to every case unless fall-through is truly intended (mark it with `[[fallthrough]];`).

> tip: Trace loops on paper with a small table of `i` and the variable values; output questions in exams are designed to punish guessing.

?? marks 40 prints? | Fail | Pass* | Distinction | 40 is below 75 but at least 35.
?? Range-for sum? | 30 | 60* | 10 | Adds all elements.
?? How do you modify elements inside a range-for? | for (int s : a) | for (int &s : a)* | for (s in a) | A reference binds to the real element.

Q: When do you use a traditional index for instead of range-for?
A: When you need the index (to print a position or compare neighbours), or to step by more than one or loop backwards.
T: Control flow


---

## Functions and overloading

"What is function overloading?" is one of the most common C++ viva questions, and default arguments show up in output-prediction MCQs. Both features let one name serve several situations, like a GST calculator that works with or without a custom rate.

C++ adds two things on top of C functions:

- **Overloading** — same name, different parameter lists (number or types).
- **Default arguments** — a parameter gets a value when the caller leaves it out.

## GST overload

```cpp
#include <iostream>

int gst(int price) { return price * 5 / 100; }

int gst(int price, int rate) { return price * rate / 100; }

int main() {
  std::cout << gst(1000) << " " << gst(1000, 18) << "\n";
  return 0;
}
```

```output
50 180
```

The compiler picks the version whose parameters match the call. This choice happens at **compile time**.

## How the compiler chooses

| Call | Candidates | Chosen |
|---|---|---|
| `gst(1000)` | one int vs two ints | `gst(int)` |
| `gst(1000, 18)` | one int vs two ints | `gst(int, int)` |
| `area(2.5)` | `area(int)` vs `area(double)` | `area(double)`, exact match |

## Default arguments and double overloads

```cpp
#include <iostream>
#include <string>

double area(double r) { return 3.14 * r * r; }
int area(int l, int b) { return l * b; }

void ticket(const std::string &to, int seats = 1, int fare = 450) {
  std::cout << "To " << to << ": " << seats << " x " << fare << " = Rs "
            << seats * fare << "\n";
}

int main() {
  std::cout << area(2.0) << " " << area(4, 5) << "\n";
  ticket("Pune");
  ticket("Delhi", 3);
  ticket("Goa", 2, 900);
  return 0;
}
```

```output
12.56 20
To Pune: 1 x 450 = Rs 450
To Delhi: 3 x 450 = Rs 1350
To Goa: 2 x 900 = Rs 1800
```

Defaults fill parameters from the right: `ticket("Delhi", 3)` keeps `fare = 450`.

> warn: Overloads that differ only by return type are **not** allowed — the parameter lists must differ. Also, mixing overloads and defaults can make a call ambiguous, which is a compile error.

> tip: Put default values in the declaration (usually the header), not again in the definition — writing them in both places is an error.

?? Output of gst(1000) in the sample? | 50* | 180 | 5 | 5% of 1000.
?? Overloading requires? | Same return type only | Different parameter lists* | Same body | The compiler picks by argument types and count.
?? ticket("Delhi", 3) charges? | Rs 450 | Rs 1350* | Rs 2700 | 3 seats times the default fare 450.

Q: What is the rule for default arguments?
A: Defaults must be on the rightmost parameters; once a parameter has a default, every parameter after it must have one too. You cannot skip a middle argument in a call.
T: Functions


---

## References vs pointers

"Difference between a reference and a pointer" is asked in nearly every C++ interview and viva. References also explain why `swap` works, why `const std::string &` is used everywhere, and how range-for can modify a vector.

A **reference** `int &r = x;` is another name (an alias) for an existing object. It must be bound when declared and always refers to that same object.

## Swap with references

```cpp
#include <iostream>

void swap(int &a, int &b) {
  int t = a;
  a = b;
  b = t;
}

int main() {
  int x = 3, y = 7;
  swap(x, y);
  std::cout << x << " " << y << "\n";
  return 0;
}
```

```output
7 3
```

`a` and `b` are the caller's `x` and `y`, so the change is visible after the call. With plain `int a, int b` only copies would swap.

## Reference vs pointer

| Point | Reference | Pointer |
|---|---|---|
| Declaration | `int &r = x;` | `int *p = &x;` |
| Can be null | No | Yes (`nullptr`) |
| Must be initialized | Yes | No (but should be) |
| Can point elsewhere later | No | Yes |
| Access value | `r` | `*p` |

## Three ways to pass

```cpp
#include <iostream>
#include <string>

void addBonus(int &m) { m += 5; }
void addByPointer(int *m) {
  if (m != nullptr) *m += 5;
}
void show(const std::string &name, int m) {
  std::cout << name << ": " << m << "\n";
}

int main() {
  int marks = 60;
  addBonus(marks);
  addByPointer(&marks);
  addByPointer(nullptr);
  show("Kavya", marks);
  int &alias = marks;
  alias = 90;
  std::cout << marks << "\n";
  return 0;
}
```

```output
Kavya: 70
90
```

- `int &` — function may change the caller's variable.
- `int *` — same, but can be "nothing" (`nullptr`), so check first.
- `const std::string &` — no copy, and the function promises not to modify it.

> note: References cannot be re-seated: `alias = other;` copies `other`'s value into `marks`, it does not make `alias` refer to `other`.

> warn: Never return a reference to a local variable — the local dies when the function returns and the reference dangles.

?? After swap x is? | 3 | 7* | 0 | Swapped via references.
?? Reference must be? | Null | Initialized when declared* | Pointer sized | There are no null references in correct C++.
?? Which parameter avoids copying a large string and forbids changes? | std::string s | const std::string &s* | std::string &s | const reference: no copy, read-only.

Q: Reference vs pointer parameter — what do you say in an interview?
A: A reference has cleaner syntax and cannot be null, so use it when an argument is required. Use a pointer when the argument is optional or a C API needs an address. Use a const reference for read-only large objects.
T: References


---

## Intro to std::vector

In C you had to guess the array size before you knew how many students would join the class. `std::vector` removes that guess: it grows as you add marks. Placement coding rounds expect you to use it by default.

**vector** is a dynamic array. Its main operations:

| Operation | Meaning |
|---|---|
| `v.push_back(x)` | Add `x` at the end |
| `v.size()` | Number of elements |
| `v[i]` | Element `i`, no bounds check |
| `v.at(i)` | Element `i`, throws if out of range |
| `v.front()` / `v.back()` | First / last element |
| `v.pop_back()` | Remove the last element |
| `v.empty()` | True if there are no elements |

## Marks list

```cpp
#include <iostream>
#include <vector>

int main() {
  std::vector<int> marks = {40, 38, 42};
  marks.push_back(36);
  std::cout << "Count=" << marks.size() << " last=" << marks.back() << "\n";
  return 0;
}
```

```output
Count=4 last=36
```

## Hostel fee total and the highest fee

```cpp
#include <iostream>
#include <vector>

int main() {
  std::vector<int> fees;
  fees.push_back(18000);
  fees.push_back(21500);
  fees.push_back(19750);

  long total = 0;
  int highest = fees[0];
  for (int f : fees) {
    total += f;
    if (f > highest) highest = f;
  }
  std::cout << "Rooms=" << fees.size() << " total=" << total
            << " highest=" << highest << "\n";

  fees.pop_back();
  std::cout << "After pop: " << fees.size() << " rooms\n";
  return 0;
}
```

```output
Rooms=3 total=59250 highest=21500
After pop: 2 rooms
```

## How it grows, step by step

1. A vector keeps its elements in one block of heap memory.
2. `size()` is how many are used; `capacity()` is how many fit before growing.
3. When `push_back` finds the block full, it allocates a bigger block, moves the elements over and frees the old one.
4. When the vector goes out of scope, its memory is freed automatically — no `free` needed.

> warn: `marks[99]` on a 4-element vector is undefined behaviour — it may print garbage or crash. Use `at()` when the index comes from input, or check `i < marks.size()` first.

> tip: `size()` returns an unsigned type. Comparing it with an `int` loop variable gives a sign-compare warning under `-Wall -Wextra`; use `std::size_t i` or a range-for.

?? size after push_back? | 3 | 4* | 36 | One element was added to three.
?? back() returns? | First element | Last element* | Sum | 36 was pushed last.
?? What does at(i) do that [i] does not? | Sorts first | Checks bounds and throws* | Returns a copy | at() throws std::out_of_range on a bad index.

Q: How is a vector different from a C array on the stack?
A: A vector grows on the heap as needed, knows its own size, and frees its memory automatically. A C array's size is fixed at compile time and it does not remember its length when passed to a function.
T: STL


---

## Classes and objects

Every OOP lab sheet starts with "create a class Student with name and marks". The viva follows with "what is the difference between a class and an object?" Get these two words right and the rest of the OOP unit builds on them.

A **class** bundles data **members** and **member functions**. An **object** is one instance created from that class, like one filled-in admission form made from a blank template.

| Term | Meaning | In the sample |
|---|---|---|
| Class | Blueprint / type | `Student` |
| Object | One instance in memory | `s`, `t` |
| Data member | Variable inside the class | `name`, `marks` |
| Member function | Function inside the class | `show()`, `grade()` |
| Access specifier | Who may use a member | `public:` |

## Student snapshot

```cpp
#include <iostream>
#include <string>

class Student {
 public:
  std::string name;
  int marks;

  void show() const {
    std::cout << name << ": " << marks << "\n";
  }
};

int main() {
  Student s{"Anita", 88};
  s.show();
  return 0;
}
```

```output
Anita: 88
```

`Student s{"Anita", 88};` fills the public members in order. `s.show()` calls the function on object `s`, so inside `show`, `name` means `s.name`.

## Two objects, one class

```cpp
#include <iostream>
#include <string>

class Student {
 public:
  std::string name;
  int marks;

  char grade() const {
    if (marks >= 75) return 'A';
    if (marks >= 50) return 'B';
    return 'C';
  }
  void addGrace(int g) { marks += g; }
};

int main() {
  Student s{"Anita", 88};
  Student t{"Rohan", 47};
  t.addGrace(5);
  std::cout << s.name << " " << s.grade() << "\n";
  std::cout << t.name << " " << t.marks << " " << t.grade() << "\n";
  return 0;
}
```

```output
Anita A
Rohan 52 B
```

Each object has its own copy of the data members; changing `t` does not touch `s`. The member functions are shared code.

> tip: `const` after `show()` promises not to modify the object. Mark every read-only member function `const` — const objects can only call const functions.

> warn: Forgetting the semicolon after the closing `}` of a class is the most common compile error in OOP labs.

?? show() const means? | Static method | Won't modify object members* | Private | Const-correctness promise.
?? Output line? | 88 only | Anita: 88* | Error | name and marks are printed.
?? After t.addGrace(5), Rohan's grade is? | A | B* | C | 47 plus 5 is 52, which is at least 50.

Q: What is the difference between class and struct in C++?
A: Only the default access. Members and base classes of a struct are public by default; in a class they are private (so `struct D : B` inherits publicly, `class D : B` privately). Otherwise they are identical. By convention, struct is used for plain data.
T: OOP


---

## Constructors and destructors

A favourite output question prints messages from constructors and destructors and asks for the order. Getting it right needs one rule: objects are destroyed in the reverse order of creation. Constructors are also how real classes make sure an object never starts in a broken state.

A **constructor** runs when an object is created; a **destructor** (`~ClassName`) runs when it is destroyed. Initialise members in the **member initializer list** (`: amount(a)`).

| Kind | Example | When it runs |
|---|---|---|
| Default constructor | `Fee()` | `Fee f;` |
| Parameterized | `Fee(int a)` | `Fee f{1250};` |
| Copy constructor | `Fee(const Fee &o)` | `Fee g = f;` |
| Destructor | `~Fee()` | End of scope, or `delete` |

## Fee with constructor

```cpp
#include <iostream>

class Fee {
 public:
  int amount;
  Fee(int a) : amount(a) {}
  ~Fee() {}
};

int main() {
  Fee f{1250};
  std::cout << f.amount << "\n";
  return 0;
}
```

```output
1250
```

## Watching the order

```cpp
#include <iostream>
#include <string>

class Ticket {
  std::string route_;

 public:
  Ticket() : route_("General") {
    std::cout << "Book " << route_ << "\n";
  }
  Ticket(const std::string &route) : route_(route) {
    std::cout << "Book " << route_ << "\n";
  }
  ~Ticket() { std::cout << "Cancel " << route_ << "\n"; }
};

int main() {
  Ticket a;
  Ticket b{"Chennai-Mumbai"};
  {
    Ticket c{"Pune-Nagpur"};
  }
  std::cout << "End of main\n";
  return 0;
}
```

```output
Book General
Book Chennai-Mumbai
Book Pune-Nagpur
Cancel Pune-Nagpur
End of main
Cancel Chennai-Mumbai
Cancel General
```

Step by step:

1. `a` and `b` are built in order.
2. `c` lives only inside the inner `{ }`, so it is destroyed as soon as that block ends.
3. At the end of `main`, `b` is destroyed before `a` — reverse order of creation.

> warn: Once you write any constructor, the compiler no longer gives you a free default constructor. `Fee f;` fails for the first sample unless you add `Fee() : amount(0) {}` or write `Fee() = default;` with a member initializer.

> tip: Prefer `: amount(a)` over assigning inside the constructor body. For `const` members and references it is the only way; for objects like `std::string` it avoids building twice.

?? Printed amount? | 0 | 1250* | Garbage | The constructor sets amount.
?? When does the destructor run? | Never | When the object is destroyed* | At compile time | End of scope or delete.
?? In the Ticket sample, which is cancelled last? | Pune-Nagpur | Chennai-Mumbai | General* | a was created first, so it is destroyed last.

Q: Explain the rule of three/five briefly.
A: If a class needs a custom destructor, copy constructor or copy assignment (usually because it manages a raw resource), it probably needs all three. Since C++11, add the move constructor and move assignment too, making five.
T: OOP


---

## private, getters and setters

If marks are a public `int`, any line of code can set them to -5 or 250, and the bug shows up only when the report card prints. **Encapsulation** stops that: data is `private`, and the only way in is through `public` functions that check the value. It is one of the four OOP pillars every viva asks about.

| Access | Same class | Derived class | Outside code |
|---|---|---|---|
| `private` | Yes | No | No |
| `protected` | Yes | Yes | No |
| `public` | Yes | Yes | Yes |

Members of a `class` are private until you write `public:`.

## Marks that reject bad values

```cpp
#include <iostream>

class Marks {
  int value = 0;

 public:
  void set(int m) {
    if (m >= 0 && m <= 100) value = m;
  }
  int get() const { return value; }
};

int main() {
  Marks m;
  m.set(42);
  m.set(-5);
  std::cout << m.get() << "\n";
  return 0;
}
```

```output
42
```

The invalid `-5` is ignored, so `value` stays 42. Code outside the class cannot write `m.value = -5;` — it does not compile.

## Wallet that reports failures

Silently ignoring bad input can hide bugs. A setter can also return whether it worked:

```cpp
#include <iostream>

class CanteenWallet {
  int balance_ = 0;

 public:
  bool recharge(int amt) {
    if (amt <= 0) return false;
    balance_ += amt;
    return true;
  }
  bool pay(int bill) {
    if (bill > balance_) return false;
    balance_ -= bill;
    return true;
  }
  int balance() const { return balance_; }
};

int main() {
  CanteenWallet w;
  w.recharge(200);
  std::cout << "Pay 70: " << w.pay(70) << "\n";
  std::cout << "Pay 500: " << w.pay(500) << "\n";
  std::cout << "Recharge -10: " << w.recharge(-10) << "\n";
  std::cout << "Balance " << w.balance() << "\n";
  return 0;
}
```

```output
Pay 70: 1
Pay 500: 0
Recharge -10: 0
Balance 130
```

The balance can never go negative, because every change passes through `pay` or `recharge`.

> warn: Writing a getter and setter for every field with no checks is not encapsulation — it is a public field with extra typing. Add a rule (range, sign, non-empty) or do not add the setter.

> note: Many style guides prefer few getters and meaningful actions (`pay`, `recharge`) over raw setters. For exams, a setter with validation scores well.

?? After invalid -5 set? | -5 | 42* | 0 | The setter ignores invalid values.
?? value member is? | public | private* | protected | Class members are private by default.
?? Final wallet balance? | 200 | 130* | -370 | 200 minus 70; the other two calls were refused.

Q: What is a friend function?
A: A non-member function that the class explicitly grants access to its private members, often used for operator overloads like <<. Use it sparingly; too many friends break encapsulation.
T: OOP


---

## Inheritance

College records have students, then undergraduates and postgraduates who are students with a few extra details. Writing `name` and `roll` again in every class is wasted work. **Inheritance** lets a derived class reuse the base class, and its types and constructor order are standard viva questions.

**Public inheritance** models "is-a": an `UnderGraduate` is a `Student`. The derived class gets the base's members and adds its own.

```cpp
#include <iostream>
#include <string>

class Student {
 public:
  std::string name;
  Student(std::string n) : name(std::move(n)) {}
};

class UnderGraduate : public Student {
 public:
  int year;
  UnderGraduate(std::string n, int y) : Student(n), year(y) {}
};

int main() {
  UnderGraduate u{"Ravi", 2};
  std::cout << u.name << " year " << u.year << "\n";
  return 0;
}
```

```output
Ravi year 2
```

`: Student(n)` calls the base constructor first; then `year` is set.

## Access after inheritance

| Base member | `public` inheritance | `protected` inheritance | `private` inheritance |
|---|---|---|---|
| public | public | protected | private |
| protected | protected | protected | private |
| private | not accessible | not accessible | not accessible |

Use `public` inheritance for is-a relationships; the other two are rare in student code.

## Constructor and destructor order, plus protected

```cpp
#include <iostream>
#include <string>

class Person {
 protected:
  std::string name_;

 public:
  Person(const std::string &n) : name_(n) { std::cout << "Person built\n"; }
  ~Person() { std::cout << "Person gone\n"; }
};

class Hosteller : public Person {
  int room_;

 public:
  Hosteller(const std::string &n, int room) : Person(n), room_(room) {
    std::cout << "Hosteller built\n";
  }
  ~Hosteller() { std::cout << "Hosteller gone\n"; }
  void show() const { std::cout << name_ << " in room " << room_ << "\n"; }
};

int main() {
  Hosteller h{"Neha", 214};
  h.show();
  return 0;
}
```

```output
Person built
Hosteller built
Neha in room 214
Hosteller gone
Person gone
```

Base parts are built first and destroyed last. `name_` is `protected`, so `Hosteller::show` can read it, but `main` cannot.

## Types of inheritance (syllabus list)

- Single: `B : A`
- Multilevel: `C : B`, `B : A`
- Multiple: `C : A, B`
- Hierarchical: `B : A` and `C : A`
- Hybrid: a mix of the above

> warn: Multiple inheritance with a shared base creates the diamond problem (two copies of the base). Avoid it in lab code unless the syllabus asks; `virtual` inheritance is the fix you mention in viva.

> tip: If the base class has no default constructor, every derived constructor must call a base constructor in its initializer list — otherwise you get a compile error.

?? u.name accessible because? | Friend | public in base* | Global | Public inheritance keeps public base members public.
?? year value? | 0 | 2* | Ravi | The second constructor argument.
?? Which line prints first for Hosteller h? | Hosteller built | Person built* | Neha in room 214 | The base part is constructed before the derived part.

Q: What does protected access mean?
A: A protected member is visible inside the class and its derived classes, but not to outside code — a middle ground between private and public.
T: OOP


---

## virtual functions and overriding

"What happens without the `virtual` keyword?" is a classic viva trap, and abstract classes appear in every OOP theory paper. Polymorphism lets one loop over a list of shapes call the right area formula for each, without `if` checks on the type.

**virtual** enables **runtime polymorphism**: a base-class pointer or reference calls the derived class's version of `area_hint()`.

```cpp
#include <iostream>

struct Shape {
  virtual void area_hint() const { std::cout << "Shape\n"; }
  virtual ~Shape() = default;
};

struct Circle : Shape {
  void area_hint() const override { std::cout << "Circle pi*r^2\n"; }
};

int main() {
  Circle c;
  Shape *p = &c;
  p->area_hint();
  return 0;
}
```

```output
Circle pi*r^2
```

`p` has type `Shape *` but points to a `Circle`. Because `area_hint` is virtual, the call is decided at run time by the real object.

## Compile time vs run time polymorphism

| Kind | Mechanism | Decided |
|---|---|---|
| Compile time (static) | Function overloading, templates | When compiling |
| Run time (dynamic) | `virtual` functions + base pointer/reference | When running, via the vtable |

## Abstract class and a list of shapes

```cpp
#include <iostream>
#include <memory>
#include <vector>

struct Shape {
  virtual double area() const = 0;
  virtual const char *name() const = 0;
  virtual ~Shape() = default;
};

struct Rect : Shape {
  double l, b;
  Rect(double l_, double b_) : l(l_), b(b_) {}
  double area() const override { return l * b; }
  const char *name() const override { return "Rect"; }
};

struct Circle : Shape {
  double r;
  explicit Circle(double r_) : r(r_) {}
  double area() const override { return 3.14 * r * r; }
  const char *name() const override { return "Circle"; }
};

int main() {
  std::vector<std::unique_ptr<Shape>> plot;
  plot.push_back(std::make_unique<Rect>(20, 15));
  plot.push_back(std::make_unique<Circle>(10));
  double total = 0;
  for (const auto &s : plot) {
    std::cout << s->name() << " " << s->area() << "\n";
    total += s->area();
  }
  std::cout << "Total " << total << "\n";
  return 0;
}
```

```output
Rect 300
Circle 314
Total 614
```

`= 0` makes a function **pure virtual**, so `Shape` is abstract: `Shape s;` does not compile. Each derived class must implement both functions.

> warn: Without `virtual`, a pointer-to-base calls the base version — the classic viva question. And without a virtual destructor, deleting a derived object through a base pointer is undefined behaviour.

> tip: Always write `override` on derived functions. If you misspell the name or forget `const`, the compiler reports an error instead of silently creating a new function.

?? What does the first sample print? | Shape | The Circle line* | Error | override dispatches to Circle at run time.
?? virtual destructor on base? | Optional always | Needed when deleting via base pointer* | Illegal | It ensures the derived destructor runs.
?? A class with one pure virtual function is? | Final | Abstract* | Static | It cannot be instantiated.

Q: What does a pure virtual function `= 0` do?
A: It makes the class abstract, so you cannot create objects of it; every concrete derived class must implement the function. This is how C++ expresses interfaces.
T: OOP


---

## Mini project — student roster class

Your OOP practical exam usually asks for a small class, a few objects and a printed report. This mini project does exactly that in two steps, using only what Part 3 taught: a class with private data, a constructor, const member functions, and a `vector` of objects.

## Plan

| Piece | Choice | Why |
|---|---|---|
| Data | `name_`, `marks_` private | Nobody can set marks to 250 |
| Setup | Constructor with initializer list | Object is valid from the start |
| Logic | `label()` const | Read-only, works on const objects |
| Collection | `std::vector<Student>` | Roster of any size |

## Step 1 — one class, two objects

```cpp
#include <iostream>
#include <string>

class Student {
  std::string name_;
  int marks_;

 public:
  Student(std::string n, int m) : name_(std::move(n)), marks_(m) {}
  std::string label() const {
    if (marks_ >= 75) return name_ + " Distinction";
    if (marks_ >= 35) return name_ + " Pass";
    return name_ + " Fail";
  }
};

int main() {
  Student a{"Meera", 82};
  Student b{"Jo", 28};
  std::cout << a.label() << "\n" << b.label() << "\n";
  return 0;
}
```

```output
Meera Distinction
Jo Fail
```

## Step 2 — a roster with a class summary

```cpp
#include <iostream>
#include <string>
#include <vector>

class Student {
  std::string name_;
  int marks_;

 public:
  Student(std::string n, int m) : name_(std::move(n)), marks_(m) {}
  int marks() const { return marks_; }
  std::string label() const {
    if (marks_ >= 75) return name_ + " Distinction";
    if (marks_ >= 35) return name_ + " Pass";
    return name_ + " Fail";
  }
};

int main() {
  std::vector<Student> roster;
  roster.push_back(Student{"Meera", 82});
  roster.emplace_back("Jo", 28);
  roster.emplace_back("Arjun", 64);
  roster.emplace_back("Fatima", 91);

  int total = 0, passed = 0;
  for (const Student &s : roster) {
    std::cout << s.label() << "\n";
    total += s.marks();
    if (s.marks() >= 35) passed++;
  }
  std::cout << "Passed " << passed << " of " << roster.size() << "\n";
  std::cout << "Class average " << static_cast<double>(total) / roster.size() << "\n";
  return 0;
}
```

```output
Meera Distinction
Jo Fail
Arjun Pass
Fatima Distinction
Passed 3 of 4
Class average 66.25
```

How it works:

1. `push_back(Student{...})` builds a temporary object and moves it in; `emplace_back("Jo", 28)` builds the object directly inside the vector from constructor arguments.
2. The loop uses `const Student &` so no object is copied.
3. `static_cast<double>` avoids integer division: 265 / 4 would give 66.

> warn: Writing `total / roster.size()` with both sides integers prints 66, not 66.25. Cast one side to `double` before dividing.

> tip: Extend it yourself for practice: add a `topper()` function that returns the student with the highest marks, or sort the roster by marks.

?? Meera line? | Meera Pass | Meera Distinction* | Fail | 82 is at least 75.
?? Encapsulation here? | All public | private fields, public methods* | No class | name_ and marks_ are hidden.
?? Class average printed? | 66 | 66.25* | 265 | 265 divided by 4 as a double.

Q: How do you store several Student objects and print them?
A: Use `std::vector<Student> list;`, add objects with `push_back` or `emplace_back`, then loop with a range-for over `const Student &` calling `label()`.
T: Projects


---

## std::string in depth

Names, roll numbers like "21BCA045" and email IDs are all text. In C you fought with `strcpy`, buffer sizes and missing `'\0'`. `std::string` manages its own memory, so string questions in coding rounds become short and safe.

**string** supports `+`, `size()`, `substr`, `find` and comparison with `==` and `<`.

| Operation | Example | Result |
|---|---|---|
| Join | `a + " " + b` | New string |
| Length | `s.size()` | Number of chars |
| Part | `s.substr(pos, len)` | Copy of a slice |
| Search | `s.find("BCA")` | Index, or `std::string::npos` |
| Compare | `a == b`, `a < b` | Dictionary order |
| Character | `s[i]` | One `char` |

## Joining and length

```cpp
#include <iostream>
#include <string>

int main() {
  std::string college = "Riverside";
  std::string dept = "BCA";
  std::string tag = college + " " + dept;
  std::cout << tag << " len=" << tag.size() << "\n";
  return 0;
}
```

```output
Riverside BCA len=13
```

9 letters + 1 space + 3 letters = 13.

## Decoding a roll number

```cpp
#include <cctype>
#include <iostream>
#include <string>

int main() {
  std::string roll = "21BCA045";
  std::string year = roll.substr(0, 2);
  std::string course = roll.substr(2, 3);
  int serial = std::stoi(roll.substr(5));
  std::cout << "Year 20" << year << ", course " << course
            << ", serial " << serial << "\n";

  std::size_t pos = roll.find("BCA");
  if (pos != std::string::npos) std::cout << "BCA found at " << pos << "\n";

  std::string name = "anita rao";
  name[0] = static_cast<char>(std::toupper(name[0]));
  std::cout << name << "\n";
  std::cout << (std::string("Arjun") < "Anita" ? "Arjun first" : "Anita first") << "\n";
  return 0;
}
```

```output
Year 2021, course BCA, serial 45
BCA found at 2
Anita rao
Anita first
```

- `substr(5)` with no length takes everything to the end: `"045"`, and `stoi` turns it into the number 45.
- Comparison is letter by letter: `'n'` comes before `'r'`, so "Anita" is smaller.

> warn: `find` returns `std::string::npos` (a huge unsigned value), not -1, when nothing is found. Always compare with `npos` before using the position.

> tip: `getline(std::cin, s)` reads a full line including spaces, which you need for full names like "Anita Rao".

?? Printed length? | 9 | 13* | 15 | Includes the space between the words.
?? string + is used for? | Bitwise | Concatenation* | Compare | The operator is overloaded to join strings.
?? roll.substr(2, 3) on "21BCA045" gives? | 21B | BCA* | 045 | Start at index 2, take 3 characters.

Q: When do you use c_str()?
A: It returns a const char pointer for C APIs like printf or fopen. The pointer becomes invalid if the string is modified or destroyed, so use it immediately and prefer C++ APIs where possible.
T: STL


---

## vector — iteration and algorithms prep

Sorting a mark list, inserting a late admission in the middle, removing a dropped student — these vector operations appear in almost every STL lab. They all use **iterators**, the same idea every STL algorithm builds on, so learn them here once.

An **iterator** marks a position in a container. `v.begin()` is the first element; `v.end()` is one past the last.

| Expression | Meaning |
|---|---|
| `v.begin()` | Iterator to the first element |
| `v.end()` | One past the last (never dereference it) |
| `*it` | Element at the iterator |
| `++it` | Move to the next element |
| `v.begin() + 2` | Third element (vectors allow jumps) |
| `v.insert(it, x)` | Insert `x` before `it` |
| `v.erase(it)` | Remove the element at `it` |

## Sort marks ascending

```cpp
#include <algorithm>
#include <iostream>
#include <vector>

int main() {
  std::vector<int> v = {42, 18, 35};
  std::sort(v.begin(), v.end());
  std::cout << v[0] << " " << v[1] << " " << v[2] << "\n";
  return 0;
}
```

```output
18 35 42
```

## Iterator loop, insert and erase

```cpp
#include <algorithm>
#include <functional>
#include <iostream>
#include <vector>

void print(const std::vector<int> &v) {
  for (auto it = v.begin(); it != v.end(); ++it) {
    if (it != v.begin()) std::cout << " ";
    std::cout << *it;
  }
  std::cout << "\n";
}

int main() {
  std::vector<int> marks = {55, 72, 40};
  marks.insert(marks.begin() + 1, 90);
  print(marks);
  marks.erase(marks.begin());
  print(marks);
  marks.push_back(85);
  std::sort(marks.begin(), marks.end(), std::greater<int>());
  print(marks);
  std::cout << "size " << marks.size() << "\n";
  return 0;
}
```

```output
55 90 72 40
90 72 40
90 85 72 40
size 4
```

Step by step:

1. `insert(begin() + 1, 90)` puts 90 before the old second element.
2. `erase(begin())` removes 55; everything after shifts left.
3. `push_back(85)` adds at the end, then `std::greater<int>()` makes `sort` descending.

Inserting or erasing in the middle shifts elements, so it is O(n). `push_back` at the end is O(1) on average.

> warn: An iterator is invalidated when the vector reallocates (for example during `push_back` past capacity), and `insert`/`erase` invalidate iterators at or after the change point. Never keep using an old iterator after modifying the vector — reacquire it.

> note: Every STL algorithm takes a half-open range `[first, last)`. That is why `sort(v.begin(), v.end())` sorts the whole vector and `sort(v.begin(), v.begin() + 3)` sorts only the first three.

?? After sort first element? | 42 | 18* | 35 | Ascending order puts the smallest first.
?? sort needs which header? | vector only | algorithm* | string | std::sort is declared in algorithm.
?? After insert(begin() + 1, 90) on {55, 72, 40}? | 90 55 72 40 | 55 90 72 40* | 55 72 90 40 | It inserts before the element at index 1.

Q: What do begin() and end() return?
A: Iterators forming a half-open range [begin, end); end points one past the last element. Every STL algorithm uses this convention, and an empty container has begin equal to end.
T: STL


---

## map and set

"Count how many times each word appears" and "remove duplicate roll numbers" are two of the most frequent coding-round questions. A `map` solves the first in five lines and a `set` solves the second in one. Both keep their keys sorted automatically.

- **map** stores key → value pairs (roll → marks). Keys are unique and kept sorted.
- **set** stores unique keys only, kept sorted.

| Container | Stores | Order | Lookup |
|---|---|---|---|
| `std::map<K, V>` | key–value pairs | Sorted by key | O(log n) |
| `std::set<K>` | unique keys | Sorted | O(log n) |
| `std::unordered_map<K, V>` | key–value pairs | No order | O(1) average |

## Roll lookup

```cpp
#include <iostream>
#include <map>

int main() {
  std::map<int, int> marks;
  marks[101] = 78;
  marks[102] = 65;
  std::cout << marks[101] << " " << marks[102] << "\n";
  return 0;
}
```

```output
78 65
```

## Counting canteen orders and removing duplicates

```cpp
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <vector>

int main() {
  std::vector<std::string> orders = {"dosa", "tea", "dosa", "samosa", "tea", "dosa"};
  std::map<std::string, int> count;
  for (const auto &item : orders) count[item]++;
  for (const auto &[item, n] : count) std::cout << item << " " << n << "\n";

  if (count.find("idli") == count.end()) std::cout << "No idli orders\n";

  std::set<int> rolls = {104, 101, 104, 103, 101};
  std::cout << "Unique rolls:";
  for (int r : rolls) std::cout << " " << r;
  std::cout << " (" << rolls.size() << ")\n";
  return 0;
}
```

```output
dosa 3
samosa 1
tea 2
No idli orders
Unique rolls: 101 103 104 (3)
```

How it works:

1. `count[item]++` creates the key with value 0 the first time, then adds 1.
2. Iteration visits keys in sorted (alphabetical) order, not insertion order.
3. `const auto &[item, n]` is a C++17 structured binding: it unpacks each pair into two names.
4. The set silently drops the repeated 104 and 101.

> warn: `marks[999]` on a missing key does not fail — it **inserts** 999 with value 0. Use `find` or `count` to test for a key, and `.at(key)` when a missing key is an error (it throws `std::out_of_range`).

> note: `map` keeps keys sorted using a balanced tree; `unordered_map` uses hashing for O(1) average lookup but no order. Mention both in advanced interviews.

?? marks[101]? | 65 | 78* | 101 | The value stored for key 101.
?? Count printed for dosa? | 1 | 3* | 6 | dosa appears three times in orders.
?? Size of the set built from 104, 101, 104, 103, 101? | 5 | 3* | 2 | A set keeps only unique keys.

Q: What happens if a key is missing and you use operator[] on a map?
A: It inserts that key with a default value (0 for int) and returns it. Use find or count when you do not want a silent insert, or at() when a missing key should throw.
T: STL


---

## STL algorithms — count, find, max

In timed coding rounds, writing your own loop for "find the topper" or "count the passes" wastes minutes and invites off-by-one bugs. The `<algorithm>` and `<numeric>` headers already have tested versions. Knowing their names also answers the viva question "name some STL algorithms".

All of them work on an iterator range `[first, last)`, so they work on vectors, arrays, strings and more.

| Algorithm | Header | Returns |
|---|---|---|
| `std::count_if(f, l, pred)` | algorithm | How many elements match |
| `std::find(f, l, x)` | algorithm | Iterator to `x`, or `l` if absent |
| `std::max_element(f, l)` | algorithm | Iterator to the largest |
| `std::min_element(f, l)` | algorithm | Iterator to the smallest |
| `std::accumulate(f, l, init)` | numeric | Sum starting from `init` |
| `std::reverse(f, l)` | algorithm | Nothing; reverses in place |

## Count passes ≥ 35

```cpp
#include <algorithm>
#include <iostream>
#include <vector>

int main() {
  std::vector<int> m = {40, 28, 72, 34};
  auto pass = std::count_if(m.begin(), m.end(), [](int x) { return x >= 35; });
  std::cout << "Pass count=" << pass << "\n";
  return 0;
}
```

```output
Pass count=2
```

Only 40 and 72 are at least 35; 34 just misses.

## Topper, total and search

```cpp
#include <algorithm>
#include <iostream>
#include <numeric>
#include <vector>

int main() {
  std::vector<int> m = {40, 28, 72, 34, 66};
  auto top = std::max_element(m.begin(), m.end());
  auto low = std::min_element(m.begin(), m.end());
  int total = std::accumulate(m.begin(), m.end(), 0);
  std::cout << "Top " << *top << " at index " << (top - m.begin()) << "\n";
  std::cout << "Lowest " << *low << ", total " << total << "\n";

  auto it = std::find(m.begin(), m.end(), 34);
  if (it != m.end()) std::cout << "34 found at index " << (it - m.begin()) << "\n";
  if (std::find(m.begin(), m.end(), 99) == m.end()) std::cout << "99 not found\n";

  std::reverse(m.begin(), m.end());
  std::cout << "First after reverse " << m.front() << "\n";
  return 0;
}
```

```output
Top 72 at index 2
Lowest 28, total 240
34 found at index 3
99 not found
First after reverse 66
```

`max_element` returns an iterator, not the value: `*top` is the value, and `top - m.begin()` is its index.

> warn: `std::accumulate(v.begin(), v.end(), 0)` adds in `int` because the starting value `0` is an int. For decimal totals write `0.0`, otherwise every double is truncated as it is added.

> tip: A lambda like `[](int x) { return x >= 35; }` is an inline function object. In viva, describe it as "an unnamed function written at the place it is used".

?? How many pass? | 3 | 2* | 4 | 40 and 72 only.
?? count_if returns? | Index | Count of matches* | Iterator | The number of elements meeting the predicate.
?? max_element returns? | The largest value | An iterator to the largest* | Its index | Dereference it with the star operator to get the value.

Q: Name three STL algorithms besides sort.
A: find, count_if, max_element, reverse, binary_search (on a sorted range), lower_bound, and accumulate from the numeric header.
T: STL


---

## Function templates

Without templates you would write `maxInt`, `maxDouble` and `maxString` — three copies of the same logic. Templates are also why `vector<int>` and `vector<string>` exist, so "what is a template?" comes up in almost every C++ interview.

A **template** is a recipe the compiler uses to generate a function (or class) for each type you use it with.

```cpp
#include <iostream>

template <typename T>
T maxOf(T a, T b) {
  return a > b ? a : b;
}

int main() {
  std::cout << maxOf(3, 7) << " " << maxOf(3.5, 2.1) << "\n";
  return 0;
}
```

```output
7 3.5
```

## What the compiler does, step by step

1. It sees `maxOf(3, 7)`; both arguments are `int`, so `T = int`.
2. It generates `int maxOf(int, int)` from the recipe (this is called instantiation).
3. For `maxOf(3.5, 2.1)` it deduces `T = double` and generates a second version.
4. Types you never use produce no code.

| Term | Meaning |
|---|---|
| `template <typename T>` | Declares a type parameter `T` |
| Deduction | Compiler works out `T` from the arguments |
| Explicit argument | `maxOf<double>(3, 2.5)` forces `T` |
| Instantiation | Generating real code for one `T` |

## A template for any vector, and a class template

```cpp
#include <iostream>
#include <string>
#include <vector>

template <typename T>
T total(const std::vector<T> &items) {
  T sum{};
  for (const T &x : items) sum += x;
  return sum;
}

template <typename T>
class Pair {
 public:
  T first, second;
  Pair(T a, T b) : first(a), second(b) {}
  T bigger() const { return first > second ? first : second; }
};

int main() {
  std::vector<int> fees = {1200, 800, 450};
  std::vector<double> bills = {35.5, 20.25};
  std::vector<std::string> parts = {"Hos", "tel"};
  std::cout << total(fees) << " " << total(bills) << " " << total(parts) << "\n";

  Pair<int> score{186, 201};
  std::cout << "Higher innings " << score.bigger() << "\n";
  return 0;
}
```

```output
2450 55.75 Hostel
Higher innings 201
```

`T sum{}` starts at zero for numbers and at an empty string for `std::string`, so one function adds numbers and joins text. For a class template you usually write the type yourself: `Pair<int>`.

> warn: `maxOf(3, 2.5)` does not compile: `T` would have to be both `int` and `double`. Fix it with `maxOf<double>(3, 2.5)` or by writing `3.0`.

> note: Template definitions normally live in header files, because the compiler needs the full body in every file that instantiates them.

?? Integer max? | 3 | 7* | 10 | maxOf(3, 7) instantiates with int.
?? typename T means? | Type parameter* | Text | Template only for int | T is a placeholder for a type.
?? total(parts) with Hos and tel prints? | Hos | Hostel* | Error | T is std::string, so += joins the parts.

Q: Give an example of a class template.
A: `template <typename T> class Stack { ... };` — and every STL container (vector, map, set) is a class template, which is why you write `vector<int>`.
T: Templates


---

## unique_ptr and memory safety

Memory leaks and double `delete` are the bugs that crash long-running lab projects and appear in interview questions like "what is RAII?". Smart pointers make the compiler-generated destructor do the `delete` for you, so you cannot forget it.

**unique_ptr** owns a heap object and deletes it automatically when the `unique_ptr` goes out of scope. Prefer it over raw `new`/`delete` in modern C++.

```cpp
#include <iostream>
#include <memory>

int main() {
  auto p = std::make_unique<int>(42);
  std::cout << *p << "\n";
  return 0;
}
```

```output
42
```

No `delete` anywhere, yet no leak: when `p` dies at the end of `main`, it deletes the int.

## The three main smart pointers

| Type | Owners | Copyable | Use for |
|---|---|---|---|
| `std::unique_ptr<T>` | Exactly one | No (move only) | Default choice |
| `std::shared_ptr<T>` | Many, reference counted | Yes | Truly shared ownership |
| `std::weak_ptr<T>` | Observes a shared_ptr | Yes | Breaking reference cycles |

## Ownership in action

```cpp
#include <iostream>
#include <memory>
#include <string>
#include <utility>

class Locker {
  std::string owner_;

 public:
  explicit Locker(std::string o) : owner_(std::move(o)) {
    std::cout << "Locker for " << owner_ << "\n";
  }
  ~Locker() { std::cout << "Locker freed (" << owner_ << ")\n"; }
};

int main() {
  auto a = std::make_unique<Locker>("Priya");
  std::unique_ptr<Locker> b = std::move(a);
  std::cout << "a empty: " << (a == nullptr) << "\n";

  auto s1 = std::make_shared<int>(500);
  {
    auto s2 = s1;
    std::cout << "owners: " << s1.use_count() << "\n";
  }
  std::cout << "owners: " << s1.use_count() << "\n";
  std::cout << "End of main\n";
  return 0;
}
```

```output
Locker for Priya
a empty: 1
owners: 2
owners: 1
End of main
Locker freed (Priya)
```

Step by step:

1. `std::move(a)` hands ownership to `b`; `a` becomes null. Writing `b = a;` would not compile, because a `unique_ptr` cannot be copied.
2. Copying `s1` into `s2` raises the shared count to 2; when `s2` leaves its block, the count drops to 1.
3. At the end of `main`, `b` deletes the locker and its destructor prints.

> warn: Never create two smart pointers from the same raw pointer, and never `delete` memory a smart pointer owns — the memory gets deleted twice. Create objects with `make_unique` / `make_shared` instead of `new`.

> note: Full syllabus depth varies — some labs still use `new` and `delete`. Know both, and say "RAII: the resource is released in the destructor" in viva.

?? Printed value? | 0 | 42* | Address | The owned int is dereferenced.
?? make_unique advantage? | Slower | Exception-safe allocation, no raw new* | Required in C++98 | make_unique is a C++14 helper.
?? Can you copy a unique_ptr with b = a? | Yes | No, only move it* | Only in C++20 | Single ownership means copy is deleted.

Q: Explain shared_ptr vs unique_ptr in one line each.
A: unique_ptr has a single owner and is move-only, with no extra cost over a raw pointer; shared_ptr keeps a reference count and deletes the object when the last owner goes away.
T: Memory


---

## File streams

Record-keeping lab programs (student records, library books, hostel fees) must save data to a file and read it back after the program restarts. Examiners also check that you handle "file not found" instead of printing garbage.

C++ file streams work like `cin` and `cout`, so you already know the syntax.

| Class | Header | Purpose |
|---|---|---|
| `std::ofstream` | fstream | Write to a file (`<<`) |
| `std::ifstream` | fstream | Read from a file (`>>`, `getline`) |
| `std::fstream` | fstream | Read and write |

| Open mode | Effect |
|---|---|
| default for ofstream | Create or truncate (empty) the file |
| `std::ios::app` | Append at the end |
| `std::ios::binary` | No newline translation |

## Write, then read with checks

The checker runs samples from a working folder it does not control, so the sample writes to the system temp folder.

```cpp
#include <filesystem>
#include <fstream>
#include <iostream>

int main() {
  const auto path = std::filesystem::temp_directory_path() / "score.txt";
  {
    std::ofstream out(path);
    if (!out) {
      std::cout << "Cannot create file\n";
      return 1;
    }
    out << 88;
  }
  std::ifstream in(path);
  if (!in) {
    std::cout << "Cannot open file\n";
    return 1;
  }
  int s = 0;
  if (!(in >> s)) {
    std::cout << "File did not contain a number\n";
    return 1;
  }
  std::cout << "Read " << s << "\n";
  in.close();
  std::filesystem::remove(path);
  return 0;
}
```

```output
Read 88
```

The inner `{ }` block closes `out` before reading, so the data is flushed to disk.

## Lines, append and a missing file

```cpp
#include <filesystem>
#include <fstream>
#include <iostream>
#include <string>

int main() {
  const auto dir = std::filesystem::temp_directory_path();
  const auto path = dir / "hostel_fees.txt";
  {
    std::ofstream out(path);
    out << "Anita 18000\n";
  }
  {
    std::ofstream out(path, std::ios::app);
    out << "Ravi 21500\n";
  }
  std::ifstream in(path);
  std::string name;
  int fee = 0, total = 0;
  while (in >> name >> fee) {
    std::cout << name << " pays " << fee << "\n";
    total += fee;
  }
  std::cout << "Total " << total << "\n";

  std::ifstream missing(dir / "no_such_file_123.txt");
  if (!missing) std::cout << "Missing file detected\n";
  std::filesystem::remove(path);
  return 0;
}
```

```output
Anita pays 18000
Ravi pays 21500
Total 39500
Missing file detected
```

`while (in >> name >> fee)` stops cleanly at end of file, because the stream turns false when a read fails.

> warn: Never assume `open` worked. Check `if (!in)` right after opening and check every read; an unchecked failed read leaves your variable unchanged and the program prints a wrong value silently.

> tip: Do not loop with `while (!in.eof())` — it runs one extra time after the last record. Loop on the read itself, as in the second sample.

?? Printed after read? | 88* | 0 | File | The program wrote 88 and read it back.
?? ofstream << is used to? | Read | Write to the file* | Append only | Same syntax as cout.
?? if (!in) right after opening checks? | File is empty | File opened successfully or not* | End of file | A stream converts to false when it is in a failed state.

Q: What does the ios::app mode do?
A: It opens the file for writing at the end, so existing content is kept — useful for log files and adding new records without truncating old ones.
T: Files


---

## try, catch and throw

A fee calculator that divides by zero or accepts marks of 140 should not crash or print nonsense. Exceptions let the function that detects the problem report it, and let a caller far away decide what to do. "Explain try, catch and throw" is a standard 5-mark theory question.

- **throw** signals an error and leaves the current function immediately.
- **try** marks code that may throw.
- **catch** handles a matching exception type.

## Divide safely

```cpp
#include <iostream>
#include <stdexcept>

int safe_div(int a, int b) {
  if (b == 0) throw std::runtime_error("divide by zero");
  return a / b;
}

int main() {
  try {
    std::cout << safe_div(10, 2) << "\n";
    safe_div(1, 0);
    std::cout << "never printed\n";
  } catch (const std::exception &e) {
    std::cout << "caught: " << e.what() << "\n";
  }
  return 0;
}
```

```output
5
caught: divide by zero
```

After the throw, the rest of the `try` block is skipped and control jumps to the `catch`.

## Common standard exceptions

| Exception | Thrown by / used for |
|---|---|
| `std::invalid_argument` | `std::stoi("abc")`, bad input values |
| `std::out_of_range` | `vector::at`, `map::at` with a bad key |
| `std::runtime_error` | Errors found while running |
| `std::bad_alloc` | `new` cannot get memory |

All derive from `std::exception`, so `catch (const std::exception &e)` catches any of them.

## Validating marks with several catch blocks

```cpp
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>

int parseMarks(const std::string &text) {
  int m = std::stoi(text);
  if (m < 0 || m > 100) throw std::out_of_range("marks must be 0-100");
  return m;
}

int main() {
  std::vector<std::string> inputs = {"78", "140", "abc"};
  for (const auto &s : inputs) {
    try {
      int m = parseMarks(s);
      std::cout << "Saved " << m << "\n";
    } catch (const std::out_of_range &e) {
      std::cout << s << ": " << e.what() << "\n";
    } catch (const std::invalid_argument &) {
      std::cout << s << ": not a number\n";
    }
  }
  std::cout << "Done\n";
  return 0;
}
```

```output
Saved 78
140: marks must be 0-100
abc: not a number
Done
```

The loop continues after each error, because each item has its own `try`. `parseMarks` is called before printing starts; inside one `cout` chain, "Saved " could already be printed when the throw happens. Catch blocks are tried top to bottom; the first matching type wins.

> warn: Catch by `const` reference (`const std::exception &e`), not by value — catching by value slices a derived exception down to the base type. Also, do not use exceptions for normal control flow in tight loops.

> note: Viva link to RAII: when an exception unwinds the stack, destructors of local objects still run, so files and smart pointers are released automatically.

?? First line printed? | 5* | caught | Error | 10 / 2 succeeds before the throw.
?? What happens at safe_div(1, 0)? | Prints 0 | Throws, and the catch block runs* | Crash | The exception path skips the rest of try.
?? std::stoi("abc") throws? | out_of_range | invalid_argument* | runtime_error | No digits could be converted.

Q: How is RAII connected to exceptions?
A: When an exception is thrown, stack objects are destroyed as the stack unwinds, so locks, files and memory wrapped in RAII types are released automatically without extra cleanup code.
T: Exceptions


---

## Lambdas with STL

"Sort students by marks, highest first" or "count fees above a limit" needs a small rule passed to an STL algorithm. Writing a separate named function for each tiny rule clutters the file. A **lambda** writes the rule right where it is used, and capture lists are a favourite output-prediction topic.

Syntax: `[capture](params) { body }`

| Capture | Meaning |
|---|---|
| `[]` | Uses no outside variables |
| `[x]` | Copies `x` when the lambda is created |
| `[&x]` | Refers to the real `x` |
| `[=]` | Copies every outside variable it uses |
| `[&]` | Refers to every outside variable it uses |

## Filter fees above 1000

```cpp
#include <algorithm>
#include <iostream>
#include <vector>

int main() {
  std::vector<int> fees = {800, 1200, 500, 1500};
  int threshold = 1000;
  auto count = std::count_if(fees.begin(), fees.end(), [&](int x) {
    return x > threshold;
  });
  std::cout << count << "\n";
  return 0;
}
```

```output
2
```

`[&]` captures `threshold` by reference, so the lambda reads the variable from `main`.

## Sorting by marks and capture by value vs reference

```cpp
#include <algorithm>
#include <iostream>
#include <string>
#include <vector>

struct Student {
  std::string name;
  int marks;
};

int main() {
  std::vector<Student> cls = {{"Anita", 72}, {"Ravi", 88}, {"Meera", 65}};
  std::sort(cls.begin(), cls.end(),
            [](const Student &a, const Student &b) { return a.marks > b.marks; });
  for (const auto &s : cls) std::cout << s.name << " " << s.marks << "\n";

  int bonus = 5;
  auto byValue = [bonus](int m) { return m + bonus; };
  auto byRef = [&bonus](int m) { return m + bonus; };
  bonus = 10;
  std::cout << byValue(60) << " " << byRef(60) << "\n";
  return 0;
}
```

```output
Ravi 88
Anita 72
Meera 65
65 70
```

How it works:

1. `sort` calls the lambda to ask "should `a` come before `b`?"; returning `a.marks > b.marks` gives descending order.
2. `byValue` copied `bonus` when it was 5, so later changes do not affect it.
3. `byRef` reads the current `bonus`, which is 10 by the time it is called.

> warn: A lambda that captures by reference must not outlive the variables it refers to. Returning `[&]` lambdas from a function, or storing them for later, leaves dangling references.

> tip: In viva, call a lambda "an unnamed function object written at the call site". Use a named function instead when the rule is long or reused in several places.

?? Count above 1000? | 3 | 2* | 4 | 1200 and 1500.
?? What does the capture [&] mean? | Copy all | Refer to outside variables by reference* | No capture | The ampersand means by reference.
?? byValue(60) prints? | 70 | 65* | 60 | bonus was copied as 5 when the lambda was made.

Q: When do you use a lambda instead of a named function?
A: For a short, one-off rule at the call site, such as a sort order or a filter. Use a named function when the logic is long, reused, or needs its own tests.
T: Modern C++


---

## Mini project — STL gradebook

The "record of students" practical is the most common C++ lab final: store marks, find the lowest and highest, rank the class and print a report. With `map`, `vector`, `sort` and a lambda it takes a page instead of three, and each line is easy to explain in the viva.

## Plan

| Need | STL tool |
|---|---|
| Name → marks, no duplicate names | `std::map<std::string, int>` |
| Values in marks order | `std::vector` + `std::sort` |
| Rank by marks | `vector` of pairs + sort with a lambda |
| Class average | `std::accumulate` |

## Step 1 — lowest and highest marks

```cpp
#include <algorithm>
#include <iostream>
#include <map>
#include <string>
#include <vector>

int main() {
  std::map<std::string, int> book{{"Anita", 40}, {"Ravi", 38}};
  std::vector<int> vals;
  for (const auto &p : book) vals.push_back(p.second);
  std::sort(vals.begin(), vals.end());
  std::cout << "Low=" << vals.front() << " High=" << vals.back() << "\n";
  return 0;
}
```

```output
Low=38 High=40
```

## Step 2 — full report with ranks

```cpp
#include <algorithm>
#include <iomanip>
#include <iostream>
#include <map>
#include <numeric>
#include <string>
#include <utility>
#include <vector>

int main() {
  std::map<std::string, int> book{
      {"Anita", 72}, {"Ravi", 88}, {"Meera", 65}, {"Jo", 30}, {"Kiran", 91}};

  std::vector<std::pair<std::string, int>> ranked(book.begin(), book.end());
  std::sort(ranked.begin(), ranked.end(),
            [](const auto &a, const auto &b) { return a.second > b.second; });

  int rank = 1;
  for (const auto &[name, marks] : ranked) {
    std::cout << rank++ << ". " << std::left << std::setw(6) << name << marks
              << (marks >= 35 ? "" : "  (re-test)") << "\n";
  }

  int total = std::accumulate(ranked.begin(), ranked.end(), 0,
                              [](int sum, const auto &p) { return sum + p.second; });
  std::cout << std::fixed << std::setprecision(1)
            << "Average " << static_cast<double>(total) / ranked.size() << "\n";
  std::cout << "Lookup Meera: " << book.at("Meera") << "\n";
  return 0;
}
```

```output
1. Kiran 91
2. Ravi  88
3. Anita 72
4. Meera 65
5. Jo    30  (re-test)
Average 69.2
Lookup Meera: 65
```

How it works:

1. The `vector` is built straight from the map's range, copying every (name, marks) pair.
2. `sort` with a lambda orders pairs by marks, highest first.
3. `accumulate` with a lambda adds only the `.second` of each pair: 91 + 88 + 72 + 65 + 30 = 346, and 346 / 5 = 69.2.
4. `book.at("Meera")` looks up by name and would throw if the name were missing.

> note: A map iterates in alphabetical key order, which differs from marks order — that is why we copy into a vector and sort by value.

> warn: Using `book["Meeraa"]` with a typo silently inserts a new student with 0 marks and changes your average. Use `at()` or `find()` for lookups.

?? High marks in step 1? | 38 | 40* | Anita | back() of the sorted values.
?? map key type here? | int | string* | char | Student names are the keys.
?? Who is rank 1 in step 2? | Ravi | Kiran* | Anita | 91 is the highest marks.

Q: How would you upgrade this gradebook to store a full Student class?
A: Use `std::map<int, Student>` keyed by roll number for fast lookup, or `std::vector<Student>` if a linear search is acceptable for a small class; sort with a lambda comparing the marks member.
T: Projects


---

## Move semantics (overview)

Copying a vector of 10,000 marks copies all 10,000 numbers. Often the old vector is never used again, so the copy is wasted work. **Move semantics** (C++11) let the new object take over the old one's memory instead. Interviewers ask about it even for freshers, usually as "what does `std::move` do?".

## Copy vs move

| | Copy | Move |
|---|---|---|
| Triggered by | `b = a;` | `b = std::move(a);` or a temporary |
| Work for a vector of n items | Allocate and copy n items: O(n) | Take the internal pointer: O(1) |
| Source afterwards | Unchanged | Valid but unspecified state |
| Special members | Copy constructor / copy assignment | Move constructor / move assignment |

```cpp
#include <iostream>
#include <string>
#include <utility>

int main() {
  std::string a = "hello cricket";
  std::string b = std::move(a);
  std::cout << "b=" << b << " a empty=" << a.empty() << "\n";
  return 0;
}
```

```output
b=hello cricket a empty=1
```

`std::move` itself moves nothing: it is a cast that marks `a` as "may be moved from" (an rvalue). The string's move constructor then takes `a`'s buffer. The standard only promises `a` is left in a valid but unspecified state; common libraries leave a moved-from string empty, which is what you see here.

## Moving into a vector and reusing the source

```cpp
#include <iostream>
#include <string>
#include <utility>
#include <vector>

int main() {
  std::vector<std::string> roster;
  std::string name = "Anita Rao";
  roster.push_back(name);
  roster.push_back(std::move(name));
  name = "Ravi Kumar";
  roster.push_back(std::move(name));

  for (const auto &n : roster) std::cout << n << "\n";

  std::vector<int> marks(10000, 50);
  std::vector<int> archive = std::move(marks);
  std::cout << "archive " << archive.size() << ", marks now reassigned to ";
  marks = {35};
  std::cout << marks.size() << "\n";
  return 0;
}
```

```output
Anita Rao
Anita Rao
Ravi Kumar
archive 10000, marks now reassigned to 1
```

Step by step:

1. The first `push_back(name)` copies; `name` still holds "Anita Rao".
2. `push_back(std::move(name))` moves; `name` is now unspecified.
3. Assigning `"Ravi Kumar"` gives `name` a known value again, so reusing it is safe.
4. Moving the 10,000-element vector just hands over its buffer.

> warn: After a move the source is valid but unspecified. Calls with no preconditions such as `empty()`, `size()` or assignment are allowed, but never rely on its old value — assign a new value before you reuse it.

> note: Returning a local object from a function (`return v;`) is already moved or elided automatically. Writing `return std::move(v);` can actually block that optimisation, so do not add it.

?? a.empty() after move in this sample? | 0 | 1 meaning true* | Error | Valid but unspecified state; common libraries leave a moved-from string empty.
?? std::move does? | Copy always | Cast to rvalue so a move can happen* | Delete | It enables the move constructor or move assignment.
?? Moving a 10,000-element vector costs about? | 10,000 copies | A few pointer assignments* | Nothing is transferred | The buffer pointer is handed over, O(1).

Q: Compare copy and move cost for a large vector.
A: A copy allocates new memory and duplicates every element, O(n). A move takes over the internal pointer, size and capacity, O(1), and leaves the source valid but unspecified.
T: Modern C++


---

## Practice — 10 C++ drills

These ten drills match the questions set in C++ lab exams and placement coding rounds. Try each one yourself first, trace it on paper, and only then read the solution. Problems get harder as you go: 1–3 are warm-ups, 4–7 use classes and STL, 8–10 use templates, exceptions and theory.

| Problems | Skill | Lessons to revisit |
|---|---|---|
| 1–3 | IO, vector, string | Part 2, string |
| 4–5 | Classes, inheritance | Part 3 |
| 6–7 | map, sort | Part 4 |
| 8–10 | Templates, exceptions, theory | Part 5 |

## Problems

1. **(Easy)** Three innings scores are fixed in `main`: 45, 78, 62. Print the highest using only `if`. *Hint: keep a `best` variable and compare it with each score.*
2. **(Easy)** Store 5 marks in a `vector<int>` and print the average as a `double`. *Hint: make the sum a `double`, or cast before dividing.*
3. **(Easy)** Reverse the order of words in "I love cricket". *Hint: `std::istringstream` splits on spaces; push the words into a vector and print it backwards.*
4. **(Medium)** Write class `Rectangle` with a constructor and an `area()` method. *Hint: keep length and breadth private.*
5. **(Medium)** Derive `Square` from `Rectangle` so a square of side 4 reports area 16. *Hint: call the base constructor with the side twice.*
6. **(Medium)** A `map<string, int>` holds marks; count students with marks ≥ 35. *Hint: range-for with structured bindings, or `count_if`.*
7. **(Medium)** Sort a vector of fees in descending order. *Hint: pass `std::greater<int>()` as the third argument.*
8. **(Medium)** Write a template `swapValues(T &a, T &b)` and use it on two ints and two strings. *Hint: one temporary of type `T`.*
9. **(Hard)** Write `setMarks(int m)` that throws for negative marks, and catch the error in `main`. *Hint: throw `std::invalid_argument`, catch by const reference.*
10. **(Theory)** Viva: give four differences between `std::vector` and a C array. *Hint: think size, growth, memory, safety.*

> warn: Most wrong answers in these drills come from integer division (problem 2) and from using `operator[]` on a map, which inserts missing keys (problem 6). Check both before you run.

> tip: In the exam, write the `#include` lines first. A missing `<algorithm>`, `<sstream>` or `<stdexcept>` is the most common reason a correct idea fails to compile.

## Solutions

**1. Highest of three**

```cpp
#include <iostream>

int main() {
  int a = 45, b = 78, c = 62;
  int best = a;
  if (b > best) best = b;
  if (c > best) best = c;
  std::cout << "Highest " << best << "\n";
  return 0;
}
```

```output
Highest 78
```

**2. Average of five marks**

```cpp
#include <iostream>
#include <vector>

int main() {
  std::vector<int> v = {10, 20, 30, 40, 50};
  double sum = 0;
  for (int x : v) sum += x;
  std::cout << sum / v.size() << "\n";
  return 0;
}
```

```output
30
```

The sum 150 is a `double`, so `150.0 / 5` is 30.0; `cout` prints it as `30`.

**3. Reverse words**

```cpp
#include <iostream>
#include <sstream>
#include <string>
#include <vector>

int main() {
  std::istringstream in("I love cricket");
  std::vector<std::string> words;
  std::string w;
  while (in >> w) words.push_back(w);
  for (std::size_t i = words.size(); i > 0; i--) {
    std::cout << words[i - 1] << (i > 1 ? " " : "\n");
  }
  return 0;
}
```

```output
cricket love I
```

The loop counts down from `size()` to 1 and uses `i - 1`, which avoids an unsigned index going below zero.

**4 and 5. Rectangle and Square**

```cpp
#include <iostream>

class Rectangle {
  int l_, b_;

 public:
  Rectangle(int l, int b) : l_(l), b_(b) {}
  int area() const { return l_ * b_; }
};

class Square : public Rectangle {
 public:
  explicit Square(int side) : Rectangle(side, side) {}
};

int main() {
  Rectangle r{5, 3};
  Square s{4};
  std::cout << "Rectangle " << r.area() << ", Square " << s.area() << "\n";
  return 0;
}
```

```output
Rectangle 15, Square 16
```

`Square` reuses `area()` from `Rectangle`; it only supplies a constructor.

**6. Count passes in a map**

```cpp
#include <iostream>
#include <map>
#include <string>

int main() {
  std::map<std::string, int> marks{{"Anita", 72}, {"Jo", 28}, {"Ravi", 35}, {"Sana", 34}};
  int pass = 0;
  for (const auto &[name, m] : marks) {
    if (m >= 35) pass++;
  }
  std::cout << "Passed " << pass << "\n";
  return 0;
}
```

```output
Passed 2
```

Ravi's 35 counts (≥ 35); Sana's 34 does not.

**7. Sort fees descending**

```cpp
#include <algorithm>
#include <functional>
#include <iostream>
#include <vector>

int main() {
  std::vector<int> fees = {1200, 4500, 800, 2500};
  std::sort(fees.begin(), fees.end(), std::greater<int>());
  for (std::size_t i = 0; i < fees.size(); i++) {
    std::cout << fees[i] << (i + 1 < fees.size() ? " " : "\n");
  }
  return 0;
}
```

```output
4500 2500 1200 800
```

**8. Template swap**

```cpp
#include <iostream>
#include <string>

template <typename T>
void swapValues(T &a, T &b) {
  T t = a;
  a = b;
  b = t;
}

int main() {
  int x = 3, y = 9;
  std::string p = "tea", q = "coffee";
  swapValues(x, y);
  swapValues(p, q);
  std::cout << x << " " << y << " " << p << " " << q << "\n";
  return 0;
}
```

```output
9 3 coffee tea
```

**9. Throw on negative marks**

```cpp
#include <iostream>
#include <stdexcept>

int setMarks(int m) {
  if (m < 0) throw std::invalid_argument("marks cannot be negative");
  return m;
}

int main() {
  for (int m : {67, -4}) {
    try {
      int saved = setMarks(m);
      std::cout << "Saved " << saved << "\n";
    } catch (const std::invalid_argument &e) {
      std::cout << "Error: " << e.what() << "\n";
    }
  }
  return 0;
}
```

```output
Saved 67
Error: marks cannot be negative
```

**10. vector vs C array (viva answer)**

| Point | `std::vector` | C array |
|---|---|---|
| Size | Known: `v.size()` | Not stored; lost when passed to a function |
| Growth | Grows with `push_back` | Fixed at compile time |
| Memory | Heap, freed automatically | Usually stack; fixed block |
| Safety | `at()` checks bounds | No checks at all |
| Copy | `b = a` copies all elements | Cannot assign arrays |

?? Average printed in solution 2? | 150 | 30* | 50 | 150 divided by 5.
?? vector size() returns? | Elements count* | Bytes | Capacity only | size() is the number of elements.
?? How many pass in solution 6? | 1 | 2* | 3 | Anita 72 and Ravi 35; Sana 34 fails.

Q: When would you choose deque over vector?
A: When you need fast insertion at both ends: deque gives amortized O(1) push_front and push_back. push_front and push_back on a deque do invalidate all iterators, but references and pointers to existing elements stay valid; a vector reallocation invalidates iterators, references and pointers alike.
T: Practice


# TAB 6 — Bootstrap (`bootstrap`)

**Build responsive college pages fast with Bootstrap 5 grid, components and utilities**

## Module map

### Part 1: Start here

- Start here — Bootstrap 5 in one CDN link — `bs-start-here` (`010-start-here.md`)

### Part 2: Layout and components

- Container, row and column grid — `bs-grid` (`020-grid.md`)
- Typography, colours and buttons — `bs-typography-buttons` (`030-typography-buttons.md`)
- Bootstrap forms — `bs-forms` (`040-forms.md`)

### Part 3: Page patterns

- Responsive navbar — `bs-navbar` (`050-navbar.md`)
- Cards, badges and alerts — `bs-cards` (`060-cards.md`)
- Tables and list groups — `bs-tables` (`070-tables.md`)
- Mini project — college landing section — `bs-mini-landing` (`080-mini-landing.md`)

### Part 4: Interactive components

- Modal and collapse (bundle JS) — `bs-modal-collapse` (`090-modal-collapse.md`)
- Practice — 10 Bootstrap drills — `bs-practice-problems` (`100-practice.md`)

## Lessons


---

## Start here — Bootstrap 5 in one CDN link

Most web-lab practicals and mini projects ask for a page that "works on mobile and desktop". Writing all that CSS by hand eats a whole evening. **Bootstrap** gives you a tested grid, buttons, navbars and cards, so you spend your time on content instead of media queries.

**Bootstrap** is a free CSS and JavaScript toolkit. You keep the HTML you already know and add class names such as `container`, `row`, `btn` and `card`. This course uses **Bootstrap 5.3.3**, loaded from a CDN (a public file server), so there is nothing to install.

## What you add to a page

| Piece | Where it goes | What it gives you |
|---|---|---|
| `bootstrap.min.css` link | inside `<head>` | Grid, colours, spacing, all component styles |
| `bootstrap.bundle.min.js` script | just before `</body>` | Behaviour: navbar toggler, modals, collapse, dropdowns |
| `<meta name="viewport">` | inside `<head>` | Phones show the real width instead of a zoomed-out desktop page |

The bundle file already contains Popper (needed for dropdowns and tooltips), so you need only one script tag.

## Minimal starter

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>BCA Notes</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body class="p-4">
  <h1 class="text-primary">Welcome, Semester 3</h1>
  <p class="lead">The fee receipt portal opens on Monday.</p>
  <p class="text-body-secondary">Riverside College, Department of Computer Applications</p>
  <button type="button" class="btn btn-primary">View timetable</button>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
```

```output
Blue (primary) h1, a larger lead paragraph, a grey secondary line and a solid blue button; p-4 adds padding around the whole page
```

## How it works, step by step

1. The browser downloads the CSS file once and caches it.
2. Every element that has a Bootstrap class picks up ready-made rules (`p-4` means padding level 4, `text-primary` means the theme's primary colour).
3. The script at the end of `body` scans the page for `data-bs-*` attributes and wires up behaviour.

> warn: Common mistake: forgetting the viewport meta tag. Without it, the page looks tiny on a phone and the responsive grid seems "broken" even though your classes are correct.

> tip: Keep the official Bootstrap 5.3 documentation open during labs. Class names must be spelled exactly; `text-primay` silently does nothing.

> note: Many old blog posts show Bootstrap 3 or 4 code. If you see `col-xs-*`, `data-toggle` or `text-muted`, the post is outdated for 5.3.

?? Bootstrap is mainly? | A database | A CSS and JS UI toolkit* | A Python framework | It gives prebuilt responsive styles and components.
?? What does the viewport meta tag do? | Improves printing | Makes phones use the real device width* | Connects to SQL | It lets the responsive grid work on mobile.
?? Which file powers the navbar toggler and modals? | bootstrap.min.css | bootstrap.bundle.min.js* | index.html | Behaviour comes from the JS bundle, styles from the CSS.

Q: Why use Bootstrap instead of writing all the CSS yourself?
A: It saves time and gives a consistent, tested, responsive layout. The trade-off is a generic look, so you add your own stylesheet after Bootstrap when branding matters.
T: Start here


---

## Container, row and column grid

Almost every lab question says "three boxes side by side on a laptop, one below another on a phone". The Bootstrap **grid** does exactly that with three class names, and it is the most asked Bootstrap topic in viva.

The grid splits the width into **12 columns**. You always nest three levels: `container` → `row` → `col-*`. Columns are **mobile-first**: they stack by default and sit side by side from the breakpoint you name.

## Breakpoints in Bootstrap 5.3

| Infix | Starts at | Typical device |
|---|---|---|
| (none) | 0px | Small phones |
| `sm` | 576px | Large phones |
| `md` | 768px | Tablets |
| `lg` | 992px | Laptops |
| `xl` | 1200px | Desktops |
| `xxl` | 1400px | Large monitors |

So `col-md-4` means "4 of 12 columns from 768px upwards; full width below that".

## Three subject boxes

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <title>Grid</title>
</head>
<body class="p-3">
  <div class="container">
    <div class="row g-3">
      <div class="col-md-4"><div class="border p-3">HTML</div></div>
      <div class="col-md-4"><div class="border p-3">CSS</div></div>
      <div class="col-md-4"><div class="border p-3">C</div></div>
    </div>
  </div>
</body>
</html>
```

```output
Three equal columns at md width and above; stacked full width on small screens; g-3 adds a gutter gap
```

## Mixing breakpoints

One element can carry several column classes. Here the timetable is full width on phones, half on tablets and two-thirds on laptops, while the notice box fills the rest.

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <title>Mixed grid</title>
</head>
<body class="p-3">
  <div class="container">
    <div class="row g-2">
      <div class="col-12 col-md-6 col-lg-8"><div class="bg-primary-subtle p-3">Timetable</div></div>
      <div class="col-12 col-md-6 col-lg-4"><div class="bg-warning-subtle p-3">Notices</div></div>
    </div>
  </div>
</body>
</html>
```

```output
Phone: two full-width rows; tablet: 6 + 6 columns; laptop: 8 + 4 columns
```

Columns in a row should add up to 12. If they add up to more, the extra column wraps to a new line.

> warn: Common mistake: putting `col-*` directly inside `container` without a `row`, or putting text directly inside `row`. Columns must be direct children of `row`, and `row` must sit inside a container.

> tip: Use plain `col` (no number) when you want equal widths without counting: three `col` divs share the row equally at every size.

?? col-md-4 spans? | 4 pixels | 4 of 12 columns from md up* | 4 rows | The grid is twelve columns wide.
?? g-3 controls? | Text size | Gutters between columns* | Colours | g sets horizontal and vertical gutters.
?? Below 768px a col-md-6 is? | Half width | Full width (stacked)* | Hidden | Mobile-first: it only becomes half from md up.

Q: What is the difference between container and container-fluid?
A: container has a fixed max-width at each breakpoint and is centred; container-fluid always spans 100% of the viewport. Use fluid for edge-to-edge banners.
T: Grid


---

## Typography, colours and buttons

A result page, a fee receipt or a hostel notice is mostly text and a few buttons. Bootstrap's **utility classes** let you colour, size and space that text in seconds, which is exactly what a timed lab exam needs.

## Theme colours

Bootstrap 5.3 has eight theme colours. The same word works in many class families.

| Colour word | Text class | Background class | Button class |
|---|---|---|---|
| primary (blue) | `text-primary` | `bg-primary` | `btn-primary` |
| success (green) | `text-success` | `bg-success` | `btn-success` |
| danger (red) | `text-danger` | `bg-danger` | `btn-danger` |
| warning (yellow) | `text-warning` | `bg-warning` | `btn-warning` |
| secondary, info, light, dark | `text-info` etc. | `bg-dark` etc. | `btn-dark` etc. |

For softer helper text use **`text-body-secondary`**. In 5.3 it replaces the deprecated `text-muted`, and it adapts automatically to dark mode.

## Exam result actions

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <title>Buttons</title>
</head>
<body class="p-4">
  <h2 class="text-success">Pass</h2>
  <p class="text-body-secondary">Marks of 35 or more in all subjects.</p>
  <button type="button" class="btn btn-primary">Download marksheet</button>
  <button type="button" class="btn btn-outline-secondary ms-2">Share</button>
</body>
</html>
```

```output
Green Pass heading, subdued grey subtitle, solid primary button and an outlined secondary button with left margin ms-2
```

## Text sizes and alignment

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <title>Typography</title>
</head>
<body class="p-4 text-center">
  <h1 class="display-6 fw-bold">Canteen Menu</h1>
  <p class="fs-5">Masala dosa <span class="text-danger fw-semibold">Rs 40</span></p>
  <p class="small text-body-secondary text-uppercase">Prices include GST</p>
  <button type="button" class="btn btn-warning btn-lg">Order now</button>
  <button type="button" class="btn btn-link btn-sm">View full menu</button>
</body>
</html>
```

```output
Centred bold large heading, a size-5 line with a red price, small uppercase grey note, a large yellow button and a small link-style button
```

Useful families: `fw-*` (font weight), `fs-1` to `fs-6` (font size), `text-start` / `text-center` / `text-end`, `display-1` to `display-6` for hero headings, and spacing `m*`/`p*` from 0 to 5 (`ms-2` = margin start, level 2).

> warn: Common mistake: writing `class="btn-primary"` without `btn`. You need both classes: `btn` gives the shape and padding, `btn-primary` gives the colour.

> tip: `btn-lg` and `btn-sm` scale buttons; `w-100` makes a button full width, which looks good on mobile forms.

> note: Old tutorials use `text-muted`. It still exists in 5.3 but is deprecated, so write `text-body-secondary` in new work.

?? btn-outline-secondary looks like? | Filled grey | A secondary-coloured border with transparent fill* | Disabled only | Outline variants have a border, no fill.
?? text-body-secondary means? | Bright red | Subdued grey text* | Bold | Replaces the deprecated text-muted in 5.3.
?? ms-2 adds? | Margin on the start side, level 2* | Font size 2 | Two columns | m = margin, s = start, 2 = spacing step.

Q: How do you combine Bootstrap with your own CSS?
A: Link your own stylesheet after Bootstrap so your rules win, or override Bootstrap's CSS variables. Never edit the Bootstrap file itself, because a CDN update or re-download would wipe your changes.
T: Utilities


---

## Bootstrap forms

Admission enquiry, hostel request, library book renewal: most college mini projects start with a form. Bootstrap makes labels and inputs line up neatly and shows red or green validation messages with almost no CSS.

## The form classes you need

| Class | Put it on | Effect |
|---|---|---|
| `mb-3` | wrapper `div` | Space below each field |
| `form-label` | `<label>` | Consistent label spacing |
| `form-control` | `<input>`, `<textarea>` | Full-width, rounded text box |
| `form-select` | `<select>` | Styled dropdown |
| `form-check`, `form-check-input`, `form-check-label` | checkbox or radio | Aligned box and text |
| `is-invalid` / `is-valid` | input | Red or green border |
| `invalid-feedback` | `div` after the input | Error text, shown only when the input is invalid |

## Admission enquiry

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <title>Form</title>
</head>
<body class="p-4">
  <form class="mx-auto" style="max-width: 360px">
    <div class="mb-3">
      <label class="form-label" for="name">Student name</label>
      <input class="form-control" id="name" type="text" required />
    </div>
    <div class="mb-3">
      <label class="form-label" for="course">Course</label>
      <select class="form-select" id="course">
        <option>BCA</option>
        <option>BSc CS</option>
      </select>
    </div>
    <div class="mb-3 form-check">
      <input class="form-check-input" id="hostel" type="checkbox" />
      <label class="form-check-label" for="hostel">I need a hostel seat</label>
    </div>
    <button class="btn btn-success w-100" type="submit">Apply</button>
  </form>
</body>
</html>
```

```output
Stacked labelled fields, a styled dropdown, an aligned checkbox and a full-width green Apply button inside a narrow centred form
```

## Showing a validation message

Your PHP or JavaScript decides a field is wrong; Bootstrap only displays it. Add `is-invalid` to the input and the next `invalid-feedback` div becomes visible.

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <title>Validation</title>
</head>
<body class="p-4">
  <form style="max-width: 360px">
    <div class="mb-3">
      <label class="form-label" for="mobile">Mobile number</label>
      <input class="form-control is-invalid" id="mobile" type="tel" value="98765" />
      <div class="invalid-feedback">Enter a 10-digit mobile number.</div>
    </div>
    <div class="form-floating mb-3">
      <input class="form-control is-valid" id="email" type="email" placeholder="name@example.com" value="ravi@riverside.edu" />
      <label for="email">College email</label>
    </div>
  </form>
</body>
</html>
```

```output
Mobile box with red border and red error text below it; a floating-label email box with a green border
```

A `form-floating` wrapper puts the label inside the box. The input must come before the label and must have a `placeholder`, or the label will not float correctly.

> warn: Common mistake: trusting the browser's `required` and `is-valid` as security. Anyone can bypass the browser, so the server (PHP) must validate every field again.

> tip: Always link `for` on the label to the input's `id`. Clicking the label then focuses the field, and screen readers read the label aloud.

?? form-select styles? | textarea | A dropdown select* | checkbox | It gives the native select a Bootstrap look.
?? w-100 on a button? | Small text | Full width* | Hidden | Common on mobile forms.
?? When is invalid-feedback text visible? | Always | When the input before it has is-invalid* | Only in dark mode | Bootstrap hides it until the input is marked invalid.

Q: What are floating labels in Bootstrap 5?
A: A form-floating wrapper places the label inside the input, and it shrinks upward when you type. The input needs a placeholder and must come before its label. It suits compact login screens.
T: Forms


---

## Responsive navbar

Every college website project needs a top menu: Home, Courses, Fees, Contact. On a phone that menu must fold into a "hamburger" button. Bootstrap's **navbar** does the folding for you, and examiners love asking how.

## Parts of a navbar

| Class / attribute | Job |
|---|---|
| `navbar` | The bar itself (flex layout) |
| `navbar-expand-lg` | Show links in a row from `lg` (992px) up; fold below it |
| `navbar-brand` | College name or logo on the left |
| `navbar-toggler` | The hamburger button shown when folded |
| `collapse navbar-collapse` + `id` | The part that hides and shows |
| `navbar-nav`, `nav-item`, `nav-link` | The list of links |
| `data-bs-theme="dark"` | Light text and icons for a dark background (5.3 colour modes) |

## A dark college navbar

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <title>Nav</title>
</head>
<body>
  <nav class="navbar navbar-expand-lg bg-dark" data-bs-theme="dark">
    <div class="container">
      <a class="navbar-brand" href="#">Riverside College</a>
      <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#nav" aria-controls="nav" aria-expanded="false" aria-label="Toggle navigation">
        <span class="navbar-toggler-icon"></span>
      </button>
      <div class="collapse navbar-collapse" id="nav">
        <ul class="navbar-nav ms-auto">
          <li class="nav-item"><a class="nav-link active" aria-current="page" href="#">Learn</a></li>
          <li class="nav-item"><a class="nav-link" href="#">Fees</a></li>
          <li class="nav-item"><a class="nav-link" href="#">Hostel</a></li>
        </ul>
      </div>
    </div>
  </nav>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
```

```output
Dark top bar with the brand on the left and links pushed right on laptops; below 992px the links hide behind a hamburger toggler that opens them
```

## How the toggle works, step by step

1. Below `lg`, CSS hides the `collapse` div and shows the toggler button.
2. The bundle script sees `data-bs-toggle="collapse"` on the button.
3. On click it finds the element matching `data-bs-target="#nav"` and adds the `show` class.
4. It also flips `aria-expanded` to `true`, so screen-reader users hear that the menu opened.

The `aria-controls`, `aria-expanded` and `aria-label` attributes are not decoration: without `aria-label` a blind user hears only "button".

## Light navbar

For a light bar simply use `bg-body-tertiary` and leave out `data-bs-theme`, or set `data-bs-theme="light"`.

> warn: Common mistake: copying `navbar-dark` from an old tutorial. In 5.3 `navbar-dark` is deprecated; use `data-bs-theme="dark"` on the navbar instead. Another classic: the toggler's `data-bs-target` says `#menu` but the div's id is `nav`, so nothing opens.

> note: The toggler only works when `bootstrap.bundle.min.js` is loaded before `</body>`. With the CSS alone the menu looks right but the button does nothing.

?? What gives a dark navbar light text in 5.3? | navbar-dark | data-bs-theme="dark"* | text-dark | navbar-dark is deprecated in 5.3; colour modes use data-bs-theme.
?? ms-auto on the ul? | Pushes the links to the right* | Hides the menu | Makes text red | Margin-start auto takes up the free space in a flex row.
?? navbar-expand-lg folds the menu below? | 576px | 992px* | 1400px | lg starts at 992px.

Q: What do data-bs-toggle and data-bs-target do?
A: They connect the toggler button to the collapsible div. Bootstrap's JS reads data-bs-toggle to know the behaviour (collapse) and data-bs-target to find the element by id, so you write no toggle code yourself.
T: Navbar


---

## Cards, badges and alerts

Course tiles, faculty profiles, event posters: a **card** is the box you will reuse most in projects. **Badges** add small labels like "Free" or "3 new", and **alerts** show notices such as "Lab fee due Friday".

## Parts of a card

| Class | Holds |
|---|---|
| `card` | The outer bordered box |
| `card-img-top` | An `<img>` placed at the very top, before the body |
| `card-header` | A title strip or nav tabs above the body |
| `card-body` | Main padded area |
| `card-title`, `card-text` | Heading and paragraph inside the body |
| `card-footer` | A strip at the bottom (dates, small links) |

Images go in `card-img-top`, not in the header. The header is for a short title strip or tabs.

## Course tile with image, badge and alert

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <title>Card</title>
</head>
<body class="p-4">
  <div class="card" style="max-width: 18rem">
    <img src="c-course.png" class="card-img-top" alt="C programming lab" />
    <div class="card-body">
      <h5 class="card-title">C Programming <span class="badge text-bg-primary">Free</span></h5>
      <p class="card-text">24 lessons with labs.</p>
      <a href="#" class="btn btn-primary">Open</a>
    </div>
    <div class="card-footer text-body-secondary">Updated this week</div>
  </div>
  <div class="alert alert-warning mt-3" role="alert">Lab fee due Friday.</div>
</body>
</html>
```

```output
Card with an image on top, a title with a blue Free badge, a button and a grey footer; a yellow warning alert below with margin-top
```

## Header strip and alert variants

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <title>Alerts</title>
</head>
<body class="p-4">
  <div class="card mb-3" style="max-width: 22rem">
    <div class="card-header fw-semibold">Hostel notices <span class="badge rounded-pill text-bg-danger">3</span></div>
    <div class="card-body">
      <p class="card-text">Mess timings change from Monday.</p>
    </div>
  </div>
  <div class="alert alert-success" role="alert">Fee of Rs 45,000 received.</div>
  <div class="alert alert-danger" role="alert">Attendance below 75 percent.</div>
  <div class="alert alert-info" role="alert">Library open till 8 pm during exams.</div>
</body>
</html>
```

```output
Card whose header strip shows a title and a red pill badge 3; then green, red and light-blue alerts stacked
```

`text-bg-primary` (added in 5.2) sets a background and a readable text colour together, which is the recommended way to colour badges in 5.3.

> warn: Common mistake: putting the image inside `card-header` or inside `card-body`. Use `<img class="card-img-top">` as the first child of `card` so its corners match the card's rounded top.

> tip: Add `role="alert"` to important alerts so screen readers announce them, and always give images an `alt` text.

?? badge text-bg-primary inside a title? | Hides the title | Shows a small coloured label* | Inserts an image | Badges are inline labels.
?? alert-warning colour? | Green | Yellow caution* | Blue | Alerts use the theme colour names.
?? Where does a card's top image go? | card-header | An img with card-img-top* | card-footer | Headers are for title strips or tabs.

Q: What is the difference between card-header and card-body?
A: card-header is a separate strip at the top for a short title or nav tabs. card-body is the padded main area for the title, text and buttons. Images use card-img-top, not the header.
T: Components


---

## Tables and list groups

Marks statements, fee breakups and attendance sheets are tables. Notifications and syllabus topics are lists. Bootstrap styles both with a few classes, and a clean marks table is a common practical question.

## Table classes

| Class | Effect |
|---|---|
| `table` | Base styling: padding, horizontal lines (always required) |
| `table-striped` | Alternate row shading (zebra rows) |
| `table-bordered` | Borders on every cell |
| `table-hover` | Row highlight under the mouse |
| `table-sm` | Tighter padding |
| `table-dark` on `thead` | Dark header row |
| `table-responsive` on a wrapper `div` | Horizontal scroll on small screens |

## Marks table

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <title>Table</title>
</head>
<body class="p-4">
  <div class="table-responsive">
    <table class="table table-striped table-bordered table-hover">
      <caption>Semester 2 marks, roll 101</caption>
      <thead class="table-dark">
        <tr><th scope="col">Subject</th><th scope="col" class="text-end">Marks</th></tr>
      </thead>
      <tbody>
        <tr><td>Maths</td><td class="text-end">42</td></tr>
        <tr><td>Physics</td><td class="text-end">38</td></tr>
        <tr class="table-danger"><td>Chemistry</td><td class="text-end">29</td></tr>
      </tbody>
      <tfoot>
        <tr class="fw-bold"><td>Total</td><td class="text-end">109</td></tr>
      </tfoot>
    </table>
  </div>
</body>
</html>
```

```output
Dark header row, striped and bordered body, Chemistry row shaded red, right-aligned marks, a bold Total row of 109 and a caption below the table
```

Check the maths: 42 + 38 + 29 = 109. Row colour classes (`table-success`, `table-danger`, `table-warning`) highlight one row, here the subject below the pass mark of 35.

## List groups

A **list group** is a styled `ul` for notices, menus or syllabus topics.

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <title>List group</title>
</head>
<body class="p-4">
  <div class="list-group" style="max-width: 22rem">
    <a href="#" class="list-group-item list-group-item-action active" aria-current="true">Unit 1: Arrays</a>
    <a href="#" class="list-group-item list-group-item-action d-flex justify-content-between">Unit 2: Strings <span class="badge text-bg-secondary">4</span></a>
    <a href="#" class="list-group-item list-group-item-action">Unit 3: Pointers</a>
  </div>
</body>
</html>
```

```output
Three clickable rows; Unit 1 highlighted as active in blue; Unit 2 shows a grey badge 4 on the right
```

> warn: Common mistake: writing `table-striped` without `table`. The base `table` class must always be present, or the modifiers do nothing useful.

> note: Use `<th scope="col">` for header cells and a `<caption>` for the title. Screen readers use them to describe the table, and some examiners check for semantic HTML.

?? table-striped adds? | Sorting | Alternating row background* | Borders only | Zebra rows improve readability.
?? text-end on the marks column? | Left align | Right align* | Centre | Numbers line up better on the right.
?? Wrapping a table in table-responsive gives? | Bigger font | Horizontal scroll on small screens* | Sorting | Columns are not squashed on phones.

Q: What does list-group-item-action do?
A: It makes list rows behave like clickable items with hover and focus styles. Use it on a or button elements for settings menus, notifications and syllabus links.
T: Tables


---

## Mini project — college landing section

Internal assessments often ask for "an admission landing page for your college". This mini project joins everything so far: navbar, hero banner, grid, cards and a footer. Build it once and you have a template for any project page.

## Plan before you code

| Section | Bootstrap pieces |
|---|---|
| Top menu | `navbar` with `data-bs-theme="dark"` |
| Hero | `bg-primary text-white text-center py-5`, `display-5`, `lead`, `btn-lg` |
| Info cards | `row g-4` with `col-md-4`, cards with `h-100` |
| Footer | `bg-body-tertiary`, `text-body-secondary`, small text |

## The page

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Riverside BCA</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
  <nav class="navbar navbar-expand-md bg-dark" data-bs-theme="dark">
    <div class="container">
      <a class="navbar-brand" href="#">Riverside College</a>
      <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#mainNav" aria-controls="mainNav" aria-expanded="false" aria-label="Toggle navigation">
        <span class="navbar-toggler-icon"></span>
      </button>
      <div class="collapse navbar-collapse" id="mainNav">
        <ul class="navbar-nav ms-auto">
          <li class="nav-item"><a class="nav-link" href="#fees">Fees</a></li>
          <li class="nav-item"><a class="nav-link" href="#contact">Contact</a></li>
        </ul>
      </div>
    </div>
  </nav>
  <header class="bg-primary text-white text-center py-5">
    <div class="container">
      <h1 class="display-5">BCA Admissions 2026</h1>
      <p class="lead">Apply online, no paper form.</p>
      <a class="btn btn-light btn-lg" href="#">Start application</a>
    </div>
  </header>
  <main class="container py-4" id="fees">
    <div class="row g-4">
      <div class="col-md-4">
        <div class="card h-100"><div class="card-body"><h5 class="card-title">Fees</h5><p class="card-text">Rs 45,000 per year, two instalments.</p></div></div>
      </div>
      <div class="col-md-4">
        <div class="card h-100"><div class="card-body"><h5 class="card-title">Hostel</h5><p class="card-text">Separate application. Mess included.</p></div></div>
      </div>
      <div class="col-md-4">
        <div class="card h-100"><div class="card-body"><h5 class="card-title">Labs</h5><p class="card-text">Two computer labs, open 9 am to 6 pm.</p></div></div>
      </div>
    </div>
  </main>
  <footer class="bg-body-tertiary text-body-secondary text-center small py-3" id="contact">
    Riverside College, Hill Road. Office: 10 am to 4 pm.
  </footer>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
```

```output
Dark navbar, blue hero with white heading, lead text and a light button; three equal-height cards side by side from md up (stacked on phones); a light grey centred footer
```

## Why each choice

- `navbar-expand-md` folds the menu below 768px, matching the cards, which also stack below `md`.
- `h-100` stretches every card to the tallest one in the row, so uneven text does not leave ragged bottoms.
- `py-5` gives the hero generous top and bottom padding; `py-4` and `py-3` keep the rest lighter.
- Links like `href="#fees"` jump to the section with that `id`.

## Extend it

1. Add a fourth card and change each column to `col-md-6 col-lg-3`.
2. Add `card-img-top` images to the cards.
3. Add a success alert above the cards: "Last date to apply: 30 June".

> warn: Common mistake: forgetting `h-100` and then adding fixed `height` values in CSS. Fixed heights cut off text on small screens; `h-100` adapts.

> tip: In a viva, describe the page top to bottom by section (navbar, hero, grid, footer) and name the key class in each. It shows you planned the layout instead of copy-pasting.

?? h-100 on a card? | 100px height | Stretch the card to the row height* | Font size | It gives equal-height cards in a row.
?? display-5 class? | Small text | Large hero heading size* | Hidden | Display headings go from 1 (largest) to 6.
?? Three col-md-4 cards on a phone appear? | Side by side | Stacked one per row* | Hidden | Below md every col-md column is full width.

Q: How would you add a footer with social links?
A: Use a footer with a container, a row and columns, and a nav list of links inside one column. It reuses the same grid patterns as the main section, with bg-body-tertiary for a light background.
T: Projects


---

## Modal and collapse (bundle JS)

An FAQ page where answers open on click, or a "Confirm fee payment?" pop-up, makes a project feel finished. Bootstrap gives both with HTML attributes only: no JavaScript file of your own.

## Two interactive components

| Component | What it does | Trigger attributes |
|---|---|---|
| **Collapse** | Shows or hides a block in place | `data-bs-toggle="collapse"` and `data-bs-target="#id"` |
| **Modal** | Opens a dialog over the page with a dark backdrop | `data-bs-toggle="modal"` and `data-bs-target="#id"` |
| Close button inside a modal | Closes it | `data-bs-dismiss="modal"` |

Both need `bootstrap.bundle.min.js`. The CSS alone draws them, but nothing opens or closes.

## FAQ with collapse

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <title>Collapse</title>
</head>
<body class="p-4">
  <p>
    <button class="btn btn-primary" type="button" data-bs-toggle="collapse" data-bs-target="#faq1" aria-expanded="false" aria-controls="faq1">
      Fee deadline?
    </button>
  </p>
  <div class="collapse" id="faq1">
    <div class="card card-body">Pay by 15 July to avoid a late fine of Rs 500.</div>
  </div>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
```

```output
A blue button; clicking it slides open a card with the fee deadline, clicking again hides it
```

## Confirm payment with a modal

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <title>Modal</title>
</head>
<body class="p-4">
  <button type="button" class="btn btn-success" data-bs-toggle="modal" data-bs-target="#payModal">Pay hostel fee</button>
  <div class="modal fade" id="payModal" tabindex="-1" aria-labelledby="payTitle" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
      <div class="modal-content">
        <div class="modal-header">
          <h1 class="modal-title fs-5" id="payTitle">Confirm payment</h1>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
        <div class="modal-body">Pay Rs 18,000 for Semester 3 hostel?</div>
        <div class="modal-footer">
          <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
          <button type="button" class="btn btn-success">Pay now</button>
        </div>
      </div>
    </div>
  </div>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
```

```output
A green button; clicking it fades in a centred dialog with a title, close X, message and Cancel / Pay now buttons over a dark backdrop
```

## Modal structure, outside in

1. `modal fade` with an `id`: the hidden wrapper (`fade` adds the animation).
2. `modal-dialog`: sets width and position (`modal-dialog-centered` centres it vertically).
3. `modal-content`: the white box.
4. `modal-header`, `modal-body`, `modal-footer`: the three strips.

Put the modal markup near the end of `body`, not inside a navbar or a card, so its positioning is not affected by parent styles.

> warn: Common mistake: mixing Bootstrap 4 code. Bootstrap 4 used `data-toggle` and `data-target`; Bootstrap 5 needs `data-bs-toggle` and `data-bs-target`, or nothing happens.

> tip: `aria-labelledby` on the modal should point to the title's `id`, and `aria-label="Close"` describes the X button. These small attributes earn accessibility marks.

?? data-bs-target points to? | The button id | The id of the panel or modal to open* | A CSS file | It is a selector such as #faq1.
?? Without the bundle script? | Nothing renders | The page looks right but toggles do not run* | Page is blank | JS powers the behaviour, CSS the looks.
?? Which attribute closes a modal from a button inside it? | data-bs-close | data-bs-dismiss="modal"* | onclick="close" | dismiss tells Bootstrap which component to hide.

Q: Should you learn full JavaScript before using Bootstrap JS components?
A: It helps but is not required at syllabus level. Understand the data-bs attributes first; learn JavaScript later when you need custom logic such as opening a modal after a form check.
T: Interactive


---

## Practice — 10 Bootstrap drills

Lab exams give you 30 to 45 minutes and a blank editor. These ten drills match the kind of questions set in web-technology practicals. Try each one yourself first, then compare with the solutions below.

## How to work

| Step | What to do |
|---|---|
| 1 | Copy the starter page from lesson 1 (CSS link in `head`, bundle script before `</body>`) |
| 2 | Paste each solution snippet inside `<body>` |
| 3 | Open the file in a browser and resize the window to test phone and laptop widths |

Difficulty: (E) easy, (M) medium, (H) harder.

## Problems

1. (E) Two-column row: photo left, text right from `md` up; stacked on phones. Hint: `row` with two `col-md-6`.
2. (E) A primary button and a danger outline button side by side with a gap. Hint: spacing utility `ms-2`.
3. (E) Striped table of three friends and their hostel room numbers. Hint: `table table-striped`.
4. (M) Navbar with brand and two links, dark theme, working toggler. Hint: `data-bs-theme="dark"`, matching `id`.
5. (M) Row of three course cards, each in `col-lg-4` (the grid replaces the old card-deck). Hint: `row g-4`, `h-100`.
6. (E) Success alert "Payment received". Hint: `alert alert-success` with `role`.
7. (M) Login form: email, password, "Remember me" checkbox. Hint: `form-control`, `form-check`.
8. (E) A "New" badge next to a nav link. Hint: `badge text-bg-danger`.
9. (H) FAQ with two collapse questions that open independently. Hint: two different ids.
10. (H) Viva: why are Bootstrap breakpoints mobile-first, and how do you change the primary colour?

> warn: Common mistake in practicals: copying a Bootstrap 4 snippet from the internet (`card-deck`, `data-toggle`, `navbar-dark`, `text-muted`). These are removed or deprecated in 5.3 and lose marks.

> tip: Test every page at about 375px wide (phone) and 1280px wide (laptop) before you call the examiner. Most layout bugs show up only at one of the two widths.

## Solutions

**1. Photo and text**

```html
<div class="container">
  <div class="row g-3 align-items-center">
    <div class="col-md-6"><img src="campus.jpg" class="img-fluid rounded" alt="Riverside campus" /></div>
    <div class="col-md-6"><h2>Our campus</h2><p>Ten acres, two labs, one big canteen.</p></div>
  </div>
</div>
```

`img-fluid` keeps the photo inside its column at any width.

**2. Two buttons**

```html
<button type="button" class="btn btn-primary">Save</button>
<button type="button" class="btn btn-outline-danger ms-2">Delete</button>
```

**3. Striped table**

```html
<table class="table table-striped">
  <thead><tr><th scope="col">Name</th><th scope="col">Room</th></tr></thead>
  <tbody>
    <tr><td>Ravi</td><td>B-104</td></tr>
    <tr><td>Anita</td><td>G-212</td></tr>
    <tr><td>Imran</td><td>B-118</td></tr>
  </tbody>
</table>
```

**4. Dark navbar**

```html
<nav class="navbar navbar-expand-lg bg-dark" data-bs-theme="dark">
  <div class="container">
    <a class="navbar-brand" href="#">Riverside</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#p4nav" aria-controls="p4nav" aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="p4nav">
      <ul class="navbar-nav">
        <li class="nav-item"><a class="nav-link" href="#">Courses</a></li>
        <li class="nav-item"><a class="nav-link" href="#">Fees</a></li>
      </ul>
    </div>
  </div>
</nav>
```

**5. Three course cards**

```html
<div class="container">
  <div class="row g-4">
    <div class="col-lg-4"><div class="card h-100"><div class="card-body"><h5 class="card-title">HTML</h5><p class="card-text">12 lessons</p></div></div></div>
    <div class="col-lg-4"><div class="card h-100"><div class="card-body"><h5 class="card-title">CSS</h5><p class="card-text">14 lessons</p></div></div></div>
    <div class="col-lg-4"><div class="card h-100"><div class="card-body"><h5 class="card-title">PHP</h5><p class="card-text">18 lessons</p></div></div></div>
  </div>
</div>
```

```output
Three equal-height cards in one row from 992px up; stacked on smaller screens
```

**6. Success alert**

```html
<div class="alert alert-success" role="alert">Payment received</div>
```

```output
Green success alert banner with the message text
```

**7. Login form**

```html
<form style="max-width: 340px">
  <div class="mb-3"><label class="form-label" for="em">Email</label><input class="form-control" id="em" type="email" /></div>
  <div class="mb-3"><label class="form-label" for="pw">Password</label><input class="form-control" id="pw" type="password" /></div>
  <div class="mb-3 form-check"><input class="form-check-input" id="rem" type="checkbox" /><label class="form-check-label" for="rem">Remember me</label></div>
  <button class="btn btn-primary w-100" type="submit">Log in</button>
</form>
```

**8. Badge on a nav link**

```html
<ul class="nav">
  <li class="nav-item"><a class="nav-link" href="#">Results <span class="badge text-bg-danger">New</span></a></li>
</ul>
```

**9. Two independent FAQs**

```html
<button class="btn btn-link" type="button" data-bs-toggle="collapse" data-bs-target="#q1" aria-expanded="false" aria-controls="q1">Hostel curfew?</button>
<div class="collapse" id="q1"><div class="card card-body">Gates close at 9:30 pm.</div></div>
<button class="btn btn-link" type="button" data-bs-toggle="collapse" data-bs-target="#q2" aria-expanded="false" aria-controls="q2">Mess fee?</button>
<div class="collapse" id="q2"><div class="card card-body">Rs 3,200 per month.</div></div>
```

Each button targets its own id, so opening one does not close the other.

**10. Viva answer.** Mobile-first means classes without an infix apply to every width, and `md`, `lg` and so on add rules only from that width upwards (CSS `min-width` media queries). You design the phone layout first and enhance for bigger screens, which matches how most students actually open college sites. To change the primary colour: with Sass, set `$primary` before importing Bootstrap and recompile. With the CDN CSS, override `--bs-primary` and `--bs-primary-rgb` on `:root` (used by utilities like `text-primary` and `bg-primary`), and set the button variables after Bootstrap's link:

```css
:root {
  --bs-primary: #6f42c1;
  --bs-primary-rgb: 111, 66, 193;
}
.btn-primary {
  --bs-btn-bg: #6f42c1;
  --bs-btn-border-color: #6f42c1;
}
```

`#6f42c1` is red 111, green 66, blue 193, so the hex and the rgb triple describe the same purple.

?? alert-success colour? | Red error | Green success* | Grey | Alert names follow theme colours.
?? Bootstrap 5 toggle attribute prefix? | data-toggle | data-bs-toggle* | on-click | The bs namespace was added in v5.
?? What replaced card-deck in Bootstrap 5? | card-group only | The grid: a row with col classes* | It still works | card-deck was removed in v5.

Q: How do you customise Bootstrap's primary colour?
A: With Sass, set $primary before importing Bootstrap and recompile. With the CDN CSS, override --bs-primary and --bs-primary-rgb on :root for utilities, and set .btn-primary variables such as --bs-btn-bg and --bs-btn-border-color in a stylesheet linked after Bootstrap.
T: Practice


# TAB 7 — PHP with MySQL (`php`)

**Server-side PHP, forms, sessions and database apps — XAMPP friendly, PDO-safe**

## Module map

### Part 1: Start here

- Start here — PHP on your machine — `php-start-here` (`010-start-here.md`)
- Variables, echo and types — `php-variables` (`020-variables.md`)

### Part 2: Language core

- if, else and elseif — `php-control` (`030-control.md`)
- while, for and foreach — `php-loops` (`040-loops.md`)
- Functions and return — `php-functions` (`050-functions.md`)
- Indexed and associative arrays — `php-arrays` (`060-arrays.md`)

### Part 3: Web PHP

- GET, POST and $_SERVER — `php-superglobals` (`070-superglobals.md`)
- Handling HTML forms — `php-forms` (`080-forms.md`)
- include, require and layouts — `php-includes` (`090-includes.md`)
- Sessions and login state — `php-sessions` (`100-sessions.md`)

### Part 4: Database

- PDO — connect without mysql server — `php-pdo-intro` (`110-pdo-intro.md`)
- SELECT, INSERT, UPDATE basics — `php-crud` (`120-crud.md`)
- Mini project — student list page — `php-mini-students` (`130-mini-students.md`)

### Part 5: Security and projects

- Prepared statements and SQL injection — `php-prepared` (`140-prepared.md`)
- password_hash and password_verify — `php-password-hash` (`150-passwords.md`)
- File uploads — concepts — `php-file-upload` (`160-uploads.md`)
- Mini project — login check sketch — `php-mini-login` (`170-mini-login.md`)
- Practice — 10 PHP and MySQL drills — `php-practice-problems` (`180-practice.md`)

## Lessons


---

## Start here — PHP on your machine

The fee portal, attendance register or library system in your final-year project almost always needs a server that talks to a database. **PHP** is still the most common choice in college labs because it is free, runs on XAMPP in minutes, and pairs naturally with MySQL.

**PHP** runs on the **server**. The browser asks for a page, PHP runs your code (reads the database, checks the login), and sends back plain **HTML**. The visitor never sees your PHP source.

## Ways to run PHP for free

| Platform / tool | How to install | How to run |
|---|---|---|
| Windows lab PC | Install **XAMPP** (Apache + MariaDB + PHP) | Put files in `C:\xampp\htdocs\site`, open `http://localhost/site` |
| macOS | `brew install php` (macOS stopped bundling PHP from Monterey onwards) | `php hello.php` |
| Linux | `sudo apt install php-cli php-sqlite3` | `php hello.php` |
| Any of the above | PHP's built-in server | `php -S localhost:8080` in the project folder, then open `http://localhost:8080` |

Check the install with `php -v`. This course targets **PHP 8**.

## Your first script

```php
<?php
$college = 'Riverside College';
$students = 120;
echo "Welcome to $college\n";
echo "Seats this year: $students\n";
echo 'PHP major version: ' . PHP_MAJOR_VERSION . "\n";
```

```output
Welcome to Riverside College
Seats this year: 120
PHP major version: 8
```

## How a request works, step by step

1. The browser requests `http://localhost/site/fees.php`.
2. Apache (or the built-in server) hands the file to the PHP engine.
3. PHP runs the code; anything you `echo` becomes the response body.
4. The browser receives only the resulting HTML.

Every checked sample in this course is a complete `<?php` file you can save and run with `php file.php`. A file that is only PHP should not end with `?>`, so no stray blank line is sent by accident.

> warn: Common mistake: double-clicking a `.php` file so it opens as `file:///...` in the browser. The browser cannot run PHP; you see raw code or a download. Always go through `http://localhost` or the `php` command.

> tip: In labs you will use MySQL through **PDO**. Our database samples use the same PDO code with **SQLite in memory**, so they run without a database server; switching to MySQL only changes the connection string.

?? Where does PHP mainly run? | Inside the browser only | On the server* | On the phone GPU | The browser only receives the HTML result.
?? XAMPP includes? | Only PHP | Apache, MariaDB/MySQL and PHP* | Flutter | It is the classic student stack.
?? How do you install PHP on a current Mac? | It is built in | brew install php* | From the App Store | macOS stopped shipping PHP from Monterey.

Q: What is the difference between PHP and JavaScript in the browser?
A: JavaScript in a page runs in the user's browser, where the user can read and change it. PHP runs on the server, so it can safely use databases, passwords and secret keys that the user must never see.
T: Start here


---

## Variables, echo and types

Every PHP program, from a canteen bill to a marksheet, starts by storing values in variables. PHP's loose typing is also the source of classic viva questions like "what is `"40" + 2`?", so it pays to know the rules exactly.

Variables start with `$`, need no declaration, and take their type from the value. **echo** prints.

## The basic types

| Type | Example | Note |
|---|---|---|
| int | `$marks = 42;` | Whole numbers |
| float | `$fee = 1250.50;` | Decimals; prints as `1250.5` |
| string | `$name = 'Anita';` | Single or double quotes |
| bool | `$passed = true;` | `echo true` prints `1`, `echo false` prints nothing |
| null | `$remark = null;` | No value |

```php
<?php
$student = 'Anita';
$marks = 42;
$fee = 1250.50;
echo $student . ' scored ' . $marks . ' fee Rs ' . $fee . "\n";
echo gettype($marks) . ' ' . gettype($fee) . ' ' . gettype($student) . "\n";
```

```output
Anita scored 42 fee Rs 1250.5
integer double string
```

`gettype()` calls a float "double" for historical reasons.

## Quotes and joining

- Double quotes expand variables: `"Hi $student"` gives `Hi Anita`. Single quotes do not.
- `.` joins strings. `+` is always arithmetic, never joining.

## `+` versus `.`

```php
<?php
$typed = "40";
var_dump($typed + 2);
var_dump($typed . 2);
var_dump((int) "45 marks");
$total = (int) $typed + (int) "38";
echo "Total $total\n";
try {
    $bad = "abc" + 2;
} catch (TypeError $e) {
    echo "TypeError: cannot add a non-numeric string\n";
}
```

```output
int(42)
string(3) "402"
int(45)
Total 78
TypeError: cannot add a non-numeric string
```

Step by step:

1. `"40" + 2` converts the numeric string to a number and gives `42`.
2. `"40" . 2` turns 2 into text and joins: `"402"`.
3. `(int) "45 marks"` reads the leading digits and gives `45`.
4. In PHP 8, `"abc" + 2` throws a `TypeError` because `"abc"` is not numeric at all.

Form values from `$_POST` are always strings, so cast them with `(int)` or `(float)` before doing maths.

> warn: Common mistake: using `+` to join strings, as in JavaScript. In PHP `+` is always arithmetic; `"Roll " + 5` throws a TypeError. Use `.` to join.

> note: `var_dump()` shows both type and value, so use it in viva demos instead of `echo` when the type matters.

?? Concatenation operator in PHP? | + | .* | & | The dot joins strings.
?? What is "40" + 2 in PHP 8? | "402" | 42* | TypeError | + is always arithmetic; numeric strings are converted.
?? What does "abc" + 2 do in PHP 8? | Gives 2 | Throws a TypeError* | Gives "abc2" | Non-numeric strings in arithmetic throw in PHP 8.

Q: What is the difference between echo and print?
A: Both output text. echo is a language construct that can take several comma-separated arguments and returns nothing; print takes one argument and returns 1, so it can be used inside an expression. Either is fine in labs.
T: Basics


---

## if, else and elseif

Pass or fail, hostel fee concession or not, late fine or no fine: every real program decides. PHP's `if` works like C's, but its loose comparison `==` versus strict `===` is a favourite viva trap.

## Pass mark

```php
<?php
$marks = 34;
if ($marks >= 35) {
    echo "Pass\n";
} else {
    echo "Fail\n";
}
```

```output
Fail
```

## Grades with elseif

```php
<?php
function grade(int $m): string
{
    if ($m >= 75) {
        return 'Distinction';
    } elseif ($m >= 60) {
        return 'First class';
    } elseif ($m >= 35) {
        return 'Pass';
    }
    return 'Fail';
}

foreach ([82, 64, 35, 20] as $m) {
    echo $m . ' => ' . grade($m) . "\n";
}
```

```output
82 => Distinction
64 => First class
35 => Pass
20 => Fail
```

Order matters: test the highest band first. If `>= 35` came first, 82 would wrongly print "Pass".

## Comparison operators

| Operator | Meaning | `"35" OP 35` |
|---|---|---|
| `==` | Equal after type juggling | true |
| `===` | Same value **and** same type | false |
| `!=` / `!==` | Not equal (loose / strict) | false / true |
| `<=>` | Spaceship: -1, 0 or 1 | 0 |

```php
<?php
$fromForm = "35";
var_dump($fromForm == 35);
var_dump($fromForm === 35);
var_dump(0 == "a");
var_dump(null ?? 'no remark');
echo match (true) {
    (int) $fromForm >= 35 => "Eligible\n",
    default => "Not eligible\n",
};
```

```output
bool(true)
bool(false)
bool(false)
string(9) "no remark"
Eligible
```

`0 == "a"` is `false` in PHP 8. In PHP 7 it was `true`, which is why old textbooks still warn about it.

`match` (PHP 8) is a stricter, shorter `switch`: it compares with `===` and returns a value.

> warn: Common mistake: writing `if ($marks = 35)` with a single `=`. That assigns 35 and is always true. Use `==` or, better, `===`.

> tip: Prefer `===` unless you have a reason. Values from forms are strings, so cast first (`(int) $_POST['marks']`) and then compare strictly.

?? Output for 34 in the pass-mark sample? | Pass | Fail* | Nothing | 34 is below 35.
?? === checks? | Value only | Value and type* | Reference | It is strict comparison.
?? What is 0 == "a" in PHP 8? | true | false* | TypeError | PHP 8 compares a number with a non-numeric string as strings.

Q: Which values are falsy in PHP?
A: false, 0, 0.0, "", "0", null and an empty array. Almost everything else is truthy, including "0.0" and " " (a space), which are common exam edge cases.
T: Control


---

## while, for and foreach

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


---

## Functions and return

A college project that calculates GST on canteen items in five different pages should not repeat the formula five times. Functions let you write the rule once, test it once and reuse it everywhere.

## Function features

| Feature | Syntax | Example |
|---|---|---|
| Parameter type | `int $price` | Rejects non-numeric values; with `declare(strict_types=1)` also rejects strings like `"500"` |
| Default value | `int $rate = 5` | Caller may skip it |
| Return type | `): int` | Documents and enforces the result |
| Named argument (PHP 8) | `gst(rate: 18, price: 500)` | Order no longer matters |
| No result | `): void` | Function only prints or saves |

## GST function

```php
<?php
function gst(int $price, int $rate = 5): int
{
    return intdiv($price * $rate, 100);
}

echo gst(1000) . ' ' . gst(1000, 18) . "\n";
echo gst(rate: 12, price: 250) . "\n";
```

```output
50 180
30
```

Trace: 1000 × 5 / 100 = 50; 1000 × 18 / 100 = 180; 250 × 12 / 100 = 30. `intdiv` gives a whole-rupee result.

## Scope: functions do not see outside variables

```php
<?php
$hostelFee = 18000;

function withMess(int $fee, int $mess = 3200): int
{
    return $fee + $mess;
}

function broken(): string
{
    return isset($hostelFee) ? 'seen' : 'not seen';
}

echo withMess($hostelFee) . "\n";
echo broken() . "\n";
$double = fn(int $x): int => $x * 2;
echo $double(withMess(1000, 500)) . "\n";
```

```output
21200
not seen
3000
```

- `withMess` gets the fee as a parameter: 18000 + 3200 = 21200.
- `broken` cannot see `$hostelFee`; variables inside a function are local.
- `fn(...) => ...` is an **arrow function** (PHP 7.4+): a short function you can store in a variable. Here (1000 + 500) × 2 = 3000.

## Steps to write a good function

1. Name it as a verb: `calculateFine`, `gradeFor`.
2. Pass everything it needs as parameters.
3. Return a value instead of echoing, so other code can reuse it.
4. Add types for parameters and return.

> warn: Common mistake: using a global variable inside a function and getting "Undefined variable". Pass the value as a parameter instead of reaching for `global`.

> note: Function names are case-insensitive (`GST()` calls `gst()`), but variable names are case-sensitive (`$Fee` and `$fee` differ). This contrast is a common viva question.

?? First number printed by gst(1000)? | 180 | 50* | 5 | Default rate 5 percent of 1000.
?? What does : int after the parameters mean? | A loop | A return type declaration* | Visibility | The function must return an int.
?? Why does broken() print not seen? | Typo | Functions have their own local scope* | isset is wrong | Outside variables are not visible inside a function.

Q: What does the global keyword do, and should you use it?
A: global $x pulls a variable from the global scope into a function. Avoid it in new code because hidden dependencies make bugs hard to trace; pass values as parameters or use classes instead.
T: Functions


---

## Indexed and associative arrays

A class list, a marks register, a row fetched from MySQL: in PHP all of these are **arrays**. Database results arrive as arrays, so being fluent with them makes the later database lessons easy.

A PHP array is an **ordered map**: every value has a key. Keys can be integers (an indexed list) or strings (an associative array).

## Kinds of arrays

| Kind | Example | Read |
|---|---|---|
| Indexed | `$names = ['Ravi', 'Anita'];` | `$names[0]` is `Ravi` |
| Associative | `$marks = ['Maths' => 42];` | `$marks['Maths']` is `42` |
| Integer keys you choose | `[101 => 78, 102 => 65]` | `$m[101]` is `78` |
| Nested | `['name' => 'Jo', 'marks' => [40, 52]]` | `$s['marks'][1]` is `52` |

## Roll to marks map

```php
<?php
$marks = [
    101 => 78,
    102 => 65,
];
echo $marks[101] . ' ' . $marks[102] . "\n";
$marks[] = 90;
$marks[110] = 55;
print_r($marks);
echo 'Count: ' . count($marks) . "\n";
```

```output
78 65
Array
(
    [101] => 78
    [102] => 65
    [103] => 90
    [110] => 55
)
Count: 4
```

`$marks[] = 90` appends using the next integer key, one more than the largest so far (103).

## Useful functions

```php
<?php
$subjects = ['Maths' => 42, 'Physics' => 38, 'Chemistry' => 29];
echo 'Average: ' . round(array_sum($subjects) / count($subjects), 2) . "\n";
echo 'Has Physics? ' . (array_key_exists('Physics', $subjects) ? 'yes' : 'no') . "\n";
echo 'Any 42? ' . (in_array(42, $subjects, true) ? 'yes' : 'no') . "\n";
arsort($subjects);
echo 'Best: ' . array_key_first($subjects) . "\n";
$passed = array_filter($subjects, fn(int $m): bool => $m >= 35);
echo 'Passed: ' . implode(', ', array_keys($passed)) . "\n";
```

```output
Average: 36.33
Has Physics? yes
Any 42? yes
Best: Maths
Passed: Maths, Physics
```

Check: (42 + 38 + 29) / 3 = 109 / 3 = 36.33. `arsort` sorts by value, highest first, and keeps the keys.

| Function | Does |
|---|---|
| `count($a)` | Number of elements |
| `array_key_exists($k, $a)` | Is the key present? |
| `in_array($v, $a, true)` | Is the value present (strict)? |
| `sort` / `asort` / `ksort` | Sort values / values keeping keys / by keys |
| `implode(', ', $a)` | Join values into one string |

> warn: Common mistake: using `sort()` on an associative array. `sort` throws away the string keys and renumbers 0, 1, 2. Use `asort` or `arsort` to keep subject names.

> tip: `print_r` and `var_dump` are your best debugging tools for arrays. Wrap the output in `<pre>` when viewing in a browser.

?? Value at key 101? | 65 | 78* | 101 | Associative lookup by key.
?? Arrays in PHP are? | Fixed C arrays only | Ordered maps that also act as lists* | Objects only | Every value has a key.
?? $marks[] = 90 after keys 101 and 102 uses key? | 0 | 103* | 90 | Next integer key after the largest.

Q: What is the difference between count() and sizeof()?
A: They are aliases and return the number of elements. Prefer count() because it is the name everyone reads first.
T: Arrays


---

## GET, POST and $_SERVER

When a student types a roll number into a result search box, how does PHP receive it? Through **superglobals**: built-in arrays that PHP fills before your script runs. Every form-handling question in labs starts here.

## The main superglobals

| Array | Filled from | Example |
|---|---|---|
| `$_GET` | URL query string | `result.php?roll=101` gives `$_GET['roll']` = `"101"` |
| `$_POST` | Form body sent with `method="post"` | `$_POST['password']` |
| `$_SERVER` | Request and server details | `$_SERVER['REQUEST_METHOD']` is `GET` or `POST` |
| `$_SESSION` | Server-side session store | Lesson on sessions |
| `$_COOKIE` | Cookies the browser sent | `$_COOKIE['theme']` |
| `$_FILES` | Uploaded files | Lesson on uploads |

All values in `$_GET` and `$_POST` are **strings** (or arrays of strings). The user can type anything, so you validate and cast every one.

## Simulated GET (runs on the command line)

On the CLI there is no browser request, so the sample fills `$_GET` by hand. On Apache, PHP fills it from the URL.

```php
<?php
$_GET['roll'] = '101';
$_GET['sem'] = '3abc';
$roll = (int) $_GET['roll'];
$sem = filter_var($_GET['sem'], FILTER_VALIDATE_INT);
$page = (int) ($_GET['page'] ?? 1);
echo "Roll $roll\n";
echo 'Semester valid? ' . ($sem === false ? 'no' : 'yes') . "\n";
echo "Page $page\n";
```

```output
Roll 101
Semester valid? no
Page 1
```

Step by step:

1. `(int) '101'` gives `101`.
2. `filter_var('3abc', FILTER_VALIDATE_INT)` returns `false` because the whole string is not an integer. Use it when bad input must be rejected, not silently cut.
3. `$_GET['page'] ?? 1`: the **null coalescing operator** returns `1` because `page` is missing, with no "undefined index" warning.

## Telling GET from POST

```php
<?php
$_SERVER['REQUEST_METHOD'] = 'POST';
$_POST = ['name' => '  Meera ', 'fee' => '4500'];
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $name = trim($_POST['name'] ?? '');
    $fee = (int) ($_POST['fee'] ?? 0);
    echo 'Saving ' . htmlspecialchars($name) . " with fee Rs $fee\n";
} else {
    echo "Show the empty form\n";
}
```

```output
Saving Meera with fee Rs 4500
```

This "same page shows the form on GET and saves on POST" pattern is used in most college projects.

> warn: Common mistake: putting `$_GET` or `$_POST` values straight into SQL or HTML. Cast or validate them, use prepared statements for SQL, and `htmlspecialchars()` when echoing into a page.

> tip: Never send passwords with GET. They appear in the address bar, browser history and server logs. Use POST for anything sensitive.

?? Where does $_GET data come from? | The response body | The URL query string* | Email | It is visible in the address bar.
?? What does $_GET['page'] ?? 1 give when page is missing? | An error | 1* | null | ?? returns the right side when the left is missing or null.
?? Values in $_POST are of type? | int | string* | bool | Form data always arrives as text.

Q: What does $_REQUEST contain, and why avoid it?
A: It merges GET, POST and, depending on the request_order and variables_order settings in php.ini, COOKIE values. Avoid it because you cannot tell where a value came from, which matters for security reviews.
T: Web


---

## Handling HTML forms

Admission enquiry, hostel leave request, feedback form: the first "real" PHP page in most projects receives a form. Doing it safely (trim, validate, escape) is also what examiners look for when they read your code.

## The round trip

1. The HTML form has `method="post"` and `action="enquiry.php"`.
2. The browser sends each field's `name` and value.
3. PHP reads `$_POST['name']`, cleans and validates it.
4. PHP replies with HTML: errors next to the fields, or a success message, or a redirect.

| Step | PHP tool |
|---|---|
| Missing field | `$_POST['x'] ?? ''` |
| Spaces | `trim()` |
| Length | `strlen()` (bytes) or `mb_strlen()` (characters) |
| Email or number | `filter_var($v, FILTER_VALIDATE_EMAIL)`, `FILTER_VALIDATE_INT` |
| Echo back safely | `htmlspecialchars($v)` |

## The form (HTML side)

```html
<!DOCTYPE html>
<html lang="en">
<head><meta charset="utf-8" /><title>Enquiry</title></head>
<body>
  <form method="post" action="enquiry.php">
    <label for="name">Name</label> <input id="name" name="name" />
    <label for="email">Email</label> <input id="email" name="email" type="email" />
    <button type="submit">Send</button>
  </form>
</body>
</html>
```

```output
A simple form with Name and Email boxes and a Send button that posts to enquiry.php
```

## Validate name length (fixed demo input)

```php
<?php
$name = '  Ravi  ';
$name = trim($name);
if (strlen($name) < 2) {
    echo "Invalid\n";
} else {
    echo "Hello $name\n";
}
```

```output
Hello Ravi
```

## Full validation with an error list

On the CLI we fill `$_POST` ourselves; on Apache it comes from the browser.

```php
<?php
$_POST = ['name' => ' <b>Ravi</b> ', 'email' => 'ravi@riverside', 'age' => '19'];
$errors = [];
$name = trim($_POST['name'] ?? '');
$email = trim($_POST['email'] ?? '');
$age = filter_var($_POST['age'] ?? '', FILTER_VALIDATE_INT, ['options' => ['min_range' => 16, 'max_range' => 60]]);
if (strlen($name) < 2) {
    $errors[] = 'Name is too short';
}
if (filter_var($email, FILTER_VALIDATE_EMAIL) === false) {
    $errors[] = 'Email is not valid';
}
if ($age === false) {
    $errors[] = 'Age must be 16 to 60';
}
echo 'Name shown as: ' . htmlspecialchars($name) . "\n";
echo $errors ? 'Errors: ' . implode('; ', $errors) . "\n" : "Saved\n";
```

```output
Name shown as: &lt;b&gt;Ravi&lt;/b&gt;
Errors: Email is not valid
```

`htmlspecialchars` turns `<` and `>` into `&lt;` and `&gt;`, so the browser shows the tags as text instead of running them. That is how you block **XSS** (cross-site scripting). `ravi@riverside` fails because the filter wants a dotted domain such as `riverside.edu`.

> warn: Common mistake: echoing `$_POST['name']` straight back into the page ("Thank you, Ravi"). A user who types `<script>` runs JavaScript on your site. Always wrap user text in `htmlspecialchars()` when it goes into HTML.

> tip: After a successful save, redirect with `header('Location: thanks.php'); exit;`. This Post/Redirect/Get pattern stops a page refresh from submitting the form twice.

?? What does trim do? | Uppercase | Removes leading and trailing whitespace* | Encrypts | It cleans user input.
?? When should you use htmlspecialchars? | Never | When echoing user text into HTML* | Only for SQL | It prevents script injection.
?? Why does ravi@riverside fail FILTER_VALIDATE_EMAIL? | It has an @ | The domain has no dot* | It is too long | The filter expects a domain like riverside.edu.

Q: When do you use a GET form and when a POST form?
A: GET for searches and filters, because the URL can be bookmarked and shared. POST for creating or changing data and for anything sensitive like passwords; the values travel in the request body, not the URL.
T: Forms


---

## include, require and layouts

A college site with ten pages should not have the same navbar typed ten times. When the principal asks to add a "Results" link, you want to change one file. PHP's **include** and **require** pull shared files into every page.

## The four statements

| Statement | If the file is missing | If already included |
|---|---|---|
| `include 'x.php';` | Warning, script continues | Includes again |
| `require 'x.php';` | Fatal error, script stops | Includes again |
| `include_once` | Warning | Skips |
| `require_once` | Fatal error | Skips |

Use `require_once` for files the page cannot work without (config, database connection, functions). Use `include` for optional bits like an ad banner.

## A typical project layout

```text
site/
  config.php        database settings (keep out of public repos)
  header.php        <!DOCTYPE>, <head>, navbar
  footer.php        footer, closing tags
  fees.php          require __DIR__ . '/header.php'; ... page body ... require __DIR__ . '/footer.php';
```

`__DIR__` is the folder of the current file, so the path works no matter which folder the page was opened from.

## Simple layout pieces (one runnable file)

Checked samples must be a single file, so this one uses functions in place of separate header and footer files. The idea is identical.

```php
<?php
function render_header(string $title): void
{
    echo "<!DOCTYPE html><html><head><title>" . htmlspecialchars($title) . "</title></head><body>";
}
function render_footer(): void
{
    echo "</body></html>";
}
render_header('Fees');
echo '<p>Semester Rs 45000</p>';
render_footer();
```

```output
<!DOCTYPE html><html><head><title>Fees</title></head><body><p>Semester Rs 45000</p></body></html>
```

## Real include, created on the fly

This sample writes a small file into the system temp folder, then includes it, so you can see `require_once` and its return value working.

```php
<?php
$file = sys_get_temp_dir() . '/college_config_demo.php';
file_put_contents($file, "<?php\nreturn ['college' => 'Riverside College', 'fee' => 45000];\n");
$config = require $file;
echo $config['college'] . ' fee Rs ' . $config['fee'] . "\n";
$again = require_once $file;
var_dump($again);
$missing = @include sys_get_temp_dir() . '/no_such_file_123.php';
var_dump($missing);
unlink($file);
```

```output
Riverside College fee Rs 45000
bool(true)
bool(false)
```

Step by step:

1. A config file can `return` an array; `require` hands that array back.
2. `require_once` sees the file was already loaded and returns `true` instead of loading again.
3. `include` of a missing file returns `false` (the `@` hides the warning just for this demo).

> warn: Common mistake: committing `config.php` with the database password to a public repository. Keep it out of version control or read secrets from environment variables, and keep it outside the web root where possible.

> tip: Viva line: "require for must-have files, include for optional ones, and `_once` when the file defines functions, to avoid 'cannot redeclare function' errors."

?? require vs include when the file is missing? | Same | require stops the script* | include always crashes | Fatal error versus warning.
?? Why split the header into its own file? | Faster SQL | Reuse the navigation on every page* | A PHP rule | One change updates all pages.
?? What does require_once return if the file is already included? | false | true* | The array again | It skips loading and returns true.

Q: What is the __DIR__ constant?
A: The absolute folder of the current file. Use it for reliable paths, as in require __DIR__ . '/config.php';, so includes still work when the page is opened from a different folder.
T: Web


---

## Sessions and login state

HTTP forgets you after every page. Yet the student portal remembers that roll 101 logged in, and the canteen site keeps your cart while you browse. That memory is a **session**, and "cookie versus session" is one of the most common PHP viva questions.

## How a session works, step by step

1. The page calls `session_start()`.
2. PHP creates a random **session id** and sends it to the browser in a cookie (named `PHPSESSID` by default).
3. Data you put in `$_SESSION` is saved **on the server**, filed under that id.
4. On the next page the browser sends the cookie back; `session_start()` finds the id and reloads `$_SESSION`.
5. `session_destroy()` (on logout) deletes the server-side data.

| | Cookie | Session |
|---|---|---|
| Stored where | In the browser | On the server |
| User can read or edit it? | Yes | No, only the id |
| Size | About 4 KB per cookie | Limited by server storage |
| Good for | Theme choice, "remember me" token | Logged-in user id, cart |

## Store student id

```php
<?php
session_start();
$_SESSION['roll'] = 101;
echo 'Logged roll ' . $_SESSION['roll'] . "\n";
```

```output
Logged roll 101
```

## Login, check, logout

```php
<?php
session_start();

function login(int $roll): void
{
    session_regenerate_id(true);
    $_SESSION['roll'] = $roll;
    $_SESSION['cart'] = [];
}

function isLoggedIn(): bool
{
    return isset($_SESSION['roll']);
}

login(101);
$_SESSION['cart'][] = 'Masala dosa';
$_SESSION['cart'][] = 'Tea';
echo 'Logged in? ' . (isLoggedIn() ? 'yes' : 'no') . "\n";
echo 'Cart items: ' . count($_SESSION['cart']) . "\n";
$_SESSION = [];
session_destroy();
echo 'After logout? ' . (isLoggedIn() ? 'yes' : 'no') . "\n";
```

```output
Logged in? yes
Cart items: 2
After logout? no
```

- `session_regenerate_id(true)` gives the user a fresh id at login and deletes the old one. This defeats **session fixation**, where an attacker plants a known id before the victim logs in.
- Logout clears the array (`$_SESSION = []`) and then destroys the stored data.

On a real site every protected page starts with:

```php
<?php
session_start();
$_SESSION['roll'] = 101; // demo only: pretend login.php set this earlier
if (!isset($_SESSION['roll'])) {
    echo "Redirect to login.php\n";
} else {
    echo "Show the marks page\n";
}
```

```output
Show the marks page
```

In production the first branch would be `header('Location: login.php'); exit;`.

> warn: Common mistake: calling `session_start()` after some HTML has been echoed. On Apache you get "headers already sent", because the session cookie is a header and must go before any output. Put `session_start()` on the very first lines.

> note: The command line has no browser, so these samples run but no cookie is actually sent. The same code works unchanged under Apache or `php -S`.

?? Where does $_SESSION data live? | In the browser only | On the server* | Always in the URL | Only the session id travels in a cookie.
?? When must session_start be called? | After the HTML | Before any output* | Never on forms | The session cookie is a header.
?? Why call session_regenerate_id(true) at login? | Speed | To prevent session fixation* | To log out | It replaces any id an attacker may have planted.

Q: What is the difference between a cookie and a session?
A: A cookie is a small value stored in the browser and sent with every request; the user can read and change it. A session keeps the data on the server and gives the browser only a random id in a cookie, so sensitive state like the logged-in user id cannot be tampered with.
T: Sessions


---

## PDO — connect without mysql server

Your project's marks, fees and logins live in a database, usually MySQL on XAMPP. **PDO** (PHP Data Objects) is the modern, built-in way to talk to it, and it is what examiners expect in new code instead of the old `mysql_*` functions.

PDO is one API for many databases. Only the **DSN** (data source name, the connection string) changes:

| Database | DSN | Needs a server? |
|---|---|---|
| SQLite in memory | `sqlite::memory:` | No, lives in RAM for one script run |
| SQLite file | `sqlite:/path/college.db` | No, one file |
| MySQL / MariaDB on XAMPP | `mysql:host=127.0.0.1;dbname=college;charset=utf8mb4` | Yes, plus user and password |

All database samples in this course use `sqlite::memory:` so they run anywhere without installing MySQL. The same PDO code works with MySQL when you change the DSN and pass the user name and password.

## Connect, create, insert, read

```php
<?php
$pdo = new PDO('sqlite::memory:');
$pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
$pdo->exec('CREATE TABLE marks (roll INTEGER PRIMARY KEY, score INTEGER)');
$pdo->exec('INSERT INTO marks VALUES (101, 78)');
$score = $pdo->query('SELECT score FROM marks WHERE roll = 101')->fetchColumn();
echo "Score $score\n";
```

```output
Score 78
```

The SQL here uses only fixed literals. As soon as a value comes from a user, switch to prepared statements (next lessons).

## The connection you will reuse in projects

```php
<?php
$dsn = 'sqlite::memory:';
$user = null;
$pass = null;
$options = [
    PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
];
try {
    $pdo = new PDO($dsn, $user, $pass, $options);
    echo 'Connected using driver: ' . $pdo->getAttribute(PDO::ATTR_DRIVER_NAME) . "\n";
} catch (PDOException $e) {
    echo "Could not connect\n";
    exit(1);
}
try {
    $pdo->query('SELECT * FROM no_such_table');
} catch (PDOException $e) {
    echo "Caught a PDOException\n";
}
```

```output
Connected using driver: sqlite
Caught a PDOException
```

For MySQL on XAMPP the only lines that change are:

```php
<?php
$dsn = 'mysql:host=127.0.0.1;dbname=college;charset=utf8mb4';
$user = 'root';
$pass = '';
echo "DSN ready for MySQL: $dsn\n";
```

```output
DSN ready for MySQL: mysql:host=127.0.0.1;dbname=college;charset=utf8mb4
```

What each option does:

- `ERRMODE_EXCEPTION`: a failed query throws `PDOException` instead of silently returning `false`. In PHP 8 this is already the default, but setting it makes your intent clear.
- `FETCH_ASSOC`: rows come back as `['roll' => 101, 'score' => 78]`, keyed by column name.
- `charset=utf8mb4` in the MySQL DSN: stores Hindi, Tamil or emoji names correctly.

> warn: Common mistake: building SQL by joining `$_POST` values into the query string. That opens the door to SQL injection. Use prepared statements, shown in the next lessons.

> tip: In production, catch `PDOException` and show a friendly "Try again later" message. Printing `$e->getMessage()` to the browser can leak your database name and user.

?? What does fetchColumn return here? | The whole table | The single value 78* | An error | It returns one column of the next row.
?? What is sqlite::memory:? | A file on disk | A database in RAM for practice* | MySQL only | It disappears when the script ends.
?? To move a PDO script from SQLite to MySQL you mainly change? | Every query | The DSN, user and password* | The PHP version | PDO keeps the same API across drivers.

Q: mysqli or PDO: which should you use?
A: Both can talk to MySQL safely with prepared statements. PDO works with many databases through one API, supports named placeholders and throws exceptions cleanly, so it is the better default for new projects.
T: Database


---

## SELECT, INSERT, UPDATE basics

Every database project, whether a library register or a hostel allotment system, is four operations: add a record, list records, change one, remove one. This is **CRUD**, and practical exams almost always ask you to demonstrate all four.

| Letter | SQL | PDO call |
|---|---|---|
| Create | `INSERT` | `prepare()` + `execute()` |
| Read | `SELECT` | `query()` or `prepare()`, then `fetch()` / `fetchAll()` |
| Update | `UPDATE ... WHERE` | `prepare()` + `execute()`, then `rowCount()` |
| Delete | `DELETE ... WHERE` | `prepare()` + `execute()`, then `rowCount()` |

The samples use `sqlite::memory:` so they run offline; the same PDO code works with MySQL by changing the DSN.

## Read with fetchAll

```php
<?php
$pdo = new PDO('sqlite::memory:');
$pdo->exec('CREATE TABLE student (name TEXT, marks INTEGER)');
$pdo->exec("INSERT INTO student VALUES ('Ravi', 40)");
$pdo->exec("INSERT INTO student VALUES ('Anita', 52)");
$rows = $pdo->query('SELECT name, marks FROM student ORDER BY marks DESC')->fetchAll(PDO::FETCH_ASSOC);
echo $rows[0]['name'] . ' ' . $rows[0]['marks'] . "\n";
```

```output
Anita 52
```

`ORDER BY marks DESC` puts the highest first, so row 0 is Anita.

## All four operations

```php
<?php
$pdo = new PDO('sqlite::memory:');
$pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
$pdo->exec('CREATE TABLE book (id INTEGER PRIMARY KEY, title TEXT, copies INTEGER)');

$add = $pdo->prepare('INSERT INTO book (title, copies) VALUES (?, ?)');
$add->execute(['Let Us C', 5]);
$add->execute(['DBMS Basics', 2]);
$add->execute(['Old Atlas', 1]);
echo 'New id: ' . $pdo->lastInsertId() . "\n";

$upd = $pdo->prepare('UPDATE book SET copies = copies - 1 WHERE title = ?');
$upd->execute(['Let Us C']);
echo 'Updated rows: ' . $upd->rowCount() . "\n";

$del = $pdo->prepare('DELETE FROM book WHERE copies < ?');
$del->execute([2]);
echo 'Deleted rows: ' . $del->rowCount() . "\n";

foreach ($pdo->query('SELECT id, title, copies FROM book ORDER BY id') as $row) {
    echo $row['id'] . ' ' . htmlspecialchars($row['title']) . ' x' . $row['copies'] . "\n";
}
```

```output
New id: 3
Updated rows: 1
Deleted rows: 1
1 Let Us C x4
2 DBMS Basics x2
```

Trace it:

1. Three inserts get ids 1, 2, 3; `lastInsertId()` reports 3.
2. The update takes Let Us C from 5 to 4 copies: 1 row changed.
3. The delete removes books with fewer than 2 copies: only Old Atlas (1 copy). DBMS Basics has exactly 2, so it stays.
4. Looping over a query result gives one row at a time.

Even though these values are fixed, the sample already uses `prepare` with `?` placeholders, the habit you need when the values come from a form.

> warn: Common mistake: `DELETE FROM book` or `UPDATE book SET copies = 0` with no `WHERE`. It changes every row in the table. Run the same `WHERE` as a `SELECT` first to see which rows it matches.

> tip: `rowCount()` after UPDATE or DELETE tells you how many rows changed. Show "Record not found" when it returns 0 instead of a false "Updated successfully".

?? First row after ORDER BY marks DESC? | Ravi | Anita* | 40 | Highest marks come first.
?? How many books remain in the CRUD sample? | 3 | 2* | 1 | Old Atlas is deleted, the other two remain.
?? Is a plain exec INSERT with fixed literals acceptable? | Never | Fine in a demo with no user input* | It is illegal | User data must always go through prepared statements.

Q: What happens if you run DELETE without a WHERE clause?
A: Every row in the table is removed. It is a classic accident, so always test the WHERE condition with a SELECT first, and take a backup before bulk changes.
T: Database


---

## Mini project — student list page

"Display all students from the database in a table" is probably the single most common PHP practical question. This mini project combines PDO, loops, arrays and safe HTML output into one page you can extend into your final project.

## Plan

| Part | Lesson it comes from |
|---|---|
| Connect with PDO | PDO intro |
| Create and fill the table | CRUD |
| Read rows in a loop | Loops, `fetch` |
| Filter with a search term | Superglobals, prepared statements |
| Print safely | Forms (`htmlspecialchars`) |

The samples use `sqlite::memory:` so they run offline. With MySQL on XAMPP you change only the DSN, user and password.

## Version 1: plain list

```php
<?php
$pdo = new PDO('sqlite::memory:');
$pdo->exec('CREATE TABLE student (name TEXT, marks INTEGER)');
$pdo->exec("INSERT INTO student VALUES ('Jo', 35), ('Meera', 88)");
$stmt = $pdo->query('SELECT name, marks FROM student');
echo "<ul>\n";
while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
    echo '<li>' . htmlspecialchars($row['name']) . ': ' . (int) $row['marks'] . "</li>\n";
}
echo "</ul>\n";
```

```output
<ul>
<li>Jo: 35</li>
<li>Meera: 88</li>
</ul>
```

`fetch()` returns one row each time and `false` when rows run out, which ends the `while`.

## Version 2: table with search, result column and count

```php
<?php
$pdo = new PDO('sqlite::memory:', null, null, [
    PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
]);
$pdo->exec('CREATE TABLE student (roll INTEGER PRIMARY KEY, name TEXT, marks INTEGER)');
$ins = $pdo->prepare('INSERT INTO student (roll, name, marks) VALUES (?, ?, ?)');
foreach ([[101, 'Meera', 88], [102, 'Jo', 30], [103, 'Arjun <script>', 61], [104, 'Joseph', 47]] as $s) {
    $ins->execute($s);
}

$_GET['q'] = 'Jo';
$q = trim($_GET['q'] ?? '');
$stmt = $pdo->prepare('SELECT roll, name, marks FROM student WHERE name LIKE ? ORDER BY roll');
$stmt->execute(['%' . $q . '%']);
$rows = $stmt->fetchAll();

echo "<table>\n<tr><th>Roll</th><th>Name</th><th>Marks</th><th>Result</th></tr>\n";
foreach ($rows as $r) {
    $result = $r['marks'] >= 35 ? 'Pass' : 'Fail';
    echo '<tr><td>' . $r['roll'] . '</td><td>' . htmlspecialchars($r['name']) . '</td><td>'
        . $r['marks'] . "</td><td>$result</td></tr>\n";
}
echo "</table>\n";
echo count($rows) . " match(es) for '" . htmlspecialchars($q) . "'\n";

$all = $pdo->query('SELECT name FROM student WHERE roll = 103')->fetchColumn();
echo 'Stored safely: ' . htmlspecialchars($all) . "\n";
```

```output
<table>
<tr><th>Roll</th><th>Name</th><th>Marks</th><th>Result</th></tr>
<tr><td>102</td><td>Jo</td><td>30</td><td>Fail</td></tr>
<tr><td>104</td><td>Joseph</td><td>47</td><td>Pass</td></tr>
</table>
2 match(es) for 'Jo'
Stored safely: Arjun &lt;script&gt;
```

How it works:

1. The search term goes in as a bound parameter; the `%` wildcards are added in PHP, not typed into the SQL.
2. `LIKE '%Jo%'` matches Jo and Joseph (SQLite's `LIKE` ignores case for English letters, as does MySQL with its usual collations).
3. A name containing `<script>` is printed as harmless text thanks to `htmlspecialchars`.

## Extend it

- Add Bootstrap's `table table-striped` classes to the table.
- Add pagination with `LIMIT ? OFFSET ?` and a `page` value from `$_GET`.

> warn: Common mistake: echoing `$row['name']` without `htmlspecialchars`. If a student enters a name with HTML tags during registration, it runs on every visitor's screen.

> note: On Apache, wrap this output in the header and footer from the includes lesson so the page has a proper `<!DOCTYPE html>`.

?? Why htmlspecialchars on the name? | It is faster | XSS safety* | For SQL | It encodes text for HTML output.
?? How many rows match the search Jo? | 1 | 2* | 4 | Jo and Joseph both contain Jo.
?? while ($row = $stmt->fetch()) stops when? | After one row | fetch returns false* | Never | false means no more rows.

Q: How do you paginate a large result set?
A: Read a page number from GET, cast it to int, compute offset = (page - 1) * perPage, and run SELECT ... LIMIT ? OFFSET ? with both bound. Never fetch the whole table into memory and slice it in PHP.
T: Projects


---

## Prepared statements and SQL injection

SQL injection is still one of the most common web attacks, and "What is SQL injection and how do you prevent it?" is a near-certain viva question. The answer is one habit: **prepared statements** with bound parameters.

## The attack in one picture

Suppose a login page builds SQL by joining strings:

```text
SELECT * FROM user WHERE email = '$email' AND pass = '$pass'
```

If someone types `' OR '1'='1` as the password, the query becomes `... AND pass = '' OR '1'='1'`, which is true for every row. The attacker is in without a password.

## Unsafe versus safe

| | String concatenation | Prepared statement |
|---|---|---|
| How SQL is built | User text pasted into the query | Query text fixed, values sent separately |
| Can input change the SQL's meaning? | Yes | No, it is always treated as data |
| Placeholder | none | `?` or `:name` |

## Seeing the difference (safe demo on SQLite)

```php
<?php
$pdo = new PDO('sqlite::memory:');
$pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
$pdo->exec("CREATE TABLE student (roll INTEGER, name TEXT)");
$pdo->exec("INSERT INTO student VALUES (101, 'Ravi'), (102, 'Anita'), (103, 'Imran')");

$input = "0 OR 1=1";

$unsafe = $pdo->query("SELECT COUNT(*) FROM student WHERE roll = $input")->fetchColumn();
echo "Concatenated query returned $unsafe rows\n";

$stmt = $pdo->prepare('SELECT COUNT(*) FROM student WHERE roll = ?');
$stmt->execute([$input]);
echo 'Prepared query returned ' . $stmt->fetchColumn() . " rows\n";
```

```output
Concatenated query returned 3 rows
Prepared query returned 0 rows
```

With concatenation, `0 OR 1=1` became part of the SQL and matched every student. With a placeholder, the whole string is just one value compared with `roll`, so nothing matches. (We run the unsafe version only to show the attack.)

## Malicious text stored as data

```php
<?php
$pdo = new PDO('sqlite::memory:');
$pdo->exec('CREATE TABLE user (name TEXT)');
$stmt = $pdo->prepare('INSERT INTO user (name) VALUES (:name)');
$stmt->execute(['name' => "Robert'); DROP TABLE user;--"]);
$count = $pdo->query('SELECT COUNT(*) FROM user')->fetchColumn();
echo "Rows $count\n";
```

```output
Rows 1
```

The table was not dropped; the odd name is simply stored.

## How prepare works, step by step

1. `prepare()` sends the SQL with placeholders to the database, which parses it once.
2. `execute([...])` sends only the values.
3. The database fills the placeholders as values, never as SQL keywords.
4. The same prepared statement can be executed many times with different values, which is also faster for bulk inserts.

Note: PDO's MySQL driver emulates prepares by default: PDO itself escapes the values and sends one query. This is still safe with `charset=utf8mb4` in the DSN. Add `PDO::ATTR_EMULATE_PREPARES => false` to the options for true server-side prepares.

Placeholders work for **values** only. Table names, column names and `ASC`/`DESC` cannot be bound; pick those from a fixed allow-list in PHP.

> warn: Common mistake: "escaping" input with `addslashes()` and then concatenating. Escaping is easy to get wrong (character sets, numbers without quotes, as in the demo above). Bind every user value instead.

> tip: Viva answer in two lines: "SQL injection is when user input changes the structure of a query. Prepared statements send the query and the data separately, so input can never become SQL."

?? Row count after inserting the attack string with prepare? | 0, table gone | 1 row, stored safely* | Error | Parameter binding isolates the input.
?? What is :name in the SQL? | A column alias | A named placeholder* | Just a label | Its value is bound separately.
?? Can a table name be a bound placeholder? | Yes | No, only values can be bound* | Only in MySQL | Choose identifiers from an allow-list instead.

Q: Give a MySQL PDO connection example for XAMPP.
A: new PDO('mysql:host=localhost;dbname=college;charset=utf8mb4', 'root', '') with ERRMODE_EXCEPTION. XAMPP's root user has an empty password by default; create a separate user with a strong password before deploying anywhere.
T: Security


---

## password_hash and password_verify

Databases leak: a lost backup, a stolen laptop, an injection bug. If passwords are stored as plain text, every student account is exposed at once. PHP's **password_hash** and **password_verify** make safe storage a two-line job, and examiners check for them.

## Hashing versus encryption

| | Encryption | Password hashing |
|---|---|---|
| Can you get the original back? | Yes, with the key | No, one-way |
| Used for | Data you must read later | Passwords you only need to check |
| PHP functions | `openssl_encrypt` | `password_hash`, `password_verify` |

## What password_hash does

- `PASSWORD_DEFAULT` currently uses **bcrypt**. It generates a random **salt** automatically and stores it inside the hash string.
- Argon2id is used only if you ask for it with `PASSWORD_ARGON2ID` (and your PHP build supports it).
- The result starts with the algorithm and cost, for example `$2y$10$...` for bcrypt with cost 10 (the default before PHP 8.4) or `$2y$12$` (the default from 8.4).

```php
<?php
$plain = 'canteen2026';
$hash = password_hash($plain, PASSWORD_DEFAULT);
$ok = password_verify('canteen2026', $hash);
$bad = password_verify('wrong', $hash);
echo ($ok ? 'yes' : 'no') . ' ' . ($bad ? 'yes' : 'no') . "\n";
```

```output
yes no
```

## Same password, different hashes

```php
<?php
$a = password_hash('hostel123', PASSWORD_BCRYPT);
$b = password_hash('hostel123', PASSWORD_BCRYPT);
echo 'Same hash string? ' . ($a === $b ? 'yes' : 'no') . "\n";
echo 'Both verify? ' . (password_verify('hostel123', $a) && password_verify('hostel123', $b) ? 'yes' : 'no') . "\n";
echo 'Starts with $2y$: ' . (str_starts_with($a, '$2y$') ? 'yes' : 'no') . "\n";
echo 'Length: ' . strlen($a) . "\n";
$old = password_hash('hostel123', PASSWORD_BCRYPT, ['cost' => 10]);
echo 'Needs rehash at cost 12? ' . (password_needs_rehash($old, PASSWORD_BCRYPT, ['cost' => 12]) ? 'yes' : 'no') . "\n";
```

```output
Same hash string? no
Both verify? yes
Starts with $2y$: yes
Length: 60
Needs rehash at cost 12? yes
```

Step by step:

1. Each call picks a new random salt, so two hashes of the same password differ. Two students with the same password do not get matching rows.
2. `password_verify` reads the salt and cost out of the stored hash and recomputes, so you never store the salt separately.
3. A bcrypt hash is 60 characters. Use a `VARCHAR(255)` column so a future algorithm with a longer hash still fits.
4. `password_needs_rehash` tells you, at login, when to re-hash with stronger settings.

> warn: Common mistake: comparing hashes yourself, as in `password_hash($input, PASSWORD_DEFAULT) === $stored`. It is always false because the salt differs. Always use `password_verify($input, $stored)`.

> note: Never store `md5($pass)` or `sha1($pass)`. They are fast general-purpose hashes; attackers with a graphics card can try billions of guesses per second. bcrypt is slow on purpose.

?? Result of the first password_verify? | no | yes* | both yes | The correct password matches the hash.
?? Which column type should store the hash? | CHAR(32) | VARCHAR(255)* | INT | bcrypt is 60 characters; 255 leaves room for future algorithms.
?? What algorithm does PASSWORD_DEFAULT use today? | MD5 | bcrypt* | Argon2id always | Argon2id is used only with PASSWORD_ARGON2ID.

Q: Why not use MD5 for passwords?
A: MD5 is designed to be fast, so attackers can test billions of guesses per second, and unsalted MD5 hashes can be looked up in precomputed tables. bcrypt is deliberately slow and salted, and password_hash handles the salt for you.
T: Security


---

## File uploads — concepts

Scholarship forms need a marksheet PDF, hostel forms need a photo. File upload is a common project feature, and a careless one lets an attacker upload a PHP script and run it on your server. Learn the safe checklist once and reuse it.

## How an upload reaches PHP

1. The form has `method="post"` and `enctype="multipart/form-data"`, with `<input type="file" name="doc">`.
2. PHP saves the file to a temporary path and fills `$_FILES['doc']`.
3. Your script checks it and moves it with `move_uploaded_file()`. If you do not move it, PHP deletes the temp file when the request ends.

| `$_FILES['doc'][...]` | Comes from | Trust it? |
|---|---|---|
| `name` | The user's computer (original file name) | No |
| `type` | The browser's guess of the MIME type | No |
| `size` | Bytes PHP actually received | Yes |
| `tmp_name` | PHP's temporary path on the server | Yes |
| `error` | PHP (`UPLOAD_ERR_OK` is 0) | Yes |

Both the extension in `name` and the `type` value are **sent by the client**, so an attacker can fake them. Check the real content instead.

## Validate size and error (simulated)

```php
<?php
$file = [
    'name' => 'marksheet.pdf',
    'size' => 800_000,
    'error' => UPLOAD_ERR_OK,
];
$max = 2_000_000;
if ($file['error'] !== UPLOAD_ERR_OK) {
    echo "Upload error\n";
} elseif ($file['size'] > $max) {
    echo "Too large\n";
} else {
    echo "OK " . $file['name'] . "\n";
}
```

```output
OK marksheet.pdf
```

`800_000` uses PHP 7.4+ digit separators; it is simply 800000, which is under the 2000000-byte (about 2 MB) limit.

## Check the real MIME type and pick a safe name

This sample creates two temp files: a genuine PNG header, and a PHP script renamed to `photo.png` with a faked `type`. `finfo_file()` reads the bytes, not the name.

```php
<?php
$allowed = ['image/png' => 'png', 'image/jpeg' => 'jpg', 'application/pdf' => 'pdf'];
$finfo = new finfo(FILEINFO_MIME_TYPE);

$real = tempnam(sys_get_temp_dir(), 'up');
file_put_contents($real, "\x89PNG\r\n\x1a\n" . "\0\0\0\rIHDR" . "\0\0\0\x01\0\0\0\x01\x08\x02\0\0\0");
$fake = tempnam(sys_get_temp_dir(), 'up');
file_put_contents($fake, "<?php echo 'hacked';");

$uploads = [
    ['name' => 'hostel-photo.png', 'type' => 'image/png', 'tmp_name' => $real],
    ['name' => 'photo.png', 'type' => 'image/png', 'tmp_name' => $fake],
];
foreach ($uploads as $u) {
    $mime = $finfo->file($u['tmp_name']);
    if (!isset($allowed[$mime])) {
        echo $u['name'] . ": rejected, real type $mime\n";
        continue;
    }
    $safeName = bin2hex(random_bytes(16)) . '.' . $allowed[$mime];
    echo $u['name'] . ': accepted as ' . strlen($safeName) . "-char random name ending ." . $allowed[$mime] . "\n";
}
unlink($real);
unlink($fake);
```

```output
hostel-photo.png: accepted as 36-char random name ending .png
photo.png: rejected, real type text/x-php
```

`bin2hex(random_bytes(16))` gives 32 hex characters, plus `.png` makes 36. The extension comes from **your** allow-list, never from the user's file name.

## Safe upload checklist

1. `error` is `UPLOAD_ERR_OK` and `size` is within your limit (also set `upload_max_filesize` in php.ini).
2. Real MIME type from `finfo_file()` is in an allow-list.
3. Generate a random file name with your own extension.
4. Move with `move_uploaded_file($tmp, '/var/college-uploads/' . $safeName)`, a folder **outside the web root** (outside `htdocs`), and serve files through a PHP script that checks login.

> warn: Common mistake: trusting the extension or `$_FILES['doc']['type']`. Both come from the client. Check the real MIME type with `finfo_file()`, generate a random filename, and store uploads outside the web root.

> tip: If you must keep files inside `htdocs` for a lab, add a rule that stops PHP from running in that folder (for Apache, `php_flag engine off` in an `.htaccess` file in the uploads folder, where your host allows it).

?? Does the size check pass for 800_000 bytes? | Too large | OK marksheet.pdf* | Error | 800000 is less than 2000000.
?? What does UPLOAD_ERR_OK mean? | A virus was found | The upload succeeded* | Network error | It is error code 0.
?? Which $_FILES fields come from the client and cannot be trusted? | size and error | name and type* | tmp_name only | Use finfo to read the real type.

Q: What is $_FILES['doc']['tmp_name']?
A: The temporary path where PHP stored the uploaded file on the server. Your script must check it and move it with move_uploaded_file() to a permanent folder, or PHP deletes it when the request ends.
T: Uploads


---

## Mini project — login check sketch

Almost every final-year PHP project has a login page, and examiners read it closely for security mistakes. This mini project puts together prepared statements, `password_verify`, and sessions into one correct login flow.

## The flow

1. **Register:** hash the password with `password_hash`, insert with a prepared statement.
2. **Login:** fetch the row by email with a prepared statement.
3. **Verify:** `password_verify(typed, stored)`.
4. **Start session:** `session_regenerate_id(true)`, then store the user id.
5. **Protect pages:** each page checks the session.
6. **Logout:** clear and destroy the session.

| Mistake | Fix used here |
|---|---|
| SQL built with `$email` pasted in | `prepare('... WHERE email = ?')` |
| Plain-text passwords | `password_hash` / `password_verify` |
| "Wrong email" vs "wrong password" messages | One generic "Invalid email or password" |
| Same session id before and after login | `session_regenerate_id(true)` |
| Password kept in the session | Store only the user id |

The sample uses `sqlite::memory:` so it runs offline; with MySQL you change only the DSN, user and password.

## Short version

```php
<?php
session_start();
$pdo = new PDO('sqlite::memory:');
$pdo->exec('CREATE TABLE user (email TEXT, pass TEXT)');
$hash = password_hash('secret123', PASSWORD_DEFAULT);
$pdo->prepare('INSERT INTO user VALUES (?, ?)')->execute(['a@college.edu', $hash]);
$email = 'a@college.edu';
$pass = 'secret123';
$stmt = $pdo->prepare('SELECT pass FROM user WHERE email = ?');
$stmt->execute([$email]);
$row = $stmt->fetch(PDO::FETCH_ASSOC);
if ($row && password_verify($pass, $row['pass'])) {
    session_regenerate_id(true);
    $_SESSION['email'] = $email;
    echo "Welcome\n";
} else {
    echo "Denied\n";
}
```

```output
Welcome
```

## Full version with functions

```php
<?php
session_start();
$pdo = new PDO('sqlite::memory:', null, null, [
    PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
]);
$pdo->exec('CREATE TABLE user (id INTEGER PRIMARY KEY, email TEXT UNIQUE, name TEXT, pass TEXT)');

function register(PDO $pdo, string $email, string $name, string $password): void
{
    $stmt = $pdo->prepare('INSERT INTO user (email, name, pass) VALUES (?, ?, ?)');
    $stmt->execute([strtolower(trim($email)), $name, password_hash($password, PASSWORD_DEFAULT)]);
}

function login(PDO $pdo, string $email, string $password): bool
{
    $stmt = $pdo->prepare('SELECT id, name, pass FROM user WHERE email = ?');
    $stmt->execute([strtolower(trim($email))]);
    $user = $stmt->fetch();
    if (!$user || !password_verify($password, $user['pass'])) {
        return false;
    }
    session_regenerate_id(true);
    $_SESSION['user_id'] = (int) $user['id'];
    $_SESSION['name'] = $user['name'];
    return true;
}

register($pdo, 'priya@riverside.edu', 'Priya', 'Mess@2026');

$attempts = [
    ['priya@riverside.edu', 'wrongpass'],
    ['nobody@riverside.edu', 'Mess@2026'],
    [' Priya@Riverside.edu ', 'Mess@2026'],
];
$messages = [];
foreach ($attempts as [$e, $p]) {
    $messages[] = login($pdo, $e, $p) ? 'Welcome, ' . htmlspecialchars($_SESSION['name']) : 'Invalid email or password';
}
echo implode("\n", $messages) . "\n";
echo 'Session user id: ' . ($_SESSION['user_id'] ?? 'none') . "\n";
echo 'Password in session? ' . (isset($_SESSION['pass']) ? 'yes' : 'no') . "\n";
```

```output
Invalid email or password
Invalid email or password
Welcome, Priya
Session user id: 1
Password in session? no
```

Trace:

1. Wrong password: row found, `password_verify` fails.
2. Unknown email: no row, same message, so an attacker cannot learn which emails are registered.
3. Mixed case and spaces: `trim` and `strtolower` normalise the email, so Priya logs in.

The messages are collected first and echoed at the end, because `session_regenerate_id()` sends a new cookie header and must run before any output.

On Apache the protected page then starts with `session_start();` and redirects to `login.php` when `$_SESSION['user_id']` is not set.

> warn: Common mistake: `SELECT * FROM user WHERE email='$email' AND pass='$pass'`. It is open to SQL injection and implies plain-text passwords. Fetch by email with a placeholder, then call `password_verify` in PHP.

> tip: Limit repeated failures (for example, five wrong attempts locks the account for 15 minutes). Mention it in the viva as the next improvement.

?? Output for the correct password in the short version? | Denied | Welcome* | Error | The hash verifies and the session is set.
?? How does the email lookup avoid injection? | String concat SQL | A prepared ? placeholder* | Using GET only | The value is bound separately.
?? Why show the same message for wrong email and wrong password? | Less code | Attackers cannot tell which emails exist* | PHP requires it | It avoids account enumeration.

Q: What should you store in the session after login?
A: The user id (and perhaps a display name or role), never the password or its hash. Protected pages check isset($_SESSION['user_id']) and load anything else from the database.
T: Projects


---

## Practice — 10 PHP and MySQL drills

PHP practicals usually give two short programs and one database task, plus a viva. These ten drills cover exactly that range. Solve each in the `php` CLI or on XAMPP before you look at the solutions.

## How to practise

| Tool | Use it for |
|---|---|
| `php file.php` | Problems 1 to 5 and 9 (pure PHP) |
| PDO with `sqlite::memory:` | Problems 6 and 7 (database without a server) |
| XAMPP + MySQL | Same PDO code; change only the DSN, user and password |
| Paper | Problems 8 and 10 (viva answers) |

Difficulty: (E) easy, (M) medium, (H) harder.

## Problems

1. (E) Print the table of 7 from 1 to 10 using a `for` loop. Hint: `"7 x $i = " . (7 * $i)`.
2. (E) Write `grade(int $m): string` returning Distinction (75+), Pass (35 to 74) or Fail. Hint: test the highest band first.
3. (E) Associative array of three subjects and marks; print the average to 2 decimals. Hint: `array_sum`, `count`, `round`.
4. (M) Trim a typed email and check it is valid. Hint: `filter_var(..., FILTER_VALIDATE_EMAIL)`.
5. (E) Read `$_GET['page']` with default 1, as an int never below 1. Hint: `??` and `max`.
6. (M) PDO: create `fees(id, amount)`, insert two rows, print the sum. Hint: `SELECT SUM(amount)`.
7. (M) Prepared select of a student by roll, where the roll comes from a user variable. Hint: `?` placeholder.
8. (H) Explain SQL injection in two sentences.
9. (M) `password_hash` store and verify demo. Hint: `password_verify`.
10. (H) After login, which pages need `session_start()`, and what does each do with the session?

> warn: Common mistake in exams: writing `mysql_query()` or `mysql_connect()` from old notes. The `mysql_*` extension was removed in PHP 7. Use PDO (or mysqli) with prepared statements.

> tip: Write the expected output in a comment before running. If the real output differs, you have found exactly the line you misunderstood.

## Solutions

**1. Table of 7**

```php
<?php
for ($i = 1; $i <= 10; $i++) {
    echo "7 x $i = " . (7 * $i) . "\n";
}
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

**2. Grade function**

```php
<?php
function grade(int $m): string
{
    if ($m >= 75) {
        return 'Distinction';
    }
    return $m >= 35 ? 'Pass' : 'Fail';
}
echo grade(80) . ' ' . grade(35) . ' ' . grade(34) . "\n";
```

```output
Distinction Pass Fail
```

**3. Average of three subjects**

```php
<?php
$marks = ['Maths' => 72, 'Physics' => 65, 'C' => 88];
printf("Average: %.2f\n", array_sum($marks) / count($marks));
```

```output
Average: 75.00
```

(72 + 65 + 88) / 3 = 225 / 3 = 75.

**4. Trim and validate email**

```php
<?php
foreach (['  ravi@riverside.edu ', 'ravi.riverside.edu'] as $typed) {
    $email = trim($typed);
    echo $email . ': ' . (filter_var($email, FILTER_VALIDATE_EMAIL) !== false ? 'valid' : 'invalid') . "\n";
}
```

```output
ravi@riverside.edu: valid
ravi.riverside.edu: invalid
```

Checking only for `@` is weaker than `FILTER_VALIDATE_EMAIL`, which also checks the shape of the domain.

**5. Page number with a default**

```php
<?php
$_GET = ['page' => '-4'];
$page = max(1, (int) ($_GET['page'] ?? 1));
echo "Page $page\n";
unset($_GET['page']);
echo 'Page ' . max(1, (int) ($_GET['page'] ?? 1)) . "\n";
```

```output
Page 1
Page 1
```

`-4` is clamped to 1 by `max`; a missing value falls back to 1 through `??`.

**6. Fees table and sum** (SQLite in memory; the same PDO code runs on MySQL with a MySQL DSN)

```php
<?php
$pdo = new PDO('sqlite::memory:', null, null, [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]);
$pdo->exec('CREATE TABLE fees (id INTEGER PRIMARY KEY, amount INTEGER)');
$ins = $pdo->prepare('INSERT INTO fees (amount) VALUES (?)');
$ins->execute([45000]);
$ins->execute([18000]);
echo 'Total Rs ' . $pdo->query('SELECT SUM(amount) FROM fees')->fetchColumn() . "\n";
```

```output
Total Rs 63000
```

**7. Prepared select by roll**

```php
<?php
$pdo = new PDO('sqlite::memory:', null, null, [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]);
$pdo->exec("CREATE TABLE student (roll INTEGER PRIMARY KEY, name TEXT)");
$pdo->exec("INSERT INTO student VALUES (101, 'Meera'), (102, 'Arjun')");
$stmt = $pdo->prepare('SELECT name FROM student WHERE roll = ?');
foreach (['102', '102 OR 1=1'] as $userInput) {
    $stmt->execute([$userInput]);
    $name = $stmt->fetchColumn();
    echo $userInput . ' -> ' . ($name !== false ? htmlspecialchars($name) : 'not found') . "\n";
}
```

```output
102 -> Arjun
102 OR 1=1 -> not found
```

The attack string is compared as one value, so it matches nothing.

**8. SQL injection in two sentences.** SQL injection happens when user input is pasted into a query and changes its structure, for example turning a login check into a condition that is always true. Prepared statements prevent it by sending the SQL and the values separately, so input is always treated as data.

**9. Hash and verify**

```php
<?php
$stored = password_hash('Library#42', PASSWORD_DEFAULT);
echo (password_verify('Library#42', $stored) ? 'match' : 'no match') . ' ' . (password_verify('library#42', $stored) ? 'match' : 'no match') . "\n";
```

```output
match no match
```

Passwords are case-sensitive, so the lowercase attempt fails.

**10. Pages that need session_start().** Every page that reads or writes `$_SESSION` must call it first, before any output. Three typical pages: `login.php` starts the session, calls `session_regenerate_id(true)` and stores the user id after `password_verify` succeeds; `dashboard.php` (and every protected page) starts the session and redirects to the login page if the user id is missing; `logout.php` starts the session, clears `$_SESSION` and calls `session_destroy()`.

?? Last line printed by solution 1? | 7 x 5 = 35 | 7 x 10 = 70* | 70 alone | The loop now runs to 10.
?? Why use PDO for MySQL on XAMPP? | Faster than HTML | Same API as the SQLite practice, plus prepared statements* | PHP requires it | Only the DSN changes between databases.
?? In solution 7, why does 102 OR 1=1 find nothing? | SQLite bug | It is bound as one value, not SQL* | The roll is wrong | Prepared statements keep input as data.

Q: Are normal forms still asked alongside PHP database projects?
A: Yes. You are expected to design tables without repeating groups (first normal form) and without duplicated facts, such as storing the course fee once in a course table instead of on every student row. PHP then reads the normalised tables through SQL joins.
T: Practice


# TAB 8 — C# and .NET (`dotnet`)

**C# fundamentals, LINQ, and ASP.NET Core APIs — for campus and service-company stacks**

## Module map

### Part 1: Start here

- Start here — C# and .NET — `dn-start-here` (`010-start-here.md`)
- Hello World and project layout — `dn-hello` (`020-hello.md`)

### Part 2: C# language

- Types, var and strings — `dn-types` (`030-types.md`)
- if, switch and loops — `dn-control` (`040-control.md`)
- Methods and parameters — `dn-methods` (`050-methods.md`)
- Classes and properties — `dn-classes` (`060-classes.md`)
- List, Dictionary and foreach — `dn-collections` (`070-collections.md`)
- LINQ basics — `dn-linq` (`080-linq.md`)

### Part 3: OOP and web

- Inheritance and override — `dn-inheritance` (`090-inheritance.md`)
- Interfaces and dependency hints — `dn-interfaces` (`100-interfaces.md`)
- async and await — `dn-async` (`110-async.md`)
- What is ASP.NET Core? — `dn-aspnet-intro` (`120-aspnet-intro.md`)
- Minimal API — route handlers — `dn-minimal-api` (`130-minimal-api.md`)
- Route parameters — `dn-routing` (`140-routing.md`)
- Dependency injection — `dn-di` (`150-di.md`)
- EF Core — data in code — `dn-efcore` (`160-efcore.md`)
- Mini project — fee JSON shape — `dn-mini-api` (`170-mini-api.md`)

### Part 4: Production topics

- Middleware pipeline — `dn-middleware` (`180-middleware.md`)
- Configuration and appsettings — `dn-config` (`190-config.md`)
- Authentication overview — `dn-auth` (`200-auth.md`)
- Unit tests with xUnit — `dn-testing` (`210-testing.md`)
- Razor Pages and MVC (overview) — `dn-razor` (`220-razor.md`)
- Mini project — health check endpoint logic — `dn-mini-web` (`230-mini-web.md`)
- Practice — 10 C# and .NET drills — `dn-practice-problems` (`240-practice.md`)

## Lessons


---

## Start here — C# and .NET

Many campus placement tests and internship projects ask for a small backend: a fee API, a marks portal, a hostel booking form. **C#** with **ASP.NET Core** is a common choice for that work, and the free tools run on Windows, Mac and Linux.

**C#** is a typed, object-oriented language. **.NET** is the platform it runs on. This course uses **C# 12** on **.NET 8**. .NET 8 was a long-term support release, but its support ended in November 2026; for new projects install the current LTS, .NET 10, which runs every sample here unchanged.

## What .NET gives you

| Part | What it is | Student example |
|---|---|---|
| SDK | Compiler + `dotnet` command-line tool | `dotnet new`, `dotnet run` |
| Runtime (CLR) | Runs compiled code, manages memory | Garbage collector frees objects |
| Base class library | Ready-made types | `List<T>`, `Console`, `HttpClient` |
| ASP.NET Core | Web framework | A `/fees` API for your college project |

## Install and first run

| Step | Command |
|---|---|
| Check SDK | `dotnet --version` (should print 8.x or later) |
| New console app | `dotnet new console -o Demo` |
| Run it | `dotnet run --project Demo` |
| New web app | `dotnet new web -o FeeApi` |

Download the SDK from the official .NET download page, then use VS Code with the C# extension or any editor you like.

## Your first program

```csharp
string college = "Greenfield College";
int seats = 60;
Console.WriteLine($"Welcome to C# at {college}");
Console.WriteLine($"Lab seats: {seats}");
```

```output
Welcome to C# at Greenfield College
Lab seats: 60
```

Notice there is no `class Program` and no `Main`. These are **top-level statements**: the compiler wraps them in a hidden `Main` for you. Most samples in this course use them.

## How this course runs

1. Part 1–2: C# language (types, loops, methods, classes, collections, LINQ).
2. Part 3: OOP, async and your first web APIs.
3. Part 4: middleware, configuration, security, testing.

Every sample with an output block was compiled and run with the .NET 8 SDK. Web samples start a real server on your machine and call it with `HttpClient`.

> warn: Common mistake: installing only the **runtime** and not the **SDK**. Without the SDK, `dotnet new` and `dotnet build` do not exist. Check with `dotnet --list-sdks`.

> tip: Viva tip: say ".NET is the platform, C# is one language on it". F# and VB.NET also run on .NET.

?? .NET is? | A web browser | A runtime plus libraries and tools for C#* | Only a database | It has the CLR, the base class library and the SDK.
?? What does `dotnet new console -o Demo` create? | A website | A console project in a Demo folder* | A database | It uses the console template.
?? Top-level statements mean? | No code runs | The compiler generates Main for you* | Only one line allowed | Program.cs can start directly with statements.

Q: C# vs Java in one line?
A: Both are typed object-oriented languages that compile to bytecode run by a managed runtime with garbage collection; C# runs on .NET and has extras like properties, LINQ and async/await built into the language.
T: Start here


---

## Hello World and project layout

In a lab exam you are often handed an empty folder and asked to "create and run a project". Knowing what each file does saves you from panicking when the build fails.

## What `dotnet new console` creates

| File / folder | Purpose |
|---|---|
| `Program.cs` | Your code |
| `Demo.csproj` | Project file: target framework, packages, settings |
| `obj/` | Temporary build files (do not edit, do not submit) |
| `bin/` | Compiled output after `dotnet build` |

A typical `.csproj` for this course looks like this:

```xml
<Project Sdk="Microsoft.NET.Sdk">
  <PropertyGroup>
    <OutputType>Exe</OutputType>
    <TargetFramework>net8.0</TargetFramework>
    <ImplicitUsings>enable</ImplicitUsings>
    <Nullable>enable</Nullable>
  </PropertyGroup>
</Project>
```

`ImplicitUsings` adds common namespaces (`System`, `System.Linq`, `System.Collections.Generic` and more) to every file, so `Console` works without writing `using System;`.

## Hello World

```csharp
Console.WriteLine("Hello from C#");
Console.Write("Roll: ");
Console.WriteLine(101);
```

```output
Hello from C#
Roll: 101
```

`WriteLine` prints and moves to a new line. `Write` prints and stays on the same line.

## What `dotnet run` does, step by step

1. Restores packages listed in the `.csproj` (none yet).
2. Compiles C# into **IL** (intermediate language) inside a `.dll` in `bin/`.
3. Starts the runtime, which **JIT-compiles** the IL to machine code and runs it.

## The classic form with Main

Older textbooks write the full class. It still works and prints the same thing:

```csharp
namespace Demo;

internal static class Program
{
    static void Main(string[] args)
    {
        string college = args.Length > 0 ? args[0] : "Greenfield";
        Console.WriteLine("Hello from Main");
        Console.WriteLine($"College: {college}");
    }
}
```

```output
Hello from Main
College: Greenfield
```

`args` holds command-line arguments as strings. With no name given, the program uses "Greenfield"; `dotnet run -- Sunrise` prints `College: Sunrise`.

> warn: Common mistake: zipping `bin/` and `obj/` with your assignment. They are huge and rebuilt anyway. Submit `Program.cs` and the `.csproj`.

> note: Viva note: C# compiles to IL, not directly to machine code. The JIT compiler turns IL into native code at run time.

?? WriteLine prints? | To a file | To standard output, then a new line* | To SQL | Console output for the terminal.
?? Which file sets the target framework? | Program.cs | The .csproj file* | bin/Demo.dll | TargetFramework lives in the project file.
?? What does `dotnet run -- 2024` put in args? | Nothing | The string "2024"* | The number 2024 as int | Arguments after -- reach Main as strings.

Q: What is a .csproj file?
A: An MSBuild project file that lists the target framework, NuGet package references and build options. It is similar to package.json in Node or pom.xml in Java.
T: Basics


---

## Types, var and strings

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


---

## if, switch and loops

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


---

## Methods and parameters

When your lab program grows past 40 lines, the examiner wants to see methods: one job per method, a clear name, and parameters instead of copy-pasted code. Viva questions on `ref` and `out` are also very common.

## Parameter kinds

| Kind | Syntax | What happens |
|---|---|---|
| Value (default) | `int price` | Method gets a copy |
| Optional | `int rate = 5` | Caller may skip it |
| Named argument | `Gst(1000, rate: 18)` | Caller names the parameter |
| `ref` | `ref int x` | Method works on the caller's variable; must be assigned before the call |
| `out` | `out int x` | Method must assign it before returning |
| `params` | `params int[] marks` | Caller passes any number of values |

## Default parameters and expression bodies

```csharp
internal static class Program
{
    static int Gst(int price, int rate = 5) => price * rate / 100;

    static void Main()
    {
        Console.WriteLine($"{Gst(1000)} {Gst(1000, 18)} {Gst(rate: 12, price: 500)}");
    }
}
```

```output
50 180 60
```

`=>` makes a one-line **expression-bodied** method. `static` means you call it on the type, not on an object.

## ref, out and params

```csharp
internal static class Program
{
    static void AddBonus(ref int marks) => marks += 5;

    static bool TryParseRoll(string text, out int roll)
    {
        return int.TryParse(text, out roll) && roll > 0;
    }

    static int Total(params int[] marks)
    {
        int sum = 0;
        foreach (int m in marks) sum += m;
        return sum;
    }

    static void Main()
    {
        int maths = 70;
        AddBonus(ref maths);
        Console.WriteLine($"After bonus: {maths}");

        Console.WriteLine(TryParseRoll("101", out int r) ? $"Roll {r}" : "Bad roll");
        Console.WriteLine(TryParseRoll("abc", out _) ? "ok" : "Bad roll");

        Console.WriteLine($"Total: {Total(70, 65, 88)}");
    }
}
```

```output
After bonus: 75
Roll 101
Bad roll
Total: 223
```

How it works:

1. `AddBonus(ref maths)` changes `maths` itself, so 70 becomes 75.
2. `TryParseRoll` returns `bool` for success and hands the number back through `out`. This "Try" pattern is everywhere in .NET (`int.TryParse`, `Dictionary.TryGetValue`).
3. `out _` discards a value you do not need.
4. `params` lets you call `Total(70, 65, 88)` without building an array yourself.

## Overloading

Two methods may share a name if their parameter lists differ: `Area(int side)` and `Area(int l, int w)`. The compiler picks one by the arguments.

> warn: Common mistake: forgetting `ref` at the call site. `AddBonus(maths)` does not compile when the parameter is `ref int`; C# makes you write `ref` on both sides so the change is visible.

> note: Viva note: a return type alone cannot overload methods. `int Fee()` and `double Fee()` together is a compile error.

?? First Gst value? | 180 | 50* | 5 | The default rate is 5 percent of 1000.
?? static method means? | Cannot run | Called on the type, without an object* | Abstract only | It belongs to the type, not an instance.
?? Which parameter must the method assign before returning? | ref | out* | params | out exists to send a value back.

Q: out vs ref parameters?
A: Both pass the caller's variable by reference. ref requires the variable to be assigned before the call and the method may read it; out does not need an initial value but the method must assign it before returning.
T: Methods


---

## Classes and properties

Every project review asks "show me your model classes". In C#, a good class keeps fields private and exposes **properties**, so you can add validation later without changing the code that uses it.

## Building blocks of a class

| Member | Example | Purpose |
|---|---|---|
| Auto-property | `public string Name { get; set; }` | Data with a hidden backing field |
| Read-only property | `public int Roll { get; }` | Set once in the constructor |
| Init-only property | `public string Branch { get; init; }` | Set only during creation |
| Computed property | `public bool Passed => Marks >= 35;` | Calculated on each read |
| Constructor | `public Student(int roll)` | Required values at creation |
| Method | `public string Card()` | Behaviour |

## Object initializer

```csharp
class Student
{
    public string Name { get; set; } = "";
    public int Marks { get; set; }
}

internal static class Program
{
    static void Main()
    {
        var s = new Student { Name = "Ravi", Marks = 78 };
        Console.WriteLine($"{s.Name} {s.Marks}");
    }
}
```

```output
Ravi 78
```

The `{ Name = ..., Marks = ... }` part is an **object initializer**: it runs after the constructor and sets properties.

## Validation, constructor and computed property

```csharp
class HostelStudent
{
    private int _marks;

    public HostelStudent(int roll, string name)
    {
        Roll = roll;
        Name = name;
    }

    public int Roll { get; }
    public string Name { get; }

    public int Marks
    {
        get => _marks;
        set => _marks = value is >= 0 and <= 100
            ? value
            : throw new ArgumentOutOfRangeException(nameof(value));
    }

    public bool Passed => Marks >= 35;
}

internal static class Program
{
    static void Main()
    {
        var h = new HostelStudent(204, "Meera") { Marks = 81 };
        Console.WriteLine($"{h.Roll} {h.Name} passed: {h.Passed}");
        try
        {
            h.Marks = 140;
        }
        catch (ArgumentOutOfRangeException)
        {
            Console.WriteLine("Rejected 140, marks still " + h.Marks);
        }
    }
}
```

```output
204 Meera passed: True
Rejected 140, marks still 81
```

`Roll` has only `get`, so after the constructor nobody can change it. The `Marks` setter guards the 0–100 rule in one place.

## class vs struct vs record

| | `class` | `struct` | `record` |
|---|---|---|---|
| Kind | Reference type | Value type | Reference type (or `record struct`) |
| Copy `b = a` | Both point to one object | Copies all fields | Both point to one object |
| `==` compares | Reference | Fields (if you define `==`) | All property values |
| Typical use | Entities with behaviour | Small data like a point | Immutable data like a DTO |

> warn: Common mistake: making every field `public`. Anyone can then set `Marks = -5`. Use a property and validate in `set`.

> note: Viva note: a struct is a value type copied by value. It is stored inline: on the stack when it is a local variable, and inside the object or array on the heap when it is a field or element.

?? Marks printed? | Ravi | 78* | 0 | The initializer set Marks to 78.
?? `public int Marks { get; set; }` is? | A field | An auto-property* | An event | The compiler generates a hidden backing field.
?? A property with only `get` and set in the constructor is? | Writable anywhere | Read-only after construction* | A static field | No setter means it cannot be reassigned later.

Q: struct vs class?
A: A struct is a value type: assignment copies all its fields and it lives inline wherever it is stored. A class is a reference type: assignment copies only the reference, so two variables share one object. Use class for most entities and struct for small, immutable values.
T: OOP


---

## List, Dictionary and foreach

A class of 60 students, the canteen menu with prices, a set of roll numbers who paid the fee: real programs work with groups of values. Choosing the right collection decides whether a lookup is instant or slow.

## Collections you will use most

| Type | Shape | Lookup by | Example |
|---|---|---|---|
| `T[]` (array) | Fixed size | Index | `int[] marks = new int[5];` |
| `List<T>` | Growable array | Index | Fees added one by one |
| `Dictionary<K,V>` | Key → value | Key (fast) | Item name → price |
| `HashSet<T>` | Unique items | Contains (fast) | Roll numbers who paid |
| `Queue<T>` | First in, first out | Front | Canteen token line |
| `Stack<T>` | Last in, first out | Top | Undo history |

`T` is a **type parameter**: `List<int>` holds ints, `List<string>` holds strings. These are **generics**, checked at compile time.

## List and foreach

```csharp
var fees = new List<int> { 12000, 1500 };
fees.Add(500);
var sum = 0;
foreach (var f in fees) sum += f;
Console.WriteLine(sum);
```

```output
14000
```

## Dictionary, TryGetValue and HashSet

```csharp
var menu = new Dictionary<string, int>
{
    ["Masala Dosa"] = 60,
    ["Tea"] = 15,
};
menu["Samosa"] = 20;

string[] order = { "Tea", "Samosa", "Tea", "Pizza" };
int bill = 0;
foreach (var item in order)
{
    if (menu.TryGetValue(item, out int price))
        bill += price;
    else
        Console.WriteLine($"{item} not on menu");
}
Console.WriteLine($"Bill: Rs {bill}");

var paid = new HashSet<int> { 101, 102 };
Console.WriteLine(paid.Add(101) ? "added" : "101 already paid");
Console.WriteLine($"Items on menu: {menu.Count}");
```

```output
Pizza not on menu
Bill: Rs 50
101 already paid
Items on menu: 3
```

Step by step:

1. `menu["Samosa"] = 20` adds a new key (or replaces the value if the key exists).
2. `TryGetValue` returns `false` for "Pizza" instead of crashing.
3. Tea + Samosa + Tea = 15 + 20 + 15 = 50.
4. `HashSet.Add` returns `false` when the value is already there.

## Why the choice matters

Finding a roll number in a `List` of 10,000 items checks items one by one. A `Dictionary` or `HashSet` uses hashing and usually finds it in one step.

> warn: Common mistake: `menu["Pizza"]` when the key is missing throws `KeyNotFoundException`. Use `TryGetValue` (or `ContainsKey`) when the key may not exist.

> tip: Exam tip: you cannot `Add` or `Remove` items of a `List` inside a `foreach` over that same list; it throws `InvalidOperationException`. Loop over a copy (`ToList()`) or use a `for` loop going backwards.

?? Sum of the fees list? | 12000 | 14000* | 500 | 12000 + 1500 + 500.
?? In `List<T>`, T is? | A type parameter* | Text | A thread | It is the generic element type.
?? Best collection for "item name to price"? | List<int> | Dictionary<string, int>* | Stack<int> | A dictionary maps a key to a value.

Q: What is IEnumerable<T> for?
A: It is the common interface for anything you can loop over with foreach. Arrays, List, Dictionary and HashSet all implement it, which is why LINQ methods like Where and Select work on all of them.
T: Collections


---

## LINQ basics

"Count students who passed", "list toppers in order", "average marks per section": these are one-line answers in C# with **LINQ** (Language Integrated Query). Interviewers love it because it shows you can think in data, not just loops.

## The core operators

| Operator | Does | SQL cousin |
|---|---|---|
| `Where(x => ...)` | Keep matching items | `WHERE` |
| `Select(x => ...)` | Transform each item | `SELECT` columns |
| `OrderBy` / `OrderByDescending` | Sort | `ORDER BY` |
| `Count`, `Sum`, `Average`, `Max` | Aggregate | `COUNT`, `SUM`, `AVG` |
| `First` / `FirstOrDefault` | One item | `LIMIT 1` |
| `GroupBy` | Buckets by key | `GROUP BY` |
| `Take(n)` | First n items | `LIMIT n` |

`m => m >= 35` is a **lambda**: a small unnamed function. Here it takes a mark and returns `true` or `false`.

## Count the passes

```csharp
var marks = new[] { 40, 28, 72 };
var pass = marks.Where(m => m >= 35).Count();
Console.WriteLine(pass);
```

```output
2
```

## A small marks report

```csharp
var students = new[]
{
    new { Name = "Anita", Section = "A", Marks = 88 },
    new { Name = "Ravi", Section = "B", Marks = 31 },
    new { Name = "Meera", Section = "A", Marks = 74 },
    new { Name = "Karan", Section = "B", Marks = 91 },
};

var toppers = students
    .Where(s => s.Marks >= 35)
    .OrderByDescending(s => s.Marks)
    .Take(2)
    .Select(s => s.Name);
Console.WriteLine("Top 2: " + string.Join(", ", toppers));

foreach (var g in students.GroupBy(s => s.Section).OrderBy(g => g.Key))
    Console.WriteLine($"Section {g.Key}: avg {g.Average(s => s.Marks)}");

var query = from s in students
            where s.Marks < 35
            select s.Name;
Console.WriteLine("Needs support: " + string.Join(", ", query));
```

```output
Top 2: Karan, Anita
Section A: avg 81
Section B: avg 61
Needs support: Ravi
```

Section A: (88 + 74) / 2 = 81. Section B: (31 + 91) / 2 = 61. The last query uses **query syntax** (`from ... where ... select`), which compiles to the same `Where`/`Select` calls.

## Deferred execution, step by step

1. `students.Where(...)` builds a recipe; nothing is filtered yet.
2. Enumerating (`foreach`, `string.Join`, `ToList()`, `Count()`) runs the recipe.
3. If you enumerate twice, it runs twice. Call `ToList()` once if you will reuse the result.

> warn: Common mistake: `First()` on an empty result throws `InvalidOperationException`. Use `FirstOrDefault()` and check for `null` (or the default value) when nothing may match.

> note: With EF Core, the same LINQ on a `DbSet` is translated into SQL and runs in the database, so only matching rows come back.

?? Pass count for 40, 28, 72? | 3 | 2* | 1 | 40 and 72 are at least 35.
?? Where does? | Sorts | Filters* | Maps | It keeps the elements that match the lambda.
?? When does a LINQ query on a list actually run? | When it is declared | When it is enumerated* | Never | Building the query is deferred until foreach, ToList or an aggregate.

Q: Deferred execution in LINQ?
A: A query like Where or Select only describes the work. It runs when you enumerate it with foreach, ToList, Count and similar. Re-enumerating runs it again, so materialise with ToList when you need the result more than once.
T: LINQ


---

## Inheritance and override

"Explain runtime polymorphism with an example" is a standard viva question. In C# the answer needs three keywords used correctly: `virtual`, `override` and `abstract`. Getting `new` vs `override` wrong is a classic trap.

## Keywords at a glance

| Keyword | On | Meaning |
|---|---|---|
| `: Person` | class | Inherit from `Person` (one base class only) |
| `virtual` | base method | Subclasses **may** override |
| `abstract` | base method / class | Subclasses **must** override; no objects of the class |
| `override` | derived method | Replace the base version at run time |
| `base.Method()` | derived method | Call the parent's version |
| `sealed` | class / override | Stop further inheritance or overriding |
| `new` | derived method | Hide, not override (no polymorphism) |

## Virtual dispatch

```csharp
class Person { public virtual string Role() => "Guest"; }
class Student : Person { public override string Role() => "Student"; }

internal static class Program
{
    static void Main()
    {
        Person p = new Student();
        Console.WriteLine(p.Role());
    }
}
```

```output
Student
```

The variable type is `Person`, but the object is a `Student`. Because `Role` is `virtual`, the runtime calls the `Student` version.

## Abstract base, constructors and base calls

```csharp
abstract class Ticket
{
    protected Ticket(string from, string to)
    {
        From = from;
        To = to;
    }

    public string From { get; }
    public string To { get; }
    public abstract int Fare();
    public virtual string Describe() => $"{From}-{To} Rs {Fare()}";
}

class SleeperTicket : Ticket
{
    public SleeperTicket(string from, string to) : base(from, to) { }
    public override int Fare() => 450;
}

sealed class AcTicket : Ticket
{
    public AcTicket(string from, string to) : base(from, to) { }
    public override int Fare() => 1150;
    public override string Describe() => base.Describe() + " (AC, bedding included)";
}

internal static class Program
{
    static void Main()
    {
        Ticket[] tickets =
        {
            new SleeperTicket("Pune", "Nagpur"),
            new AcTicket("Pune", "Nagpur"),
        };
        int total = 0;
        foreach (Ticket t in tickets)
        {
            Console.WriteLine(t.Describe());
            total += t.Fare();
        }
        Console.WriteLine($"Total: Rs {total}");
    }
}
```

```output
Pune-Nagpur Rs 450
Pune-Nagpur Rs 1150 (AC, bedding included)
Total: Rs 1600
```

How it works:

1. `new Ticket(...)` is impossible because `Ticket` is `abstract`.
2. `: base(from, to)` passes values up to the parent constructor.
3. `AcTicket.Describe` reuses the parent text with `base.Describe()` and adds to it.
4. `sealed` on `AcTicket` means no class can inherit from it.

> warn: Common mistake: writing `new` (or nothing) instead of `override` in the child. The method then only **hides** the base one, so `Person p = new Student(); p.Role()` still calls the base version. The compiler gives warning CS0114 when you hide a virtual method without `override` or `new` (CS0108 for a non-virtual one).

> tip: Exam tip: C# allows one base class but many interfaces: `class Topper : Student, IRankable, IExportable`.

?? Printed role? | Guest | Student* | Error | Virtual dispatch uses the real object type.
?? override requires? | A virtual or abstract base method* | static | Any method | The base must allow overriding.
?? Can you write `new Ticket("A", "B")` for an abstract Ticket? | Yes | No, it is a compile error* | Only in Main | Abstract classes cannot be instantiated.

Q: What does a sealed class mean?
A: A sealed class cannot be used as a base class. You use it when a subclass would break the design or security of the class; string is a sealed class in .NET.
T: OOP


---

## Interfaces and dependency hints

ASP.NET Core is built around interfaces: you ask for an `ILogger`, an `IConfiguration`, your own `IFeeCalc`, and the framework hands you an object. Understanding interfaces now makes dependency injection (two lessons ahead) easy.

## What an interface is

An **interface** is a contract: a list of members a class promises to provide. Classes **implement** it with `: IName`.

| | Interface | Abstract class |
|---|---|---|
| How many per class | Many | One |
| Instance fields | Not allowed | Allowed |
| Constructors | No | Yes |
| Method bodies | Allowed as default implementations (C# 8+) | Allowed |
| Typical use | Capability or service contract | Shared base with common state |

Since C# 8, an interface method may have a **default implementation**. Classes that do not provide their own version get the default.

## Programming to an interface

```csharp
interface IFeeCalc { int Total(int baseFee); }
class StandardFee : IFeeCalc { public int Total(int b) => b + 500; }

internal static class Program
{
    static void Main()
    {
        IFeeCalc calc = new StandardFee();
        Console.WriteLine(calc.Total(12000));
    }
}
```

```output
12500
```

## Swapping implementations and a default method

```csharp
interface IFeeCalc
{
    int Total(int baseFee);
    string Receipt(int baseFee) => $"Pay Rs {Total(baseFee)}";
}

class StandardFee : IFeeCalc
{
    public int Total(int b) => b + 500;
}

class ScholarshipFee : IFeeCalc
{
    public int Total(int b) => b / 2;
    public string Receipt(int b) => $"Scholarship! Pay Rs {Total(b)}";
}

class FeeDesk
{
    private readonly IFeeCalc _calc;
    public FeeDesk(IFeeCalc calc) => _calc = calc;
    public string Serve(int baseFee) => _calc.Receipt(baseFee);
}

internal static class Program
{
    static void Main()
    {
        Console.WriteLine(new FeeDesk(new StandardFee()).Serve(12000));
        Console.WriteLine(new FeeDesk(new ScholarshipFee()).Serve(12000));
        IFeeCalc[] all = { new StandardFee(), new ScholarshipFee() };
        Console.WriteLine(all.Sum(c => c.Total(10000)));
    }
}
```

```output
Pay Rs 12500
Scholarship! Pay Rs 6000
15500
```

Step by step:

1. `FeeDesk` only knows `IFeeCalc`. It never mentions `StandardFee`.
2. `StandardFee` does not write `Receipt`, so it gets the default body.
3. `ScholarshipFee` provides its own `Receipt`, which is used instead.
4. 10000 + 500 = 10500 and 10000 / 2 = 5000, so the sum is 15500.

Because `FeeDesk` depends on the interface, a test can pass in a fake calculator with fixed numbers.

> warn: Common mistake: calling a default interface method through the class type. `new StandardFee().Receipt(100)` does not compile, because the default body belongs to the interface. Call it through an `IFeeCalc` variable.

> tip: Viva tip: name interfaces with a capital `I` (`IFeeCalc`, `IExport`). It is the .NET convention and examiners notice it.

?? Output of calc.Total(12000)? | 12000 | 12500* | 500 | Base fee plus the 500 lab fee.
?? Since C# 8, an interface can contain? | Instance fields | Default method implementations* | Constructors | Default bodies are allowed; fields and constructors are not.
?? How many interfaces can one class implement? | Only one | Many* | None | Single base class, multiple interfaces.

Q: Why register an interface, not a class, with dependency injection?
A: Consumers depend on the abstraction only, so the container can inject any implementation: the real one in production and a fake one in tests. Changing the implementation then needs only one line in Program.cs.
T: OOP


---

## async and await

A web server handles hundreds of requests at once. If each request blocks a thread while it waits for the database, the server runs out of threads and slows down. `async` and `await` let a thread do other work while it waits.

**async Task** methods **await** slow work (database, HTTP, files) without blocking threads. In ASP.NET Core, actions that do I/O should use this pattern; an action that only adds two numbers can stay synchronous.

## Return types

| Method returns | Write | Caller gets |
|---|---|---|
| Nothing | `async Task` | Something to `await` |
| A value | `async Task<int>` | The `int` after `await` |
| Event handler only | `async void` | Nothing to await (avoid elsewhere) |

## First example

```csharp
internal static class Program
{
    static async Task<int> DelayDouble(int x)
    {
        await Task.Delay(10);
        return x * 2;
    }

    static async Task Main()
    {
        var n = await DelayDouble(21);
        Console.WriteLine(n);
    }
}
```

```output
42
```

`Task.Delay` stands in for a network wait here; real code awaits `HttpClient`, EF Core or file calls.

## Running work in parallel

```csharp
using System.Diagnostics;

internal static class Program
{
    static async Task<int> FetchMarks(string subject, int ms, int marks)
    {
        await Task.Delay(ms);
        return marks;
    }

    static async Task Main()
    {
        var sw = Stopwatch.StartNew();
        Task<int> maths = FetchMarks("Maths", 300, 82);
        Task<int> physics = FetchMarks("Physics", 300, 74);
        int[] both = await Task.WhenAll(maths, physics);
        sw.Stop();

        Console.WriteLine($"Total: {both.Sum()}");
        Console.WriteLine($"Finished in under 550 ms: {sw.ElapsedMilliseconds < 550}");
    }
}
```

```output
Total: 156
Finished in under 550 ms: True
```

What happens, step by step:

1. Calling `FetchMarks` starts the work and returns a `Task` straight away.
2. Both tasks wait at the same time, not one after the other.
3. `Task.WhenAll` finishes when both are done, so the total time is about 300 ms, not 600 ms.
4. Awaiting the first call before even starting the second would take about 600 ms.

## What await really does

At `await`, if the task is not finished, the method returns to its caller and the thread is free. When the task completes, the rest of the method continues (often on a different thread pool thread in ASP.NET Core).

> warn: Common mistake: calling `.Result` or `.Wait()` on a task. In ASP.NET Core this blocks a thread pool thread and can starve the thread pool under load; in classic ASP.NET and UI apps it can even deadlock. Use `await` all the way up.

> tip: Exam tip: name async methods with an `Async` suffix (`GetFeesAsync`). It is the .NET convention and tells the caller to await.

?? Result after await DelayDouble(21)? | 21 | 42* | 10 | It doubles the value after the delay.
?? An async method that returns a value has type? | void | Task<T>* | int | The caller awaits it to get the value.
?? Two 300 ms tasks awaited with Task.WhenAll take about? | 600 ms | 300 ms* | 0 ms | They wait at the same time.

Q: What is ConfigureAwait(false)?
A: It tells await not to resume on the captured synchronization context. Library code uses it to avoid deadlocks in UI or classic ASP.NET apps. ASP.NET Core has no synchronization context, so it matters much less in app code there.
T: Async


---

## What is ASP.NET Core?

A college fee portal, a hostel complaint app, a placement cell API for a mobile app: all of them need a server that answers HTTP requests. **ASP.NET Core** is the .NET framework for that, and it runs on Windows, Mac and Linux.

## Pieces you will meet

| Piece | Role | Lesson |
|---|---|---|
| Kestrel | The built-in web server that listens on a port | This one |
| `WebApplication` | Builds and runs your app | This one |
| Minimal APIs | Map a URL to a C# function | Minimal API, Routing |
| Dependency injection | Hands services to your code | DI |
| Middleware | Steps every request passes through | Middleware |
| Configuration | Settings from JSON, env vars | Config |
| EF Core | ORM for databases | EF Core |

## Project templates

| Command | Gives you |
|---|---|
| `dotnet new web -o FeeApi` | Empty minimal web app |
| `dotnet new webapi -o FeeApi` | API starter with OpenAPI/Swagger |
| `dotnet new razor -o Portal` | Razor Pages (HTML from the server) |
| `dotnet new mvc -o Portal` | Model-View-Controller app |

## A real server in one file

This sample is a complete web app. It starts Kestrel on a free local port, calls itself once with `HttpClient`, prints the answer and shuts down. That way the output is the same every time. In your own project you would call `app.Run()` and open the URL in a browser instead.

```csharp
var builder = WebApplication.CreateBuilder(args);
builder.WebHost.UseUrls("http://127.0.0.1:0");
builder.Logging.ClearProviders();
var app = builder.Build();

app.MapGet("/", () => "Welcome to Greenfield College API");

await app.StartAsync();
using var http = new HttpClient { BaseAddress = new Uri(app.Urls.First()) };
var response = await http.GetAsync("/");
Console.WriteLine($"Status: {(int)response.StatusCode}");
Console.WriteLine(await response.Content.ReadAsStringAsync());
await app.StopAsync();
```

```output
Status: 200
Welcome to Greenfield College API
```

## What happens on each request, step by step

1. Kestrel accepts the TCP connection and parses the HTTP request.
2. The request goes through the **middleware pipeline** (logging, errors, auth, routing).
3. Routing matches `GET /` to your lambda.
4. Your return value (a string here) becomes the response body with status 200.

Port `0` asks the operating system for any free port; `app.Urls` then holds the real address. `ClearProviders()` only stops log lines from mixing into our printed output.

> warn: Common mistake: thinking ASP.NET Core needs Windows and IIS. It runs on Kestrel on any OS. IIS or Nginx can sit in front as a reverse proxy, but they are optional.

> note: Viva note: ASP.NET Core (2016 onwards) replaced the Windows-only ASP.NET on .NET Framework. New projects should target a supported release, currently .NET 10 (LTS).

?? Kestrel is? | A database | The built-in web server* | A CSS library | It listens on a port and handles HTTP.
?? Which template gives an empty minimal web app? | dotnet new console | dotnet new web* | dotnet new classlib | web is the empty ASP.NET Core template.
?? Status code for the successful GET / in the sample? | 404 | 200* | 500 | A string result is returned as 200 OK.

Q: ASP.NET Core vs ASP.NET on .NET Framework?
A: ASP.NET Core is cross-platform, open source, faster and built around middleware and dependency injection. The older ASP.NET runs only on Windows with .NET Framework and gets only maintenance fixes; new work uses ASP.NET Core on a supported .NET release (currently .NET 10 LTS).
T: Web


---

## Minimal API — route handlers

For a project viva you may be asked to "add an endpoint that returns the fee list and one that adds a student". With **minimal APIs** that is a few lines each: map an HTTP verb and a URL to a C# function.

## Mapping verbs to handlers

| Method | Verb | Typical use | Common success code |
|---|---|---|---|
| `app.MapGet` | GET | Read data | 200 OK |
| `app.MapPost` | POST | Create | 201 Created |
| `app.MapPut` | PUT | Replace / update | 200 or 204 |
| `app.MapDelete` | DELETE | Remove | 204 No Content |

What the handler returns decides the response:

| Handler returns | Response |
|---|---|
| `string` | `text/plain`, 200 |
| Any object or list | JSON, 200 |
| `Results.Created(url, obj)` | 201 + `Location` header + JSON |
| `Results.NotFound()` | 404 |

## A small fee API you can run

This complete app starts a local server, calls its own endpoints with `HttpClient`, prints what came back and stops.

```csharp
using System.Net.Http.Json;

var builder = WebApplication.CreateBuilder(args);
builder.WebHost.UseUrls("http://127.0.0.1:0");
builder.Logging.ClearProviders();
var app = builder.Build();

var students = new List<Student> { new(101, "Anita", 45000) };

app.MapGet("/fee", () => "Rs 45000");
app.MapGet("/students", () => students);
app.MapPost("/students", (Student s) =>
{
    students.Add(s);
    return Results.Created($"/students/{s.Roll}", s);
});

await app.StartAsync();
using var http = new HttpClient { BaseAddress = new Uri(app.Urls.First()) };

Console.WriteLine(await http.GetStringAsync("/fee"));

var created = await http.PostAsJsonAsync("/students", new Student(102, "Ravi", 38000));
Console.WriteLine($"POST -> {(int)created.StatusCode}, Location: {created.Headers.Location}");

Console.WriteLine(await http.GetStringAsync("/students"));

var missing = await http.GetAsync("/hostel");
Console.WriteLine($"GET /hostel -> {(int)missing.StatusCode}");

await app.StopAsync();

record Student(int Roll, string Name, int Fee);
```

```output
Rs 45000
POST -> 201, Location: /students/102
[{"roll":101,"name":"Anita","fee":45000},{"roll":102,"name":"Ravi","fee":38000}]
GET /hostel -> 404
```

## How it works, step by step

1. `MapPost("/students", (Student s) => ...)` tells ASP.NET Core to read the JSON body and **bind** it to a `Student`.
2. `Results.Created` sends 201 with a `Location` header pointing at the new resource.
3. Returning the list from `MapGet` serialises it to JSON. Property names become **camelCase** (`Roll` becomes `roll`) by default.
4. No route matches `/hostel`, so the framework answers 404 without any code from you.

The `record Student` at the bottom must come after the top-level statements; types are allowed there.

> warn: Common mistake: keeping data in a plain `List` in a real app. It vanishes when the server restarts and is not safe when two requests write at the same time. Use a database (EF Core) for real data; the list here is only for learning.

> tip: Exam tip: say the status code with the verb. "POST returns 201 Created with a Location header" earns more marks than "POST adds the student".

?? What does GET /fee return in the sample? | Not found | Rs 45000* | /fee | The handler's string becomes the body.
?? MapGet associates? | A SQL table | A URL and GET verb with a delegate* | An HTML file | It adds an entry to the route table.
?? Status code from Results.Created? | 200 | 201* | 204 | 201 Created, with a Location header.

Q: Minimal APIs vs MVC controllers?
A: Minimal APIs map routes directly to lambdas or methods with little ceremony, good for small services and microservices. Controllers group actions in classes and add conventions, filters and model binding features that help in large APIs. Both run on the same ASP.NET Core pipeline.
T: Web


---

## Route parameters

A student portal needs URLs like `/students/101` and `/fees?year=2`. Reading values from the URL correctly, and answering with the right status code when the value is wrong, is exactly what API viva questions test.

## Where values come from

| Source | URL example | Handler parameter |
|---|---|---|
| Route segment | `/students/101` with route `/students/{id}` | `int id` |
| Query string | `/fees?year=2` | `int year` |
| Route constraint | `/students/{id:int}` | Only matches if the segment is an int |
| JSON body | POST body | `Student s` |

## Which status code?

| Situation | Code | Meaning |
|---|---|---|
| Found | 200 OK | Here is the data |
| Bad input, e.g. id 0 or negative | 400 Bad Request | Your request is invalid; do not retry it unchanged |
| Valid id, but no such student | 404 Not Found | The resource does not exist |
| Text where an int is needed, with `{id:int}` | 404 | No route matched |

## Runnable example

```csharp
var builder = WebApplication.CreateBuilder(args);
builder.WebHost.UseUrls("http://127.0.0.1:0");
builder.Logging.ClearProviders();
var app = builder.Build();

var names = new Dictionary<int, string> { [101] = "Anita", [102] = "Ravi" };

app.MapGet("/students/{id:int}", (int id) =>
{
    if (id <= 0) return Results.BadRequest("Roll must be positive");
    return names.TryGetValue(id, out var name)
        ? Results.Ok($"Roll {id}: {name}, fee pending")
        : Results.NotFound();
});

app.MapGet("/fees", (int year) => $"Year {year} fee Rs {40000 + year * 2500}");

await app.StartAsync();
using var http = new HttpClient { BaseAddress = new Uri(app.Urls.First()) };

foreach (var url in new[] { "/students/101", "/students/0", "/students/999", "/students/abc", "/fees?year=2" })
{
    var r = await http.GetAsync(url);
    var body = await r.Content.ReadAsStringAsync();
    Console.WriteLine($"{url} -> {(int)r.StatusCode} {(body == "" ? "(no body)" : body)}");
}

await app.StopAsync();
```

```output
/students/101 -> 200 "Roll 101: Anita, fee pending"
/students/0 -> 400 "Roll must be positive"
/students/999 -> 404 (no body)
/students/abc -> 404 (no body)
/fees?year=2 -> 200 Year 2 fee Rs 45000
```

## Reading the output, step by step

1. `Results.Ok(string)` sends the string as **JSON**, so it appears in quotes. Returning a plain `string` (the `/fees` route) sends `text/plain` without quotes.
2. Roll 0 reaches the handler (it is an int) and our check returns 400.
3. Roll 999 is a valid number that we do not have: 404.
4. `abc` fails the `:int` constraint, so no route matches and the framework returns 404 itself.
5. `year` is not in the route template, so it is read from the query string: 40000 + 2 × 2500 = 45000.

> warn: Common mistake: returning 404 for every problem. If the client sent an impossible value (negative roll, missing field), that is 400 Bad Request. 404 means the input was fine but nothing exists there.

> tip: Exam tip: route constraints like `{id:int}`, `{id:min(1)}` and `{code:alpha}` reject bad URLs before your code runs. Mention them when asked how to validate route values.

?? What does /students/101 return? | 404 | 200 with the student text* | 400 | 101 exists in the dictionary.
?? A valid student id that is not found should return? | 200 OK | 404 Not Found* | 500 | The resource does not exist.
?? Roll id 0 or negative should return? | 404 Not Found | 400 Bad Request* | 201 Created | The input itself is invalid.

Q: HTTP GET vs POST for creating a student?
A: POST creates a new resource and is not idempotent: sending it twice may create two students. GET only reads, must not change data, and is safe to repeat or cache.
T: Web


---

## Dependency injection

In ASP.NET Core you almost never write `new FeeService()` yourself. You ask for an `IFeeService` and the **DI container** builds it. Interviewers then ask the follow-up: "what is the difference between transient, scoped and singleton?" This lesson answers it with real numbers.

## The idea in three steps

1. **Register**: in `Program.cs`, tell the container which class serves each interface.
2. **Ask**: a class lists what it needs in its constructor (constructor injection), or a handler lists it as a parameter.
3. **Resolve**: the container creates objects, fills their constructors, and reuses or recreates them according to the **lifetime**.

## Lifetimes

| Registration | One instance per | Good for | Watch out |
|---|---|---|---|
| `AddTransient` | Every time it is asked for | Light, stateless helpers | Many objects if asked often |
| `AddScoped` | HTTP request (scope) | Per-request work, EF Core `DbContext` | Do not keep it after the request |
| `AddSingleton` | Whole app lifetime | Caches, configuration readers | Must be thread-safe |

## Seeing the lifetimes

Each service below takes the next number from its own counter when it is created. The `/ids` handler asks for two of each in the same request, and we call it twice.

```csharp
var builder = WebApplication.CreateBuilder(args);
builder.WebHost.UseUrls("http://127.0.0.1:0");
builder.Logging.ClearProviders();

builder.Services.AddTransient<TransientCounter>();
builder.Services.AddScoped<ScopedCounter>();
builder.Services.AddSingleton<SingletonCounter>();
builder.Services.AddScoped<IEmailService, CampusEmail>();
builder.Services.AddScoped<Notifier>();

var app = builder.Build();

app.MapGet("/ids", (TransientCounter t1, TransientCounter t2,
                     ScopedCounter s1, ScopedCounter s2,
                     SingletonCounter g1, SingletonCounter g2) =>
    $"transient {t1.No},{t2.No} | scoped {s1.No},{s2.No} | singleton {g1.No},{g2.No}");

app.MapGet("/notify/{roll:int}", (int roll, Notifier n) => n.FeeReminder(roll));

await app.StartAsync();
using var http = new HttpClient { BaseAddress = new Uri(app.Urls.First()) };
Console.WriteLine("Request 1: " + await http.GetStringAsync("/ids"));
Console.WriteLine("Request 2: " + await http.GetStringAsync("/ids"));
Console.WriteLine(await http.GetStringAsync("/notify/101"));
await app.StopAsync();

class TransientCounter { static int _n; public int No { get; } = Interlocked.Increment(ref _n); }
class ScopedCounter { static int _n; public int No { get; } = Interlocked.Increment(ref _n); }
class SingletonCounter { static int _n; public int No { get; } = Interlocked.Increment(ref _n); }

interface IEmailService { string Send(string to, string text); }
class CampusEmail : IEmailService
{
    public string Send(string to, string text) => $"mail to {to}: {text}";
}

class Notifier
{
    private readonly IEmailService _email;
    public Notifier(IEmailService email) => _email = email;
    public string FeeReminder(int roll) => _email.Send($"{roll}@greenfield.edu", "fee due Friday");
}
```

```output
Request 1: transient 1,2 | scoped 1,1 | singleton 1,1
Request 2: transient 3,4 | scoped 2,2 | singleton 1,1
mail to 101@greenfield.edu: fee due Friday
```

## Reading the output

1. **Transient**: a new object for each parameter, so 1,2 then 3,4.
2. **Scoped**: one object shared inside a request (1,1), a new one for the next request (2,2).
3. **Singleton**: object 1 for the whole run.
4. `Notifier` never says `new CampusEmail()`. The container saw the constructor needs `IEmailService` and supplied the registered class.

To switch to an SMS sender, you change one registration line; `Notifier` stays untouched.

> warn: Common mistake: injecting a scoped service (such as a `DbContext`) into a singleton. The singleton keeps that first scoped object forever, across requests and threads. In Development, ASP.NET Core's scope validation throws an error for this "captive dependency".

> tip: Viva tip: answer "AddScoped vs AddSingleton" with an example: `DbContext` is scoped (one per request), an in-memory cache is singleton (one for the app).

?? What does Notifier.FeeReminder return? | An exception | The text from the injected email service* | null | The container supplied CampusEmail.
?? AddScoped vs AddSingleton? | Same thing | Scoped is one per request, singleton is one per app* | No difference in web apps | Lifetimes control reuse.
?? Two transient parameters in one request are? | The same object | Two different objects* | null | Transient creates a new instance every time.

Q: What is the service locator anti-pattern?
A: A class that pulls dependencies from a global container (for example calling GetService inside its methods) hides what it needs and is hard to test. Constructor injection makes the requirements visible and lets tests pass fakes.
T: Web


---

## EF Core — data in code

Most mini projects need a database: students, marks, fee payments. **Entity Framework Core** (EF Core) lets you work with tables as C# classes and write queries in LINQ, so you do not hand-write SQL strings for every insert and select.

## Key pieces

| Piece | What it is | Student example |
|---|---|---|
| Entity | A plain class mapped to a table | `Student` → `Students` table |
| `DbContext` | A session with the database; tracks changes | `CollegeDb` |
| `DbSet<T>` | A table you can query and add to | `db.Students` |
| Provider | Package that talks to one database engine | SQLite, SQL Server, PostgreSQL |
| Migration | Versioned schema change | "Add Phone column" |

Switching databases is not only a new connection string. You install a **different provider package** and change the call, for example `UseSqlite(...)` to `UseSqlServer(...)`, **plus** that database's connection string. Then you create migrations for the new engine.

## The real EF Core code

This needs the `Microsoft.EntityFrameworkCore.Sqlite` NuGet package (`dotnet add package Microsoft.EntityFrameworkCore.Sqlite --version 8.0.*`; on .NET 10 you can omit `--version`), so it is not run by our offline checker. On your machine with the package installed it prints the two lines shown in the comment at the end.

```csharp
// nocheck — needs the EF Core SQLite NuGet package, not available offline
using Microsoft.EntityFrameworkCore;

using var db = new CollegeDb();
db.Database.EnsureCreated();

db.Students.Add(new Student { Roll = 101, Name = "Anita", Score = 78 });
db.Students.Add(new Student { Roll = 102, Name = "Ravi", Score = 31 });
db.SaveChanges();

var passed = db.Students.Where(s => s.Score >= 35).OrderBy(s => s.Roll).ToList();
foreach (var s in passed)
    Console.WriteLine($"{s.Roll} {s.Name} {s.Score}");
Console.WriteLine($"Rows: {db.Students.Count()}");
// Output on a fresh college.db:
// 101 Anita 78
// Rows: 2

class Student
{
    public int Id { get; set; }
    public int Roll { get; set; }
    public string Name { get; set; } = "";
    public int Score { get; set; }
}

class CollegeDb : DbContext
{
    public DbSet<Student> Students => Set<Student>();
    protected override void OnConfiguring(DbContextOptionsBuilder options)
        => options.UseSqlite("Data Source=college.db");
}
```

What happens, step by step:

1. `Add` only marks the objects as **Added** in the change tracker. No SQL yet.
2. `SaveChanges` sends one `INSERT` per new row inside a transaction.
3. The `Where` and `OrderBy` on `db.Students` are translated to SQL (`WHERE Score >= 35 ORDER BY Roll`) and run in the database.
4. `Id` is the primary key by convention and is filled in automatically.

## The same idea you can run now

LINQ over an in-memory list uses the same query shape, minus the database:

```csharp
var rows = new List<MarkRow>
{
    new() { Roll = 101, Name = "Anita", Score = 78 },
    new() { Roll = 102, Name = "Ravi", Score = 31 },
};
var passed = rows.Where(s => s.Score >= 35).OrderBy(s => s.Roll).ToList();
foreach (var s in passed)
    Console.WriteLine($"{s.Roll} {s.Name} {s.Score}");
Console.WriteLine($"Rows: {rows.Count}");

class MarkRow
{
    public int Roll { get; set; }
    public string Name { get; set; } = "";
    public int Score { get; set; }
}
```

```output
101 Anita 78
Rows: 2
```

In a web app you register the context with `builder.Services.AddDbContext<CollegeDb>(...)`, which makes it **scoped**: one per request.

> warn: Common mistake: changing tables by hand in the production database. Use migrations (`dotnet ef migrations add AddPhone`, then `dotnet ef database update`) so every machine gets the same schema history.

> tip: Exam tip: call `ToList()` (or `Count()`, `First()`) to run the query. Without it you only hold a query, and calling `.ToList()` too early on a whole table pulls every row into memory.

?? Score printed for roll 101? | 101 | 78* | 0 | The lookup returns Anita's score.
?? DbContext role? | CSS styling | A database session that tracks entities* | A router | It tracks changes and runs SQL.
?? Moving from SQLite to SQL Server needs? | Only a new connection string | A different provider (UseSqlServer) plus its connection string* | Nothing at all | Each database engine has its own provider package.

Q: What is LINQ to Entities?
A: LINQ written against a DbSet is translated by EF Core into SQL and executed in the database, so filtering and sorting happen on the server and only matching rows come back. LINQ to Objects, by contrast, runs in memory on lists.
T: Data


---

## Mini project — fee JSON shape

A mobile team in your project group asks: "what exactly will `/fees/101` send back?" You need to agree on a **JSON shape** and keep private fields (like a parent's phone number) out of it. This mini project builds that endpoint for real.

## Goal

| Requirement | Detail |
|---|---|
| `GET /fees/{roll}` | 200 with a fee summary in JSON |
| Unknown roll | 404 |
| Hide private data | Never send `ParentPhone` |
| Field names | camelCase JSON, `INR` as the currency |

## Step 1: serialisation by hand

`System.Text.Json` is built into .NET. This is what ASP.NET Core uses under the hood.

```csharp
using System.Text.Json;

var fee = new { student = "Anita", amount = 45000, currency = "INR" };
var json = JsonSerializer.Serialize(fee);
Console.WriteLine(json);

var pretty = JsonSerializer.Serialize(new FeeLine("Hostel", 30000),
    new JsonSerializerOptions { PropertyNamingPolicy = JsonNamingPolicy.CamelCase });
Console.WriteLine(pretty);

var back = JsonSerializer.Deserialize<FeeLine>("{\"Head\":\"Library\",\"Amount\":1500}");
Console.WriteLine($"{back!.Head} costs {back.Amount}");

record FeeLine(string Head, int Amount);
```

```output
{"student":"Anita","amount":45000,"currency":"INR"}
{"head":"Hostel","amount":30000}
Library costs 1500
```

On its own, `JsonSerializer` keeps C# names (`Head`). The camelCase policy turns them into `head`, which is what most JavaScript and mobile clients expect.

## Step 2: the endpoint with a DTO

```csharp
var builder = WebApplication.CreateBuilder(args);
builder.WebHost.UseUrls("http://127.0.0.1:0");
builder.Logging.ClearProviders();
var app = builder.Build();

var db = new List<StudentEntity>
{
    new(101, "Anita", "98xxxxxx01", 30000, 15000),
    new(102, "Ravi", "98xxxxxx02", 0, 38000),
};

app.MapGet("/fees/{roll:int}", (int roll) =>
{
    var s = db.FirstOrDefault(x => x.Roll == roll);
    if (s is null) return Results.NotFound();
    var dto = new FeeSummary(s.Name, s.HostelFee + s.TuitionFee, "INR", s.HostelFee > 0);
    return Results.Ok(dto);
});

await app.StartAsync();
using var http = new HttpClient { BaseAddress = new Uri(app.Urls.First()) };
foreach (var roll in new[] { 101, 102, 555 })
{
    var r = await http.GetAsync($"/fees/{roll}");
    var body = await r.Content.ReadAsStringAsync();
    Console.WriteLine($"{roll}: {(int)r.StatusCode} {(body == "" ? "(no body)" : body)}");
}
await app.StopAsync();

record StudentEntity(int Roll, string Name, string ParentPhone, int HostelFee, int TuitionFee);
record FeeSummary(string Student, int Amount, string Currency, bool Hosteller);
```

```output
101: 200 {"student":"Anita","amount":45000,"currency":"INR","hosteller":true}
102: 200 {"student":"Ravi","amount":38000,"currency":"INR","hosteller":false}
555: 404 (no body)
```

How it works:

1. `StudentEntity` is the **entity**: everything stored, including `ParentPhone`.
2. `FeeSummary` is the **DTO** (data transfer object): only what the client may see.
3. ASP.NET Core serialises the DTO with camelCase names automatically.
4. Anita: 30000 + 15000 = 45000.

## Extend it yourself

- Add `GET /fees` that returns every summary as a JSON array.
- Return 400 when `roll` is below 1.

> warn: Common mistake: returning the entity directly from the endpoint. Every column, including private ones added later, leaks to the client. Map to a DTO.

> tip: Viva tip: if asked "how do you version an API response?", say you change the DTO (or add `/v2`) while the entity and database stay free to evolve.

?? JSON amount for Anita? | 4500 | 45000* | 30000 | Hostel 30000 plus tuition 15000.
?? JsonSerializer.Serialize does? | Parses JSON | Turns an object into a JSON string* | Runs SQL | It is in System.Text.Json, built into .NET.
?? Why is ParentPhone missing from the response? | JSON cannot hold text | The endpoint returns a DTO without it* | It is null | Only FeeSummary fields are serialised.

Q: DTO vs entity?
A: An entity mirrors the database table and may hold private or internal fields. A DTO is shaped for one API response or request, so it exposes only what the client needs and lets the database and the API change independently.
T: Projects


---

## Middleware pipeline

"Why does my login check run after my endpoint?" is a classic project bug, and the answer is always **middleware order**. Every request in ASP.NET Core walks through a chain of middleware, and the order you write in `Program.cs` is the order they run.

## How the pipeline works

Each middleware gets the request and a `next` delegate. It can:

- do work **before** calling `next` (log, check a header),
- call `await next()` to pass the request on,
- do work **after** `next` returns (time it, log the status code),
- or **short-circuit**: write a response and not call `next` at all.

A typical order is: exception handling → logging → routing → authentication → authorization → endpoint.

| Middleware | Call | Why here |
|---|---|---|
| Exception handling | `app.UseExceptionHandler("/error")` | First, so it can catch errors from everything after it |
| Request logging | `app.UseHttpLogging()` or custom `Use` | Early, to see every request |
| Routing | `app.UseRouting()` | Picks the endpoint (added automatically by `WebApplication` if you do not call it) |
| Authentication | `app.UseAuthentication()` | Works out who the user is |
| Authorization | `app.UseAuthorization()` | Needs the user and the chosen endpoint |
| Endpoint | `app.MapGet(...)` | Your handler |

## Before, after and a short-circuit

```csharp
using System.Collections.Concurrent;

var builder = WebApplication.CreateBuilder(args);
builder.WebHost.UseUrls("http://127.0.0.1:0");
builder.Logging.ClearProviders();
var app = builder.Build();

var log = new ConcurrentQueue<string>();

app.Use(async (ctx, next) =>
{
    log.Enqueue($"A before {ctx.Request.Path}");
    await next();
    log.Enqueue($"A after {ctx.Response.StatusCode}");
});

app.Use(async (ctx, next) =>
{
    if (ctx.Request.Path.StartsWithSegments("/staff-room"))
    {
        log.Enqueue("B short-circuit");
        ctx.Response.StatusCode = 403;
        await ctx.Response.WriteAsync("Students not allowed");
        return;
    }
    log.Enqueue("B before");
    await next();
    log.Enqueue("B after");
});

app.MapGet("/canteen", () =>
{
    log.Enqueue("endpoint /canteen");
    return "Menu: dosa Rs 60";
});

await app.StartAsync();
using var http = new HttpClient { BaseAddress = new Uri(app.Urls.First()) };
foreach (var url in new[] { "/canteen", "/staff-room" })
{
    var r = await http.GetAsync(url);
    Console.WriteLine($"{url} -> {(int)r.StatusCode} {await r.Content.ReadAsStringAsync()}");
}
await app.StopAsync();

Console.WriteLine("Pipeline log:");
foreach (var line in log) Console.WriteLine("  " + line);
```

```output
/canteen -> 200 Menu: dosa Rs 60
/staff-room -> 403 Students not allowed
Pipeline log:
  A before /canteen
  B before
  endpoint /canteen
  B after
  A after 200
  A before /staff-room
  B short-circuit
  A after 403
```

## Reading the log, step by step

1. For `/canteen` the request goes A → B → endpoint, then unwinds B → A, like nested function calls.
2. For `/staff-room`, B writes a 403 and returns without `next`, so the endpoint never runs.
3. A still sees the request coming back and logs the 403.

We print the log after `StopAsync`, which waits for running requests to finish, so the order is always the same.

> warn: Common mistake: changing headers or the status code **after** `await next()` once the endpoint has started writing the body. The response has already begun, and ASP.NET Core throws. Set headers before calling `next`, or use `ctx.Response.OnStarting(...)`.

> tip: Exam tip: draw the pipeline as nested boxes (A contains B contains endpoint). It explains "before", "after" and short-circuiting in one diagram.

?? What runs first for /canteen? | The endpoint | Middleware A's before step* | Middleware B's after step | Middleware runs in the order it was added.
?? Middleware calls next? | Never | Usually calls the next delegate* | Twice for safety | The chain continues unless it short-circuits.
?? Why does the endpoint not run for /staff-room? | It crashed | Middleware B short-circuited* | Routing failed | B wrote a 403 and returned without calling next.

Q: What does exception handling middleware do?
A: Placed first in the pipeline, it catches unhandled exceptions from later middleware and endpoints, logs them, and returns a safe error response (for example ProblemDetails JSON with status 500) instead of a raw stack trace.
T: Middleware


---

## Configuration and appsettings

Your project uses SQLite on your laptop, a different database on the college server, and the fee amount changes every year. Hard-coding these values means editing code for each machine. ASP.NET Core **configuration** keeps them outside the code.

## Where settings come from

`WebApplication.CreateBuilder` loads these sources in order. **Later sources override earlier ones** for the same key.

| Order | Source | Typical use |
|---|---|---|
| 1 | `appsettings.json` | Defaults committed to the repo |
| 2 | `appsettings.{Environment}.json` | e.g. `appsettings.Development.json` |
| 3 | User secrets (Development only) | Your local API keys |
| 4 | Environment variables | Server settings, e.g. `Fee__Yearly=47000` |
| 5 | Command-line arguments | `--Fee:Yearly=48000` |

Keys are hierarchical with a colon: `Fee:Yearly` is `"Yearly"` inside the `"Fee"` object in JSON. In environment variables, use a double underscore: `Fee__Yearly`.

```json
{
  "Fee": { "Yearly": 45000, "Currency": "INR", "LateFinePerDay": 50 }
}
```

## IConfiguration and the options pattern

The sample adds settings from memory (standing in for the JSON file above), then a second in-memory source to show overriding. It binds the `Fee` section to a class and reads it in an endpoint.

```csharp
using Microsoft.Extensions.Options;

var builder = WebApplication.CreateBuilder(args);
builder.WebHost.UseUrls("http://127.0.0.1:0");
builder.Logging.ClearProviders();

builder.Configuration.AddInMemoryCollection(new Dictionary<string, string?>
{
    ["Fee:Yearly"] = "45000",
    ["Fee:Currency"] = "INR",
    ["Fee:LateFinePerDay"] = "50",
});
builder.Configuration.AddInMemoryCollection(new Dictionary<string, string?>
{
    ["Fee:Yearly"] = "47000",
});

builder.Services.Configure<FeeOptions>(builder.Configuration.GetSection("Fee"));
var app = builder.Build();

Console.WriteLine($"Raw key: {app.Configuration["Fee:Currency"]} {app.Configuration["Fee:Yearly"]}");
Console.WriteLine($"Missing key is null: {app.Configuration["Fee:Hostel"] is null}");

app.MapGet("/fee/late/{days:int}", (int days, IOptions<FeeOptions> opt) =>
{
    var f = opt.Value;
    return $"{f.Currency} {f.Yearly + days * f.LateFinePerDay} after {days} late days";
});

await app.StartAsync();
using var http = new HttpClient { BaseAddress = new Uri(app.Urls.First()) };
Console.WriteLine(await http.GetStringAsync("/fee/late/4"));
await app.StopAsync();

class FeeOptions
{
    public int Yearly { get; set; }
    public string Currency { get; set; } = "";
    public int LateFinePerDay { get; set; }
}
```

```output
Raw key: INR 47000
Missing key is null: True
INR 47200 after 4 late days
```

## How it works, step by step

1. Both in-memory sources set `Fee:Yearly`; the one added later wins, so it is 47000.
2. `Configure<FeeOptions>` binds the section: text `"50"` becomes the `int` 50.
3. The endpoint asks for `IOptions<FeeOptions>` through DI and gets typed values.
4. 47000 + 4 × 50 = 47200.

Reading `config["Fee:Yearly"]` everywhere gives you strings and typos. The **options pattern** gives one typed class, checked by the compiler.

> warn: Common mistake: committing database passwords or API keys in `appsettings.json`. Anyone with the repo can read them. Use user secrets (`dotnet user-secrets set "Db:Password" "..."`) on your laptop and environment variables or a secret store on the server.

> note: `IOptions<T>` reads values once. If you need changes in `appsettings.json` to apply without restarting, use `IOptionsSnapshot<T>` (per request) or `IOptionsMonitor<T>`.

?? First line printed? | 45000 only | Raw key: INR 47000* | Fee | The later source overrode Yearly.
?? Secrets in the repo? | Good practice | Bad practice* | Required by ASP.NET Core | Use user secrets or environment variables.
?? Environment variable for the key Fee:Yearly? | Fee.Yearly | Fee__Yearly* | FEE-YEARLY | A double underscore stands for the colon.

Q: What is the options pattern?
A: You bind a configuration section to a class with services.Configure<FeeOptions>(config.GetSection("Fee")) and inject IOptions<FeeOptions>. Code then reads typed properties instead of string keys, and the settings for one feature live in one class.
T: Config


---

## Authentication overview

A marks portal where anyone can call `/marks/edit` is a failed project review. You need two checks: **who is calling** (authentication) and **are they allowed to do this** (authorization). ASP.NET Core does both in middleware, and the status codes 401 and 403 tell the client which check failed.

## Two separate questions

| Step | Question | Fails with | Middleware |
|---|---|---|---|
| Authentication | Who are you? Is your token or cookie valid? | 401 Unauthorized | `UseAuthentication` |
| Authorization | May this user do this action? | 403 Forbidden | `UseAuthorization` |

Authentication always happens first: the token is validated and turned into a user (a `ClaimsPrincipal` with claims such as name and role). Only then can authorization check rules like "role must be Staff".

| Scheme | Used by | How it travels |
|---|---|---|
| Cookie | Browser apps (Razor Pages, MVC) | `Cookie` header set at login |
| JWT bearer | Mobile apps, SPAs, APIs | `Authorization: Bearer <token>` |
| Custom header | Learning, internal tools | Any header you define |

## The authorization rule alone

```csharp
bool IsAllowed(string role) => role == "Student" || role == "Staff";

Console.WriteLine(IsAllowed("Student") ? "Allow" : "Deny");
Console.WriteLine(IsAllowed("Guest") ? "Allow" : "Deny");
```

```output
Allow
Deny
```

`IsAllowed` only decides permission for a role that is already known. Working out the role from a token is the authentication step.

## Both steps in a real app

JWT bearer needs an extra NuGet package, so this runnable sample uses a small custom header scheme built on the framework's own `AuthenticationHandler`. The pipeline, 401/403 behaviour and policies are exactly the same as with JWT.

```csharp
using System.Security.Claims;
using System.Text.Encodings.Web;
using Microsoft.AspNetCore.Authentication;
using Microsoft.Extensions.Options;

var builder = WebApplication.CreateBuilder(args);
builder.WebHost.UseUrls("http://127.0.0.1:0");
builder.Logging.ClearProviders();
builder.Services.AddAuthentication("Campus")
    .AddScheme<AuthenticationSchemeOptions, CampusTokenHandler>("Campus", null);
builder.Services.AddAuthorization(o =>
    o.AddPolicy("StaffOnly", p => p.RequireRole("Staff")));
var app = builder.Build();

app.UseAuthentication();
app.UseAuthorization();

app.MapGet("/marks", (ClaimsPrincipal u) => $"Hello {u.Identity!.Name}, your marks: 78")
   .RequireAuthorization();
app.MapPost("/marks/edit", () => "Marks updated")
   .RequireAuthorization("StaffOnly");

await app.StartAsync();
using var http = new HttpClient { BaseAddress = new Uri(app.Urls.First()) };

async Task Call(HttpMethod method, string url, string? token)
{
    var req = new HttpRequestMessage(method, url);
    if (token is not null) req.Headers.Add("X-Campus-Token", token);
    var r = await http.SendAsync(req);
    var body = await r.Content.ReadAsStringAsync();
    Console.WriteLine($"{method} {url} token={token ?? "none"} -> {(int)r.StatusCode} {(body == "" ? "(no body)" : body)}");
}

await Call(HttpMethod.Get, "/marks", null);
await Call(HttpMethod.Get, "/marks", "tok-anita");
await Call(HttpMethod.Post, "/marks/edit", "tok-anita");
await Call(HttpMethod.Post, "/marks/edit", "tok-rao");
await app.StopAsync();

class CampusTokenHandler : AuthenticationHandler<AuthenticationSchemeOptions>
{
    static readonly Dictionary<string, (string Name, string Role)> Tokens = new()
    {
        ["tok-anita"] = ("Anita", "Student"),
        ["tok-rao"] = ("Prof Rao", "Staff"),
    };

    public CampusTokenHandler(IOptionsMonitor<AuthenticationSchemeOptions> options,
        ILoggerFactory logger, UrlEncoder encoder) : base(options, logger, encoder) { }

    protected override Task<AuthenticateResult> HandleAuthenticateAsync()
    {
        if (!Request.Headers.TryGetValue("X-Campus-Token", out var token))
            return Task.FromResult(AuthenticateResult.NoResult());
        if (!Tokens.TryGetValue(token.ToString(), out var user))
            return Task.FromResult(AuthenticateResult.Fail("Unknown token"));

        var claims = new[] { new Claim(ClaimTypes.Name, user.Name), new Claim(ClaimTypes.Role, user.Role) };
        var principal = new ClaimsPrincipal(new ClaimsIdentity(claims, Scheme.Name));
        return Task.FromResult(AuthenticateResult.Success(new AuthenticationTicket(principal, Scheme.Name)));
    }
}
```

```output
GET /marks token=none -> 401 (no body)
GET /marks token=tok-anita -> 200 Hello Anita, your marks: 78
POST /marks/edit token=tok-anita -> 403 (no body)
POST /marks/edit token=tok-rao -> 200 Marks updated
```

How it works, step by step:

1. No header: the handler returns `NoResult`, the user is anonymous, so `RequireAuthorization` answers **401**.
2. Anita's token is valid: she becomes a user with role Student, and `/marks` returns **200**.
3. Anita is known but not Staff, so the `StaffOnly` policy answers **403**.
4. Prof Rao has role Staff and may edit.

In a real project the tokens are signed JWTs issued by a login endpoint after checking a **hashed** password, not a dictionary.

> warn: Common mistake: returning 403 for a missing or expired token. No valid identity is 401 (the client should log in again); a known user without permission is 403 (logging in again will not help).

> note: Never store plain-text passwords. ASP.NET Core Identity hashes them with PBKDF2 and a per-user salt; use it or an equivalent library.

?? IsAllowed("Student") prints? | Deny | Allow* | Error | Student is in the allowed roles.
?? IsAllowed("Guest") prints? | Allow | Deny* | Error | Guest is not an allowed role.
?? Status when a Student calls the StaffOnly endpoint? | 401 | 403* | 200 | She is authenticated but not authorized.

Q: Difference between authentication and authorization?
A: Authentication proves who you are, for example by validating a token or cookie, and fails with 401. Authorization decides whether that known user may perform the action, using roles, claims or policies, and fails with 403. Authentication always runs first.
T: Security


---

## Unit tests with xUnit

"How did you test your project?" is asked in every final-year review. "I clicked around" loses marks. A few automated unit tests on your fee or grade logic show the examiner the code is correct today and stays correct after the next change.

## Kinds of tests

| Kind | Tests | Speed | .NET tool |
|---|---|---|---|
| Unit | One class or method, no database or network | Milliseconds | xUnit, NUnit, MSTest |
| Integration | Several parts together, e.g. HTTP + routing | Seconds | `WebApplicationFactory` |
| End-to-end | The whole app through a browser | Slowest | Browser automation tools |

## A real xUnit test project

Create it with `dotnet new xunit -o FeeApp.Tests`, then `dotnet add FeeApp.Tests reference FeeApp`, and run `dotnet test`. The template downloads the xUnit NuGet packages, so this code is not run by our offline checker.

```csharp
// nocheck — needs the xUnit NuGet packages from `dotnet new xunit`, not available offline
using Xunit;

public class FeeCalculatorTests
{
    [Fact]
    public void LateFine_IsFiftyPerDay()
    {
        var calc = new FeeCalculator();
        Assert.Equal(45200, calc.WithLateFine(45000, days: 4));
    }

    [Theory]
    [InlineData(92, "A+")]
    [InlineData(75, "A")]
    [InlineData(34, "F")]
    public void Grade_MatchesBand(int marks, string expected)
    {
        Assert.Equal(expected, FeeCalculator.Grade(marks));
    }

    [Fact]
    public void NegativeDays_Throw()
    {
        var calc = new FeeCalculator();
        Assert.Throws<ArgumentOutOfRangeException>(() => calc.WithLateFine(45000, -1));
    }
}
```

`[Fact]` is one test with no inputs. `[Theory]` with `[InlineData]` runs the same test once per data row, so the code above is 5 tests.

## The same checks you can run now

Below, the class under test and a tiny `Check` helper stand in for xUnit's `Assert`. The logic being tested is identical.

```csharp
int failures = 0;
void Check(string name, bool ok)
{
    Console.WriteLine($"{(ok ? "PASS" : "FAIL")} {name}");
    if (!ok) failures++;
}

var calc = new FeeCalculator();
Check("late fine 4 days", calc.WithLateFine(45000, 4) == 45200);
foreach (var (marks, grade) in new[] { (92, "A+"), (75, "A"), (34, "F") })
    Check($"grade {marks}", FeeCalculator.Grade(marks) == grade);

bool threw = false;
try { calc.WithLateFine(45000, -1); }
catch (ArgumentOutOfRangeException) { threw = true; }
Check("negative days throw", threw);

Console.WriteLine(failures == 0 ? "All tests passed" : $"{failures} failed");

public class FeeCalculator
{
    public int WithLateFine(int fee, int days) =>
        days < 0 ? throw new ArgumentOutOfRangeException(nameof(days)) : fee + days * 50;

    public static string Grade(int marks) => marks switch
    {
        >= 90 => "A+",
        >= 75 => "A",
        >= 35 => "B",
        _ => "F",
    };
}
```

```output
PASS late fine 4 days
PASS grade 92
PASS grade 75
PASS grade 34
PASS negative days throw
All tests passed
```

## Writing a good test, step by step

1. **Arrange**: create the object and inputs.
2. **Act**: call the one method you are testing.
3. **Assert**: compare with the expected value you worked out by hand (45000 + 4 × 50 = 45200).
4. Name the test after the rule, so a failure tells you what broke.

> warn: Common mistake: tests that need the real database or today's date. They pass on your laptop and fail elsewhere. Keep logic in plain classes and pass the date or data in as parameters.

> tip: Viva tip: mention one edge case you tested (negative days, marks exactly 35). Examiners look for boundary values, not just the happy path.

?? What does the sample print last? | 1 failed | All tests passed* | 45200 | Every check passed.
?? `dotnet test` runs? | Only the build | The test projects and their tests* | Docker containers | It discovers [Fact] and [Theory] methods.
?? A [Theory] with three [InlineData] rows runs how many times? | Once | Three times* | Never | Once per data row.

Q: How do you write an integration test for an API?
A: Use WebApplicationFactory<Program> from the Microsoft.AspNetCore.Mvc.Testing package. It starts the app in memory and gives an HttpClient, so the test can call endpoints and assert on status codes and JSON. It is slower and broader than a unit test.
T: Testing


---

## Razor Pages and MVC (overview)

Not every college project is an API. A hostel complaint form or a library search page often just needs HTML pages made on the server. ASP.NET Core does this with **Razor**, and the viva question that follows is usually about MVC and cross-site scripting (XSS).

## Options for server-side HTML

| Style | Template | Code lives in | Fits |
|---|---|---|---|
| Razor Pages | `dotnet new razor` | `Pages/Index.cshtml` + `Index.cshtml.cs` (PageModel) | Page-focused apps: forms, admin screens |
| MVC | `dotnet new mvc` | Controllers + Views + Models | Larger apps with many actions per area |
| Blazor | `dotnet new blazor` | `.razor` components | Interactive UI written in C# |

**Razor** is the syntax: HTML with C# after `@`. Razor Pages and MVC views use `.cshtml` files. **Blazor** components also use Razor syntax (`.razor` files); Blazor is an alternative to Razor Pages/MVC when you want an interactive app where clicks update the page without full reloads.

## A real Razor Page

The page needs two files next to `Program.cs` (created by `dotnet new razor`). Our checker builds a single `Program.cs`, so these are not run here; they work as-is inside a Razor Pages project.

```cshtml
@* nocheck — needs a Razor Pages project (Pages/Index.cshtml + PageModel), not a single Program.cs *@
@page
@model IndexModel
<h1>Hostel complaints</h1>
<form method="get">
  <input name="name" value="@Model.Name" />
  <button>Greet</button>
</form>
@if (!string.IsNullOrEmpty(Model.Name))
{
    <p>Hello @Model.Name, your complaint count is @Model.Count</p>
}
```

```csharp
// nocheck — PageModel for Pages/Index.cshtml, compiled inside a Razor Pages project
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.RazorPages;

public class IndexModel : PageModel
{
    [BindProperty(SupportsGet = true)]
    public string? Name { get; set; }
    public int Count { get; private set; }

    public void OnGet() => Count = string.IsNullOrEmpty(Name) ? 0 : 2;
}
```

`OnGet` runs for GET requests; `[BindProperty(SupportsGet = true)]` fills `Name` from `?name=...`. `Program.cs` needs `builder.Services.AddRazorPages();` and `app.MapRazorPages();`.

## Why Razor encodes output

`@Model.Name` is **HTML-encoded automatically**. If a user types `<script>`, the browser shows the text instead of running it. When you build HTML yourself in C#, you must encode it the same way:

```csharp
using System.Net;

string RenderGreeting(string name) => $"<p>Hello {WebUtility.HtmlEncode(name)}</p>";

Console.WriteLine(RenderGreeting("BCA"));
Console.WriteLine(RenderGreeting("<script>alert('hacked')</script>"));
Console.WriteLine(RenderGreeting("Tom & Jerry"));
```

```output
<p>Hello BCA</p>
<p>Hello &lt;script&gt;alert(&#39;hacked&#39;)&lt;/script&gt;</p>
<p>Hello Tom &amp; Jerry</p>
```

Step by step: `<` becomes `&lt;`, `>` becomes `&gt;`, `'` becomes `&#39;`, `&` becomes `&amp;`. The browser displays those characters but never treats them as tags.

> warn: Common mistake: `@Html.Raw(userInput)` in a Razor view, or string-building HTML without encoding. Both switch off protection and allow XSS. Use `Html.Raw` only for HTML you generated and trust.

> tip: Exam tip: MVC stands for Model (data and rules), View (HTML template), Controller (handles the request and picks the view). In Razor Pages, the PageModel plays the controller's role for one page.

?? First line of the encoding sample? | Hello BCA | <p>Hello BCA</p>* | @BCA | Plain text is unchanged; the tags come from our template.
?? MVC C stands for? | CSS | Controller* | Core | It handles HTTP input and chooses a view.
?? What does `<script>` become after HtmlEncode? | It is removed | &lt;script&gt;* | It runs | Angle brackets turn into entities.

Q: What is Blazor?
A: A .NET UI framework where you build interactive components in C# using Razor syntax (.razor files). It runs either in the browser on WebAssembly or on the server over a real-time connection, as an alternative to Razor Pages or MVC for interactive apps.
T: UI


---

## Mini project — health check endpoint logic

When your project is deployed behind a load balancer or a container platform, something has to ask "is this app alive and able to work?" every few seconds. The answer comes from a **/health** endpoint. ASP.NET Core has health checks built in, and this mini project wires them up for real.

## What a health endpoint reports

| Status | HTTP code | Meaning for the load balancer |
|---|---|---|
| Healthy | 200 | Send traffic here |
| Degraded | 200 | Still working, but something is slow; alert the team |
| Unhealthy | 503 | Stop sending traffic, try another copy of the app |

| Endpoint | Checks | Used for |
|---|---|---|
| `/health/live` | Process is running (no checks) | Restart the app if this fails |
| `/health/ready` | Database, disk, other dependencies | Send traffic only when ready |

## Step 1: the JSON shape

```csharp
using System.Text.Json;

var health = new { status = "Healthy", checks = new[] { "db", "api" } };
Console.WriteLine(JsonSerializer.Serialize(health));
```

```output
{"status":"Healthy","checks":["db","api"]}
```

## Step 2: built-in health checks

`AddHealthChecks()` registers checks; `MapHealthChecks` exposes them. Here the "fee database" check reads a flag so we can make it fail on purpose.

```csharp
using Microsoft.AspNetCore.Diagnostics.HealthChecks;
using Microsoft.Extensions.Diagnostics.HealthChecks;

var builder = WebApplication.CreateBuilder(args);
builder.WebHost.UseUrls("http://127.0.0.1:0");
builder.Logging.ClearProviders();

var feeDb = new FeeDbState();
builder.Services.AddSingleton(feeDb);
builder.Services.AddHealthChecks()
    .AddCheck("self", () => HealthCheckResult.Healthy())
    .AddCheck<FeeDbCheck>("fee-db", tags: new[] { "ready" });

var app = builder.Build();
app.MapHealthChecks("/health/live", new HealthCheckOptions { Predicate = _ => false });
app.MapHealthChecks("/health/ready", new HealthCheckOptions { Predicate = c => c.Tags.Contains("ready") });
app.MapHealthChecks("/health");

await app.StartAsync();
using var http = new HttpClient { BaseAddress = new Uri(app.Urls.First()) };

async Task Probe(string url)
{
    var r = await http.GetAsync(url);
    Console.WriteLine($"{url} -> {(int)r.StatusCode} {await r.Content.ReadAsStringAsync()}");
}

await Probe("/health");
feeDb.Online = false;
Console.WriteLine("-- fee database goes down --");
await Probe("/health/live");
await Probe("/health/ready");
await Probe("/health");
await app.StopAsync();

class FeeDbState { public bool Online { get; set; } = true; }

class FeeDbCheck : IHealthCheck
{
    private readonly FeeDbState _db;
    public FeeDbCheck(FeeDbState db) => _db = db;

    public Task<HealthCheckResult> CheckHealthAsync(HealthCheckContext context, CancellationToken ct = default)
        => Task.FromResult(_db.Online
            ? HealthCheckResult.Healthy("fee db reachable")
            : HealthCheckResult.Unhealthy("fee db not reachable"));
}
```

```output
/health -> 200 Healthy
-- fee database goes down --
/health/live -> 200 Healthy
/health/ready -> 503 Unhealthy
/health -> 503 Unhealthy
```

## How it works, step by step

1. `AddCheck<FeeDbCheck>` lets DI build the check, so it receives `FeeDbState`.
2. `Predicate = _ => false` runs no checks: `/health/live` only proves the process answers.
3. `/health/ready` runs checks tagged `ready`, so it fails when the database is down.
4. The overall status is the worst result, and Unhealthy maps to 503.

`HealthCheckOptions` lives in `Microsoft.AspNetCore.Diagnostics.HealthChecks` and `IHealthCheck` in `Microsoft.Extensions.Diagnostics.HealthChecks`; both ship with ASP.NET Core, so no package is needed. Publishing for a server is `dotnet publish -c Release`.

> warn: Common mistake: putting database checks on the liveness endpoint. When the database has a short outage, the platform restarts every healthy app copy, which makes the outage worse. Keep dependency checks on readiness.

> tip: Extend it: write a `ResponseWriter` in `HealthCheckOptions` to return JSON with each check's name and description, like the Step 1 shape.

?? status field in the Step 1 JSON? | db | Healthy* | api | It is the top-level property.
?? HTTP code when a health check is Unhealthy? | 200 | 503* | 404 | 503 Service Unavailable tells the balancer to stop sending traffic.
?? Why does /health/live stay 200 when the database is down? | It is cached | It runs no checks* | It ignores errors by luck | Its predicate excludes every check.

Q: What does dotnet publish do?
A: dotnet publish -c Release compiles in Release mode and copies the app with everything it needs into a publish folder, ready for a Linux service, IIS, or a container image.
T: Projects


---

## Practice — 10 C# and .NET drills

These ten drills mirror the questions asked in lab exams and backend interviews for C# roles. Try each one in a `dotnet new console` project before reading the solution; the grading shows where each drill sits.

## Problems

| # | Grade | Topic |
|---|---|---|
| 1–3 | Easy | Loops, classes, lists |
| 4–7 | Medium | LINQ, interfaces, async, JSON |
| 8–10 | Exam / interview | DI, status codes, routing |

1. **Easy.** Print the multiplication table of 8 for lines 1 to 5 (`8 x 1 = 8` up to `8 x 5 = 40`). Hint: a `for` loop from 1 to 5 inclusive.
2. **Easy.** Write a class `Circle` with a `Radius` property and an `Area()` method; print the area for radius 7 rounded to 2 decimals. Hint: `Math.PI * r * r` and `Math.Round(x, 2)`.
3. **Easy.** Find the largest value in a `List<int>` **without** `Max()`. Hint: start with the first item and compare in a loop.
4. **Medium.** Using LINQ, count students with marks of 40 or more. Hint: `Where` then `Count`, or `Count(predicate)`.
5. **Medium.** Define `interface IExport { string ToCsv(); }` and implement it on a `Student` record. Hint: return the fields joined by commas.
6. **Medium.** Write an `async` method that waits with `Task.Delay(1)` and returns the sum of two numbers. Hint: return type `Task<int>`.
7. **Medium.** Serialise `{ course: "BCA", year: 1 }` to JSON. Hint: an anonymous object and `JsonSerializer`.
8. **Viva.** Explain dependency injection in two sentences and name the three lifetimes.
9. **Viva.** What is the difference between HTTP 401 and 403? Give one example of each.
10. **Interview.** Map the route `/fees/{year}` that returns the year doubled, and 400 for a year below 1. Hint: `MapGet` with an `int year` parameter and `Results.BadRequest`.

> warn: Common mistake: writing `i < 5` for "lines 1 to 5". That stops at 4. Count the lines your loop prints before you submit.

> tip: In the exam, write the expected output next to your code. If the program misbehaves, the examiner can still see you knew the answer.

## Solutions

**1. Table of 8.**

```csharp
for (var i = 1; i <= 5; i++)
    Console.WriteLine($"8 x {i} = {8 * i}");
```

```output
8 x 1 = 8
8 x 2 = 16
8 x 3 = 24
8 x 4 = 32
8 x 5 = 40
```

**2. Circle.** 3.14159... × 49 = 153.938..., rounded to 153.94.

```csharp
var c = new Circle { Radius = 7 };
Console.WriteLine(Math.Round(c.Area(), 2));

class Circle
{
    public double Radius { get; set; }
    public double Area() => Math.PI * Radius * Radius;
}
```

```output
153.94
```

**3. Max without Max().**

```csharp
var marks = new List<int> { 56, 91, 47, 88 };
int best = marks[0];
foreach (int m in marks)
    if (m > best) best = m;
Console.WriteLine(best);
```

```output
91
```

**4. LINQ count.** 72, 40 and 55 qualify; 39 does not.

```csharp
int[] marks = { 72, 39, 40, 55 };
Console.WriteLine(marks.Count(m => m >= 40));
```

```output
3
```

**5. IExport.**

```csharp
IExport e = new Student(101, "Anita", 88);
Console.WriteLine(e.ToCsv());

interface IExport { string ToCsv(); }
record Student(int Roll, string Name, int Marks) : IExport
{
    public string ToCsv() => $"{Roll},{Name},{Marks}";
}
```

```output
101,Anita,88
```

**6. async sum.**

```csharp
static async Task<int> SumAsync(int a, int b)
{
    await Task.Delay(1);
    return a + b;
}

Console.WriteLine(await SumAsync(1200, 450));
```

```output
1650
```

**7. JSON.**

```csharp
using System.Text.Json;

Console.WriteLine(JsonSerializer.Serialize(new { course = "BCA", year = 1 }));
```

```output
{"course":"BCA","year":1}
```

**8. DI in two sentences.** A class declares what it needs in its constructor instead of creating it with `new`, and the framework's container supplies a registered implementation at run time. This keeps classes loosely coupled and lets tests pass fakes; lifetimes are transient (new every time), scoped (one per request) and singleton (one per app).

**9. 401 vs 403.** 401 Unauthorized means the request has no valid identity, for example a missing or expired token; logging in again can fix it. 403 Forbidden means the user is known but not allowed, for example a student calling a staff-only "edit marks" endpoint.

**10. Route with validation.**

```csharp
var builder = WebApplication.CreateBuilder(args);
builder.WebHost.UseUrls("http://127.0.0.1:0");
builder.Logging.ClearProviders();
var app = builder.Build();

app.MapGet("/fees/{year:int}", (int year) =>
    year < 1 ? Results.BadRequest("Year must be 1 or more") : Results.Ok(year * 2));

await app.StartAsync();
using var http = new HttpClient { BaseAddress = new Uri(app.Urls.First()) };
foreach (var url in new[] { "/fees/2", "/fees/0" })
{
    var r = await http.GetAsync(url);
    Console.WriteLine($"{url} -> {(int)r.StatusCode} {await r.Content.ReadAsStringAsync()}");
}
await app.StopAsync();
```

```output
/fees/2 -> 200 4
/fees/0 -> 400 "Year must be 1 or more"
```

`Results.Ok(4)` sends the JSON number `4`; the error string is JSON, so it is in quotes.

?? Last line of solution 1? | 8 x 3 = 24 | 8 x 5 = 40* | 40 alone | The loop runs for i = 1 to 5.
?? 401 means? | Forbidden | Unauthorized, no valid identity* | OK | Not authenticated yet.
?? /fees/0 returns? | 200 | 400* | 404 | Year below 1 is invalid input.

Q: Why is .NET popular for enterprise backends?
A: Strong typing and good tooling catch errors early, ASP.NET Core is fast and cross-platform, LTS releases get three years of support, and built-in DI, configuration, logging and security reduce custom plumbing.
T: Practice


# TAB 9 — DBMS (`cs-dbms`)

**Tables, SQL, keys, normalization and transactions — for semester exams and campus interviews**

## Module map

### Part 1: Start here

- Start here — DBMS on your syllabus — `db-start-here` (`010-start-here.md`)

### Part 2: Concepts

- Files vs tables — the relational model — `db-relational-model` (`020-relational-model.md`)
- ER model — entities, attributes, relationships — `db-er-model` (`030-er-model.md`)
- Keys — candidate, primary, foreign — `db-keys` (`040-keys.md`)

### Part 3: SQL

- SQL — SELECT, WHERE, ORDER BY — `db-sql-select` (`050-sql-select.md`)
- SQL JOIN — combine tables — `db-sql-joins` (`060-sql-joins.md`)
- GROUP BY and aggregates — `db-sql-groupby` (`070-sql-groupby.md`)

### Part 4: Design and integrity

- Normalization — 1NF, 2NF, 3NF — `db-normalization` (`080-normalization.md`)
- Constraints and indexes — `db-constraints-indexes` (`090-constraints-indexes.md`)
- Transactions and ACID — `db-transactions` (`100-transactions.md`)

### Part 5: Case study and practice

- Mini project — library issue system — `db-mini-library` (`110-mini-library.md`)
- Practice — 10 DBMS drills — `db-practice` (`120-practice.md`)

## Lessons


---

## Start here — DBMS on your syllabus

A **database management system (DBMS)** stores college data safely: student marks, fee receipts, library issues. You will read ER diagrams in notes, write **SQL** in labs, and answer **normal forms** and **ACID** in vivas. DBMS is also one of the three "core subjects" (with OS and Networks) that campus interview panels ask about after coding rounds.

## What you will cover

| Part | Topics |
|---|---|
| Concepts | Tables, keys, ER to relational |
| SQL | SELECT, JOIN, GROUP BY |
| Design | 1NF–3NF, constraints, indexes |
| Safety | Transactions, mini library case |

## Why not just use files?

Imagine Sunrise Institute keeps fee records in one text file per student. Problems appear quickly:

- **Redundancy** — the student's name is typed again in every file, and one copy gets misspelt.
- **No rules** — nothing stops someone typing a negative fee.
- **No sharing** — two clerks editing the same file overwrite each other.
- **No recovery** — a power cut mid-save corrupts the file.

A DBMS solves each of these with schemas, constraints, locking and logging. You will meet every one of those words in this course.

## Practice for free

| Tool | Use |
|---|---|
| **SQLite** on Mac | `sqlite3` in Terminal (already installed) |
| **DB Browser for SQLite** | Free GUI to run queries |
| **PostgreSQL / MySQL** | Later in college labs (SQL ideas are the same) |

Paste lesson samples into a file `demo.sql` and run: `sqlite3 :memory: < demo.sql`

## Your first query

```sql
CREATE TABLE hostel_fee (roll INTEGER, amount INTEGER);
INSERT INTO hostel_fee VALUES (101, 42000), (102, 38500), (103, 42000);
SELECT COUNT(*), SUM(amount) FROM hostel_fee;
```

```output
3|122500
```

How it runs, step by step:

1. `CREATE TABLE` defines the shape: two integer columns.
2. `INSERT` adds three rows (one per student).
3. `SELECT` asks a question; SQLite prints each result row with `|` between columns.

> warn: A common beginner mistake is forgetting the semicolon at the end of a statement. `sqlite3` then waits for more input and seems to "hang". End every statement with `;`.

> tip: In exams, draw the **table** first, then write SQL. Interviewers care that you can explain **why** a key exists, not only the syntax.

?? DBMS mainly helps with? | Drawing logos | Storing and querying data safely* | Compiling C code | Persistence, sharing and rules on the data.
?? sqlite3 :memory: means? | Data saved on USB | Temporary DB in RAM for practice* | Only for MySQL | The database disappears when sqlite3 exits, which is fine for practice.
?? Two clerks overwrite each other's edits in a shared text file. Which DBMS feature prevents this? | Indexes | Concurrency control (locking)* | Normal forms | Locking lets many users work on shared data without lost updates.

Q: Why is DBMS a separate subject from programming?
A: Apps change languages; data outlives code. You need schema design, concurrent access, and recovery — skills every backend role expects.
T: Start here

Q: Name three problems of a file-based system that a DBMS solves.
A: Data redundancy and inconsistency, no integrity rules, and no safe concurrent access or crash recovery.
T: Start here


---

## Files vs tables — the relational model

Storing marks in a **text file** works for one student. For thousands of rows, you need **tables**: named columns with types, and **rows** as records. Two-mark questions like "define tuple, degree and cardinality" come straight from this lesson.

## One row = one fact

| roll | name | branch | marks |
|---|---|---|---|
| 101 | Anita | CSE | 78 |
| 102 | Rohan | ECE | 65 |
| 103 | Meera | CSE | 91 |

**Schema** = table name + column names + types. **Instance** = the rows at this moment.

## Exam vocabulary

| Formal term | Everyday term | In the table above |
|---|---|---|
| Relation | Table | student |
| Tuple | Row | (101, Anita, CSE, 78) |
| Attribute | Column | branch |
| Domain | Allowed values | marks: integers 0–100 |
| Degree | Number of columns | 4 |
| Cardinality | Number of rows | 3 |

Worked check: adding a column `email` makes the degree 5; admitting two more students makes the cardinality 5. Degree changes with the schema, cardinality changes with the instance.

## Properties of a relation

- Every cell holds one **atomic** value (no lists inside a cell).
- No two rows are exactly the same.
- Row order and column order carry no meaning.
- All values in a column come from the same domain.

## Why relations (tables) win

| Idea | Benefit |
|---|---|
| Fixed columns | Every row has the same shape — easy to validate |
| No duplicate column names | Unlike wide Excel sheets |
| SQL algebra | Combine tables with JOIN instead of copy-paste |

```sql
CREATE TABLE student (
  roll INTEGER PRIMARY KEY,
  name TEXT NOT NULL,
  branch TEXT
);
INSERT INTO student VALUES (101, 'Anita', 'CSE');
SELECT branch FROM student WHERE roll = 101;
```

```output
CSE
```

Count the cardinality and see the degree with SQL:

```sql
CREATE TABLE student (roll INTEGER PRIMARY KEY, name TEXT, branch TEXT, marks INTEGER);
INSERT INTO student VALUES (101, 'Anita', 'CSE', 78), (102, 'Rohan', 'ECE', 65), (103, 'Meera', 'CSE', 91);
SELECT COUNT(*) FROM student;
SELECT COUNT(*) FROM pragma_table_info('student');
```

```output
3
4
```

> warn: A **spreadsheet** is not a DBMS. It lacks strict types, multi-user locking, and query optimization — fine for personal lists, risky for fees.

> tip: Students often swap **degree** and **cardinality**. Remember "**c**ardinality = **c**ount of rows".

?? A relation in DBMS is usually? | A JOIN keyword | A table* | Only an ER box | Codd's relational model calls a table a relation.
?? PRIMARY KEY on roll means? | Fast colour | Unique row id* | Optional nickname | Each roll appears once.
?? A table has 6 columns and 40 rows. Its degree is? | 40 | 6* | 240 | Degree is the number of attributes (columns).

Q: What is the difference between schema and instance?
A: Schema is the structure (columns and types); instance is the current data rows. Altering schema is rare; instance changes every admission season.
T: Relational model


---

## ER model — entities, attributes, relationships

Before SQL, lecturers draw an **entity–relationship (ER) diagram**: rectangles for **entities**, ovals for **attributes**, diamonds for **relationships**. A 10-mark question usually says "draw the ER diagram for a college library and convert it to tables" — this lesson covers both halves.

## College library example

| Symbol | Meaning | Example |
|---|---|---|
| Entity | Thing you store | STUDENT, BOOK |
| Attribute | Property | roll, title |
| Relationship | Link | ISSUE (student borrows book) |

**Cardinality** (exam favourite):

| Notation | Meaning |
|---|---|
| 1:1 | One student ↔ one ID card |
| 1:N | One department → many students |
| M:N | Many students ↔ many courses (needs bridge table) |

## Kinds of attributes

| Attribute type | Drawn as | Example |
|---|---|---|
| Key | Underlined name in oval | roll |
| Composite | Oval with child ovals | name → first, last |
| Multivalued | Double oval | phone numbers |
| Derived | Dashed oval | age (from date of birth) |

## Converting ER to tables (step by step)

1. Each **strong entity** becomes a table; its key becomes the primary key.
2. For a **1:N** relationship, put the key of the "1" side as a **foreign key** in the "N" side table.
3. For an **M:N** relationship, create a **bridge table** holding both keys; the pair is its primary key.
4. A **multivalued** attribute becomes its own table, e.g. `phone(roll, phone_no)`.
5. A **weak entity** becomes a table whose key is (owner's key + partial key).

## Map M:N to tables

Students take many subjects; each subject has many students → table **enrollment(student_roll, subject_code)** with both as foreign keys.

```sql
CREATE TABLE subject (code TEXT PRIMARY KEY, title TEXT);
CREATE TABLE enrollment (
  student_roll INTEGER,
  subject_code TEXT,
  PRIMARY KEY (student_roll, subject_code)
);
INSERT INTO subject VALUES ('CS101', 'DBMS');
INSERT INTO enrollment VALUES (101, 'CS101');
SELECT title FROM subject s
  JOIN enrollment e ON s.code = e.subject_code
  WHERE e.student_roll = 101;
```

```output
DBMS
```

## Map 1:N to tables

One department has many students, so `dept_id` goes into the student table (rule 2):

```sql
CREATE TABLE department (dept_id INTEGER PRIMARY KEY, name TEXT);
CREATE TABLE student (roll INTEGER PRIMARY KEY, name TEXT, dept_id INTEGER REFERENCES department(dept_id));
INSERT INTO department VALUES (1, 'CSE'), (2, 'ECE');
INSERT INTO student VALUES (101, 'Anita', 1), (102, 'Rohan', 2), (103, 'Meera', 1);
SELECT d.name, COUNT(*) FROM department d JOIN student s ON s.dept_id = d.dept_id GROUP BY d.name ORDER BY d.name;
```

```output
CSE|2
ECE|1
```

> warn: A common mistake is putting the foreign key on the "1" side (a `student_roll` column in department). One department would then need many values in one cell, which breaks 1NF.

> note: Weak entities (depends on another key, e.g. room **number** inside a **hostel**) show up in university papers — draw the weak entity as a double rectangle and the identifying relationship as a double diamond; underline the partial key (room number) with a dashed line.

?? M:N between Student and Course becomes? | One wide table with repeating groups | Enrollment bridge table* | Delete one entity | A bridge table avoids multi-valued columns.
?? Diamond shape in ER is? | Attribute | Relationship* | Primary key | Diamonds link entities.
?? In a 1:N Department–Student relationship, the foreign key goes in? | department | student* | a new bridge table | The "many" side stores the key of the "one" side.

Q: Why draw ER before writing CREATE TABLE?
A: You spot missing entities, wrong cardinality, and redundant attributes early. Fixing a diagram is cheaper than migrating a production database.
T: ER model


---

## Keys — candidate, primary, foreign

A **key** uniquely identifies a row. Exams love naming **candidate**, **primary**, and **foreign** keys, and asking you to list all candidate keys of a given table. Get this right and normalization later becomes easy.

## Fee payment table

| pay_id | roll | amount | paid_on |
|---|---|---|---|
| 5001 | 101 | 12500 | 2026-06-01 |
| 5002 | 101 | 8000 | 2026-12-01 |

| Key type | Column | Rule |
|---|---|---|
| Candidate | pay_id | Uniquely identifies payment |
| Primary | pay_id | Chosen candidate key for the table |
| Foreign | roll | Must exist in student(roll) |

## All key types in one table

| Key | Definition |
|---|---|
| Super key | Any set of columns that identifies a row uniquely |
| Candidate key | A super key with no extra column (minimal) |
| Primary key | The one candidate key you choose; no NULLs |
| Alternate key | Candidate keys not chosen as primary |
| Composite key | A key made of two or more columns |
| Foreign key | Column whose values must match a key in another table |

## Worked example: find the keys

Table `student(roll, email, name, branch)`. Every student has a unique roll and a unique email; names and branches can repeat.

| Column set | Unique? | Minimal? | Verdict |
|---|---|---|---|
| {roll} | yes | yes | Candidate key |
| {email} | yes | yes | Candidate key |
| {roll, name} | yes | no (roll alone works) | Super key only |
| {name, branch} | no | — | Not a key |

Choose `roll` as primary; `email` becomes the alternate key.

```sql
CREATE TABLE student (roll INTEGER PRIMARY KEY, name TEXT);
CREATE TABLE fee_payment (
  pay_id INTEGER PRIMARY KEY,
  roll INTEGER NOT NULL,
  amount REAL NOT NULL,
  FOREIGN KEY (roll) REFERENCES student(roll)
);
INSERT INTO student VALUES (101, 'Anita');
INSERT INTO fee_payment VALUES (5001, 101, 12500.0);
SELECT SUM(amount) FROM fee_payment WHERE roll = 101;
```

```output
12500.0
```

## Catching an orphan row

SQLite checks foreign keys only after `PRAGMA foreign_keys = ON;`. With it off, a bad row slips in, and `PRAGMA foreign_key_check` reports it (table, rowid, parent table, constraint number):

```sql
CREATE TABLE student (roll INTEGER PRIMARY KEY, name TEXT);
CREATE TABLE fee_payment (pay_id INTEGER PRIMARY KEY, roll INTEGER REFERENCES student(roll), amount REAL);
INSERT INTO student VALUES (101, 'Anita');
INSERT INTO fee_payment VALUES (5001, 101, 12500.0), (5002, 999, 8000.0);
PRAGMA foreign_key_check;
```

```output
fee_payment|5002|student|0
```

> warn: Inserting fee for roll **999** without a student row should **fail** referential integrity — that is the point of a foreign key. In SQLite, forgetting `PRAGMA foreign_keys = ON;` is the common mistake that lets it through.

> tip: For "list all candidate keys" questions, test each small column set for uniqueness first, then drop any set that contains a smaller key.

?? Foreign key roll references? | fee_payment primary key | student(roll)* | Any integer | The parent row must exist.
?? Candidate key is? | Any indexed column | Minimal set identifying a row uniquely* | Only PRIMARY KEY | There can be several candidates.
?? In student(roll, email, name), {roll, name} is? | A candidate key | A super key but not a candidate key* | A foreign key | roll alone is already unique, so the set is not minimal.

Q: Can a table have two primary keys?
A: No — only one primary key (which may be **composite**, e.g. PRIMARY KEY (student_roll, subject_code)).
T: Keys


---

## SQL — SELECT, WHERE, ORDER BY

**SQL** reads and changes data. Start with **SELECT** — it never deletes rows by itself (safe to practice). Almost every lab exam starts with "display the details of students whose…", so this is the query you will write most.

## Filter canteen bills above ₹100

```sql
CREATE TABLE canteen_bill (
  bill_id INTEGER PRIMARY KEY,
  roll INTEGER,
  items TEXT,
  total REAL
);
INSERT INTO canteen_bill VALUES (1, 101, 'dosa+chai', 85.0);
INSERT INTO canteen_bill VALUES (2, 102, 'thali', 120.0);
INSERT INTO canteen_bill VALUES (3, 101, 'snacks', 45.0);
SELECT roll, total FROM canteen_bill
  WHERE total > 100
  ORDER BY total DESC;
```

```output
102|120.0
```

| Clause | Job |
|---|---|
| WHERE | Filter rows |
| ORDER BY | Sort (DESC = high first) |
| DISTINCT | Remove duplicate values |
| LIMIT | Keep only the first N rows |

## Operators you will use in WHERE

| Operator | Example | Keeps rows where |
|---|---|---|
| `=`, `<>` | `roll <> 101` | roll is not 101 |
| `BETWEEN` | `total BETWEEN 50 AND 100` | 50 ≤ total ≤ 100 (both ends included) |
| `IN` | `roll IN (101, 103)` | roll is 101 or 103 |
| `LIKE` | `items LIKE 'd%'` | items starts with d |
| `IS NULL` | `items IS NULL` | items is missing |

## How the DBMS runs a SELECT

1. **FROM** — pick the table.
2. **WHERE** — drop rows that fail the condition.
3. **SELECT** — keep only the listed columns.
4. **ORDER BY** — sort what is left.
5. **LIMIT** — cut to N rows.

This order explains why a column alias created in SELECT cannot be used inside WHERE: WHERE runs first.

```sql
CREATE TABLE canteen_bill (
  bill_id INTEGER PRIMARY KEY,
  roll INTEGER,
  items TEXT,
  total REAL
);
INSERT INTO canteen_bill VALUES (1, 101, 'dosa+chai', 85.0);
INSERT INTO canteen_bill VALUES (2, 102, 'thali', 120.0);
INSERT INTO canteen_bill VALUES (3, 101, 'snacks', 45.0);
INSERT INTO canteen_bill VALUES (4, 103, 'dosa', 60.0);
SELECT DISTINCT roll FROM canteen_bill ORDER BY roll;
SELECT bill_id, items FROM canteen_bill WHERE total BETWEEN 50 AND 100 AND items LIKE 'd%' ORDER BY bill_id;
SELECT items FROM canteen_bill ORDER BY total DESC LIMIT 2;
```

```output
101
102
103
1|dosa+chai
4|dosa
thali
dosa+chai
```

Trace the second query: bill 1 (85, starts with d) passes; bill 2 (120) fails BETWEEN; bill 3 (45) fails BETWEEN; bill 4 (60, starts with d) passes. The third query sorts 120, 85, 60, 45 and keeps the top two.

> warn: Writing `WHERE items = NULL` returns nothing, even for missing values, because any comparison with NULL is unknown. Always write `IS NULL` or `IS NOT NULL`.

> tip: `SELECT *` is fine in class; in projects list column names so schema changes do not break hidden code.

?? WHERE total > 100 keeps? | All rows | Rows with total above 100* | Only roll 101 | The condition filters rows before display.
?? ORDER BY total DESC sorts? | Oldest bills first | Highest total first* | Random | DESC means descending.
?? total BETWEEN 50 AND 100 includes a bill of exactly 100? | No | Yes, both ends are included* | Only in MySQL | BETWEEN is inclusive on both sides.

Q: Is SQL a programming language?
A: It is a **declarative** query language — you say what data you want; the DBMS plans how to fetch it.
T: SQL


---

## SQL JOIN — combine tables

Real data lives in **multiple tables**. **JOIN** matches rows on a key — usually a foreign key. Lab exams and placement tests both ask "find students who have not paid" or "show name with marks", and both need a join.

## Student name with marks

```sql
CREATE TABLE student (roll INTEGER PRIMARY KEY, name TEXT);
CREATE TABLE marks (roll INTEGER PRIMARY KEY, score INTEGER);
INSERT INTO student VALUES (101, 'Anita'), (102, 'Rohan');
INSERT INTO marks VALUES (101, 78), (102, 65);
SELECT s.name, m.score
FROM student s
INNER JOIN marks m ON s.roll = m.roll
ORDER BY m.score DESC;
```

```output
Anita|78
Rohan|65
```

| Join | Keeps rows when |
|---|---|
| INNER | Match exists in **both** tables |
| LEFT | All from left; nulls if no match on right |
| CROSS | Every left row with every right row |
| Self join | Table joined with itself (e.g. student and their mentor, both in student) |

## How a join works (step by step)

1. Take each row of the left table.
2. Find right-table rows where the ON condition is true.
3. INNER: output one combined row per match; no match means no output.
4. LEFT: if there is no match, still output the left row with NULLs on the right.

```sql
CREATE TABLE student (roll INTEGER PRIMARY KEY, name TEXT);
CREATE TABLE optional_lab (roll INTEGER, lab_name TEXT);
INSERT INTO student VALUES (101, 'Anita'), (102, 'Rohan');
INSERT INTO optional_lab VALUES (101, 'IoT');
SELECT s.name, o.lab_name
FROM student s
LEFT JOIN optional_lab o ON s.roll = o.roll
ORDER BY s.roll;
```

```output
Anita|IoT
Rohan|
```

## Finding the missing ones

"Students who have **not** paid the exam fee" is a LEFT JOIN followed by a NULL test (an **anti-join**):

```sql
CREATE TABLE student (roll INTEGER PRIMARY KEY, name TEXT);
CREATE TABLE exam_fee (roll INTEGER, amount INTEGER);
INSERT INTO student VALUES (101, 'Anita'), (102, 'Rohan'), (103, 'Meera');
INSERT INTO exam_fee VALUES (101, 1500), (103, 1500);
SELECT s.name FROM student s
LEFT JOIN exam_fee f ON s.roll = f.roll
WHERE f.roll IS NULL;
```

```output
Rohan
```

## Worked count: how many rows?

| Query | Left rows | Right rows | Result rows |
|---|---|---|---|
| CROSS JOIN | 3 students | 4 labs | 3 × 4 = 12 |
| INNER JOIN, each student in exactly 1 lab | 3 | 4 | 3 |
| LEFT JOIN, 1 student in no lab, others in 1 | 3 | 4 | 3 (one with NULLs) |

> warn: Joining without `ON` creates a **Cartesian product** (every row with every row) — never do that on fee tables with lakhs of rows.

> tip: Always prefix columns with a table alias (`s.roll`, `f.roll`). In an exam answer it shows exactly which table each column comes from, and it avoids "ambiguous column" errors.

?? INNER JOIN on roll returns? | Students without marks | Students who have marks rows* | Duplicate students | Only matching keys are kept.
?? LEFT JOIN keeps students? | Only with labs | All students; lab null if missing* | Neither table | It preserves the left side.
?? A CROSS JOIN of a 5-row table with an 8-row table returns how many rows? | 13 | 40* | 8 | Every row pairs with every row: 5 × 8.

Q: When do you need a bridge table?
A: For **many-to-many** links (students ↔ clubs). The bridge holds pairs of foreign keys.
T: SQL

Q: How do you find rows in one table that have no match in another?
A: LEFT JOIN the second table and keep rows where its key IS NULL. NOT EXISTS with a subquery gives the same result.
T: SQL


---

## GROUP BY and aggregates

**Aggregate** functions summarise many rows: `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`. Use **GROUP BY** when you want one result **per group**. Reports like "total fee collected per branch" or "branches with more than 60 students" are always GROUP BY questions.

## Average marks per branch

```sql
CREATE TABLE result (
  roll INTEGER,
  branch TEXT,
  score INTEGER
);
INSERT INTO result VALUES (1, 'CSE', 80), (2, 'CSE', 70), (3, 'ECE', 90);
SELECT branch, AVG(score) AS avg_score
FROM result
GROUP BY branch
ORDER BY branch;
```

```output
CSE|75.0
ECE|90.0
```

## What GROUP BY does (worked step table)

| Step | Rows after the step |
|---|---|
| 1. FROM result | (1, CSE, 80), (2, CSE, 70), (3, ECE, 90) |
| 2. GROUP BY branch | CSE: {80, 70} — ECE: {90} |
| 3. AVG per group | CSE: (80 + 70) / 2 = 75.0 — ECE: 90 / 1 = 90.0 |
| 4. ORDER BY branch | CSE first, then ECE |

## Aggregate cheat sheet

| Function | Returns | NULLs |
|---|---|---|
| `COUNT(*)` | Number of rows | Counted |
| `COUNT(col)` | Number of non-NULL values | Skipped |
| `SUM`, `AVG` | Total, mean | Skipped |
| `MIN`, `MAX` | Smallest, largest | Skipped |

**HAVING** filters **groups** (like WHERE, but after grouping):

```sql
CREATE TABLE result (
  roll INTEGER,
  branch TEXT,
  score INTEGER
);
INSERT INTO result VALUES (1, 'CSE', 80), (2, 'CSE', 70), (3, 'ECE', 90);
SELECT branch, COUNT(*) AS cnt
FROM result
GROUP BY branch
HAVING COUNT(*) >= 2;
```

```output
CSE|2
```

## NULLs change COUNT and AVG

Meera was absent, so her score is NULL:

```sql
CREATE TABLE result (roll INTEGER, branch TEXT, score INTEGER);
INSERT INTO result VALUES (1, 'CSE', 80), (2, 'CSE', 70), (4, 'CSE', NULL);
SELECT COUNT(*), COUNT(score), SUM(score), AVG(score) FROM result;
```

```output
3|2|150|75.0
```

Three rows exist, but only two scores. AVG is 150 / 2 = 75.0, not 150 / 3 = 50.0, because the NULL is skipped.

> warn: `WHERE COUNT(*) >= 2` is an error. WHERE runs before groups exist, so aggregates belong in **HAVING**. Use WHERE for row conditions (`score > 40`) and HAVING for group conditions.

> note: Every column in SELECT must either be in **GROUP BY** or inside an aggregate — otherwise the DBMS does not know which row's value to show.

?? AVG(score) with GROUP BY branch gives? | One number for whole table | One average per branch* | Only CSE | Rows are partitioned by branch.
?? HAVING vs WHERE? | Same thing | HAVING filters groups after GROUP BY* | HAVING before WHERE | WHERE filters rows first.
?? Scores are 80, 70 and NULL. What does AVG(score) return? | 50.0 | 75.0* | NULL | AVG skips NULLs, so it is 150 divided by 2.

Q: Why use COUNT(*) instead of COUNT(column)?
A: `COUNT(*)` counts rows; `COUNT(column)` ignores NULLs in that column — pick based on whether NULL means "unknown" or "not applicable".
T: SQL


---

## Normalization — 1NF, 2NF, 3NF

**Normalization** removes redundancy so updates do not contradict each other. University exams ask you to decompose tables, usually for 10 marks, and the marks go to the **steps**, not just the final tables.

## Why redundancy hurts: three anomalies

| Anomaly | Example in a combined student–hostel table |
|---|---|
| Update | Warden of Block A changes; you must edit 200 student rows, miss one, and data disagrees |
| Insert | A new Block D cannot be stored until a student is allotted to it |
| Delete | The last student of Block C leaves; the warden's name disappears too |

## Bad table (violates 1NF)

| roll | name | phones |
|---|---|---|
| 101 | Anita | 98765, 91234 |

Multiple phones in one cell → not **atomic** → not **1NF**. Fix: `phone(roll, phone_no)` one phone per row.

## Partial dependency → 2NF

Table `(student_roll, subject_code, subject_name, marks)` with composite key `(student_roll, subject_code)`.

`subject_name` depends only on `subject_code`, which is part of the key, not the whole key → move it to `subject(code, name)`. Partial dependency can only happen when the key has two or more columns.

## Transitive dependency → 3NF

If `roll → hostel_block` and `hostel_block → city`, store `hostel(block, city)` separately so city is not repeated per student.

## Full worked decomposition

Start: `exam(roll, name, subject_code, subject_name, marks, hostel_block, warden)`, key `(roll, subject_code)`.

Functional dependencies: `roll → name, hostel_block`; `subject_code → subject_name`; `(roll, subject_code) → marks`; `hostel_block → warden`.

| Step | Problem found | Tables after the step |
|---|---|---|
| 1NF | All cells already atomic | exam (unchanged) |
| 2NF | name, hostel_block, warden depend on roll only; subject_name on subject_code only | student(roll, name, hostel_block, warden), subject(subject_code, subject_name), marks(roll, subject_code, marks) |
| 3NF | In student, roll → hostel_block → warden is transitive | student(roll, name, hostel_block), hostel(hostel_block, warden), subject, marks |

Four tables, each fact stored once. A JOIN rebuilds the original view:

```sql
CREATE TABLE hostel (hostel_block TEXT PRIMARY KEY, warden TEXT);
CREATE TABLE student (roll INTEGER PRIMARY KEY, name TEXT, hostel_block TEXT REFERENCES hostel(hostel_block));
CREATE TABLE subject (subject_code TEXT PRIMARY KEY, subject_name TEXT);
CREATE TABLE marks (roll INTEGER, subject_code TEXT, marks INTEGER, PRIMARY KEY (roll, subject_code));
INSERT INTO hostel VALUES ('A', 'Mr Rao'), ('B', 'Ms Iyer');
INSERT INTO student VALUES (101, 'Anita', 'A'), (102, 'Rohan', 'B');
INSERT INTO subject VALUES ('DB', 'DBMS'), ('OS', 'Operating Systems');
INSERT INTO marks VALUES (101, 'DB', 88), (101, 'OS', 74), (102, 'DB', 69);
UPDATE hostel SET warden = 'Mr Khan' WHERE hostel_block = 'A';
SELECT s.name, sub.subject_name, m.marks, h.warden
FROM marks m
JOIN student s ON m.roll = s.roll
JOIN subject sub ON m.subject_code = sub.subject_code
JOIN hostel h ON s.hostel_block = h.hostel_block
ORDER BY s.roll, sub.subject_code;
```

```output
Anita|DBMS|88|Mr Khan
Anita|Operating Systems|74|Mr Khan
Rohan|DBMS|69|Ms Iyer
```

Changing the Block A warden touched **one** row, yet both of Anita's rows show the new name — the update anomaly is gone.

> warn: Over-normalizing tiny class projects is painful. For exams, **show the steps**; for hacks, stop at 3NF unless you need history tables.

> tip: In the exam, write the functional dependencies first, then mark each one as "full", "partial" or "transitive". The decomposition follows directly from that list.

?? 1NF requires? | No NULLs | Atomic column values* | Only numbers | No multi-valued cells.
?? 3NF removes? | All joins | Transitive non-key dependencies* | Primary keys | Chains like A → B → C are broken up.
?? Key is (roll, subject_code) and subject_code → subject_name. Which form is violated? | 1NF | 2NF* | Only BCNF | A non-key column depends on part of the composite key.

Q: BCNF vs 3NF in one line?
A: BCNF is stricter — every determinant must be a **candidate key**; used when anomalies remain after 3NF.
T: Normalization


---

## Constraints and indexes

**Constraints** enforce rules; **indexes** speed up lookups (think index at the back of a textbook). A results portal that accepts 105 out of 100, or takes ten seconds to find one roll number, fails on both counts — this lesson fixes both.

## Common constraints

| Constraint | Example |
|---|---|
| NOT NULL | name must be present |
| UNIQUE | email used once |
| CHECK | marks between 0 and 100 |
| DEFAULT | status 'active' |
| PRIMARY KEY | roll identifies the row |
| FOREIGN KEY | roll must exist in student |

```sql
CREATE TABLE exam_marks (
  roll INTEGER NOT NULL,
  subject TEXT NOT NULL,
  marks INTEGER NOT NULL CHECK (marks BETWEEN 0 AND 100),
  PRIMARY KEY (roll, subject)
);
INSERT INTO exam_marks VALUES (101, 'DBMS', 78);
INSERT INTO exam_marks VALUES (101, 'OS', 82);
SELECT subject, marks FROM exam_marks WHERE roll = 101 ORDER BY subject;
```

```output
DBMS|78
OS|82
```

## Watching constraints reject rows

`INSERT OR IGNORE` is SQLite's way to skip a row that breaks a constraint instead of stopping with an error, so you can see which rows survive:

```sql
CREATE TABLE exam_marks (
  roll INTEGER NOT NULL,
  subject TEXT NOT NULL,
  marks INTEGER NOT NULL CHECK (marks BETWEEN 0 AND 100),
  status TEXT DEFAULT 'final',
  PRIMARY KEY (roll, subject)
);
INSERT OR IGNORE INTO exam_marks (roll, subject, marks) VALUES (101, 'DBMS', 78);
INSERT OR IGNORE INTO exam_marks (roll, subject, marks) VALUES (101, 'DBMS', 90);
INSERT OR IGNORE INTO exam_marks (roll, subject, marks) VALUES (102, 'DBMS', 105);
INSERT OR IGNORE INTO exam_marks (roll, subject, marks) VALUES (103, 'DBMS', NULL);
SELECT roll, marks, status FROM exam_marks;
```

```output
101|78|final
```

| Row tried | Result | Reason |
|---|---|---|
| (101, DBMS, 78) | Stored | Passes every rule; status gets DEFAULT 'final' |
| (101, DBMS, 90) | Skipped | Same composite primary key |
| (102, DBMS, 105) | Skipped | CHECK fails |
| (103, DBMS, NULL) | Skipped | NOT NULL fails |

## Index for fast lookup by roll

```sql
CREATE TABLE attendance (
  id INTEGER PRIMARY KEY,
  roll INTEGER,
  present INTEGER
);
CREATE INDEX idx_att_roll ON attendance(roll);
INSERT INTO attendance VALUES (1, 101, 1), (2, 102, 0);
SELECT present FROM attendance WHERE roll = 101;
```

```output
1
```

## Why an index is faster (worked numbers)

An index keeps roll values **sorted** (a B-tree), so the DBMS can search it like a dictionary instead of reading every row.

| Rows in attendance | Full scan: rows checked (worst) | Sorted search: about log₂(rows) steps |
|---|---|---|
| 1,000 | 1,000 | 10 (2¹⁰ = 1,024) |
| 1,00,000 | 1,00,000 | 17 (2¹⁷ = 1,31,072) |

The price: every INSERT, UPDATE and DELETE must also update the index, and the index uses extra disk space.

> warn: A second `INSERT` with the same `(roll, subject)` in `exam_marks` **fails** — the composite primary key stops double entry of marks.

> tip: Index columns that appear in WHERE and JOIN conditions on big tables. Do not index every column: a tiny table or a column with only two values (like `present`) gains almost nothing.

?? CHECK (marks BETWEEN 0 AND 100) rejects? | NULL marks | marks = 105* | roll 101 | It is a domain rule on the column.
?? Index on roll helps? | DELETE faster only | SELECT … WHERE roll = ? faster* | Removes duplicates | The B-tree gives a short lookup path.
?? About how many steps does a sorted search need for 1,00,000 rows? | 1,00,000 | About 17* | About 1,000 | 2 to the power 17 is 1,31,072, just above 1,00,000.

Q: Primary key vs UNIQUE?
A: Primary key is the main identifier (one per table, NOT NULL implied in most DBMS). UNIQUE allows NULLs (SQLite and PostgreSQL accept many NULL rows; SQL Server allows only one) but still enforces uniqueness on non-null values.
T: Constraints


---

## Transactions and ACID

A **transaction** groups steps into one unit: either **all succeed** or **none** stick. Campus fee transfer from wallet to college account must not leave money in limbo. "Explain ACID with an example" is one of the most repeated viva and interview questions in DBMS.

## ACID (viva table)

| Letter | Meaning | Exam one-liner |
|---|---|---|
| A | Atomicity | All or nothing |
| C | Consistency | Rules (constraints) stay true |
| I | Isolation | Concurrent txs do not break each other |
| D | Durability | Committed data survives crash |

```sql
CREATE TABLE wallet (
  roll INTEGER PRIMARY KEY,
  balance REAL NOT NULL CHECK (balance >= 0)
);
INSERT INTO wallet VALUES (101, 500.0), (102, 200.0);
BEGIN TRANSACTION;
UPDATE wallet SET balance = balance - 150 WHERE roll = 101;
UPDATE wallet SET balance = balance + 150 WHERE roll = 102;
COMMIT;
SELECT balance FROM wallet WHERE roll = 101;
```

```output
350.0
```

Consistency check: before, 500 + 200 = 700; after, 350 + 350 = 700. Money moved, total unchanged.

**ROLLBACK** undoes work since `BEGIN` when something fails.

```sql
CREATE TABLE wallet (
  roll INTEGER PRIMARY KEY,
  balance REAL NOT NULL CHECK (balance >= 0)
);
INSERT INTO wallet VALUES (201, 50.0);
BEGIN TRANSACTION;
UPDATE wallet SET balance = balance - 10 WHERE roll = 201;
ROLLBACK;
SELECT balance FROM wallet WHERE roll = 201;
```

```output
50.0
```

## Lost update — a worked schedule

Hostel mess has 10 dinner coupons left. Two clerks sell one coupon each at the same time, with no isolation:

| Time | Clerk T1 | Clerk T2 | coupons in DB |
|---|---|---|---|
| t1 | read coupons = 10 | | 10 |
| t2 | | read coupons = 10 | 10 |
| t3 | write 10 − 1 = 9 | | 9 |
| t4 | | write 10 − 1 = 9 | 9 |

Two coupons were sold but the count fell by only 1 — T2 overwrote T1's update. A serial order (T1 fully, then T2) gives 8, the correct answer.

## Isolation levels and the problems they stop

| Level | Dirty read | Non-repeatable read | Phantom read |
|---|---|---|---|
| Read uncommitted | possible | possible | possible |
| Read committed | prevented | possible | possible |
| Repeatable read | prevented | prevented | possible |
| Serializable | prevented | prevented | prevented |

This is the SQL standard table; individual DBMS products often prevent more than the minimum.

> warn: Forgetting `COMMIT` is a classic lab mistake. In many clients the changes stay invisible to other users and are rolled back when you close the session.

> note: Real DBMS expose isolation levels (READ COMMITTED, SERIALIZABLE). Interview tip: **lost update** and **dirty read** are fixed by choosing a stricter level, with a small speed cost.

?? COMMIT means? | Undo everything | Save all changes in transaction* | Lock table forever | It makes the updates permanent.
?? Atomicity is? | All steps complete or none* | Always parallel | No indexes | A failure rolls everything back.
?? In the coupon schedule, what should the final count be if both sales are kept? | 9 | 8* | 10 | Two coupons sold from 10 leaves 8; 9 is the lost-update result.

Q: Give an example where isolation matters.
A: Two clerks updating the same seat map for a train booking — without isolation both might sell the same berth.
T: Transactions


---

## Mini project — library issue system

Design tables for a **college library**: members borrow books, one copy can be issued once at a time. This is the most common DBMS mini project in second year, and a design you can explain in an interview in two minutes.

## Design steps

1. **List entities**: member, book (a title), copy (a physical book on the shelf), issue (a loan).
2. **Find relationships**: one book has many copies (1:N); a member borrows many copies over time (M:N through issue).
3. **Choose keys**: member_id, isbn, copy_id, issue_id.
4. **Check normal forms**: title is stored once in book, never in issue.
5. **Add rules**: a copy can appear in at most one active issue row.

## Schema (3NF sketch)

| Table | Purpose |
|---|---|
| member(member_id, name) | Students with card |
| book(isbn, title) | Catalog |
| copy(copy_id, isbn) | Physical copy |
| issue(issue_id, copy_id, member_id, issued_on) | Active loan |

```sql
CREATE TABLE member (member_id INTEGER PRIMARY KEY, name TEXT);
CREATE TABLE book (isbn TEXT PRIMARY KEY, title TEXT);
CREATE TABLE copy (copy_id INTEGER PRIMARY KEY, isbn TEXT REFERENCES book(isbn));
CREATE TABLE issue (
  issue_id INTEGER PRIMARY KEY,
  copy_id INTEGER UNIQUE,
  member_id INTEGER REFERENCES member(member_id),
  issued_on TEXT
);
INSERT INTO member VALUES (1, 'Anita');
INSERT INTO book VALUES ('978-1', 'Let Us C');
INSERT INTO copy VALUES (10, '978-1');
INSERT INTO issue VALUES (100, 10, 1, '2026-03-01');
SELECT m.name, b.title
FROM issue i
JOIN member m ON i.member_id = m.member_id
JOIN copy c ON i.copy_id = c.copy_id
JOIN book b ON c.isbn = b.isbn;
```

```output
Anita|Let Us C
```

## Three report queries

The librarian asks: how many copies are out, how many of each title are still on the shelf, and who has borrowed more than one book.

```sql
CREATE TABLE member (member_id INTEGER PRIMARY KEY, name TEXT);
CREATE TABLE book (isbn TEXT PRIMARY KEY, title TEXT);
CREATE TABLE copy (copy_id INTEGER PRIMARY KEY, isbn TEXT REFERENCES book(isbn));
CREATE TABLE issue (
  issue_id INTEGER PRIMARY KEY,
  copy_id INTEGER UNIQUE,
  member_id INTEGER REFERENCES member(member_id),
  issued_on TEXT
);
INSERT INTO member VALUES (1, 'Anita'), (2, 'Rohan');
INSERT INTO book VALUES ('978-1', 'Let Us C'), ('978-2', 'DBMS Notes');
INSERT INTO copy VALUES (10, '978-1'), (11, '978-2'), (12, '978-1'), (13, '978-2'), (14, '978-2');
INSERT INTO issue VALUES (100, 10, 1, '2026-03-01');
INSERT INTO issue VALUES (101, 11, 2, '2026-03-02');
INSERT INTO issue VALUES (102, 13, 2, '2026-03-04');
SELECT COUNT(*) AS on_loan FROM issue;
SELECT b.title, COUNT(*) AS on_shelf
FROM copy c
JOIN book b ON c.isbn = b.isbn
LEFT JOIN issue i ON i.copy_id = c.copy_id
WHERE i.issue_id IS NULL
GROUP BY b.title
ORDER BY b.title;
SELECT m.name, COUNT(*) FROM issue i JOIN member m ON i.member_id = m.member_id
GROUP BY m.name HAVING COUNT(*) > 1;
```

```output
3
DBMS Notes|1
Let Us C|1
Rohan|2
```

Check by hand: Let Us C has copies 10 and 12; 10 is issued, so 1 on shelf. DBMS Notes has copies 11, 13, 14; 11 and 13 are issued, so 1 on shelf. Rohan holds copies 11 and 13.

> warn: A common design mistake is one `book` table with a `quantity` column. You then cannot tell **which** physical copy Rohan has, or mark one damaged copy. Model each copy as its own row.

> tip: `copy_id UNIQUE` in issue enforces **one active row per physical copy** — simpler than storing return_date in beginners' labs (add `returned_on` when you learn UPDATE).

?? copy table links? | member to issue | physical copy to ISBN* | issue to title | 1:N — one book (ISBN) has many physical copies.
?? JOIN path for who borrowed which title? | issue → book only | issue → copy → book and issue → member* | member → book | The ISBN is reached only through copy.
?? Which query finds copies still on the shelf? | INNER JOIN copy with issue | LEFT JOIN issue and keep rows where issue_id IS NULL* | COUNT of issue rows | Unmatched copies are the ones not on loan.

Q: Why not store title in issue?
A: Title changes for editions; ISBN/copy id is stable. Normalization avoids repeating book details on every loan row.
T: Mini project


---

## Practice — 10 DBMS drills

Work on paper, SQLite, or DB Browser. Each problem targets a typical **internal** or **placement** question. Try every problem before you open the solutions — the marks in a university paper go to the steps you write, so practise writing them.

## Problems

1. Draw ER: Department (1) — (N) Student — (M) Club. List bridge table columns.
2. Given `employee(emp_id, name, dept_id)` and `dept(dept_id, dept_name)`, write SQL to list employees in **CSE** department.
3. Decompose table `(student_roll, subject, faculty_name, faculty_phone)` if faculty_phone depends only on faculty_name.
4. Compute **total fee** paid per student from `payment(student_roll, amount)` using GROUP BY.
5. Explain **lost update** with a ticket-booking example (two sentences).
6. Which normal form is broken if `city` is stored in a student row but city depends only on `pincode`?
7. Write CHECK constraint for exam `percentage` between 0 and 100.
8. Difference between **candidate key** and **super key** (one line each).
9. Index on `phone` column — when does it **not** help?
10. Viva: Why is **durability** not the same as **backup**?

## Hints

| # | Hint |
|---|---|
| 1 | M:N always needs a third table |
| 2 | INNER JOIN on dept_id, WHERE dept_name = 'CSE' |
| 3 | Find the dependency that does not start from the key |
| 4 | `SELECT student_roll, SUM(amount) … GROUP BY student_roll` |
| 5 | Two readers see the same old value |
| 6 | 3NF / BCNF style transitive dependency |
| 7 | `CHECK (... BETWEEN ... AND ...)` |
| 8 | Think "minimal" |
| 9 | Full table scan queries, tiny tables, or `%LIKE%` leading wildcard |
| 10 | Durability is about crashes, backup is about disasters |

> warn: The most common way to lose marks here is writing only the final answer. For problems 1, 3 and 6, list the dependencies or cardinalities first; examiners give step marks.

> tip: Run every SQL answer in `sqlite3 :memory:` with three or four made-up rows. If the output matches what you expected by hand, your query is right.

## Solutions

**1. ER to tables.** Department 1:N Student puts `dept_id` in student. Student M:N Club needs a bridge.

| Table | Columns | Key |
|---|---|---|
| department | dept_id, name | dept_id |
| student | roll, name, dept_id | roll; dept_id is a foreign key |
| club | club_id, club_name | club_id |
| membership (bridge) | roll, club_id | (roll, club_id); both foreign keys |

**2. Employees in CSE.**

```sql
CREATE TABLE dept (dept_id INTEGER PRIMARY KEY, dept_name TEXT);
CREATE TABLE employee (emp_id INTEGER PRIMARY KEY, name TEXT, dept_id INTEGER);
INSERT INTO dept VALUES (1, 'CSE'), (2, 'ECE');
INSERT INTO employee VALUES (10, 'Anita', 1), (11, 'Rohan', 2), (12, 'Kiran', 1);
SELECT e.name FROM employee e
JOIN dept d ON e.dept_id = d.dept_id
WHERE d.dept_name = 'CSE'
ORDER BY e.name;
```

```output
Anita
Kiran
```

**3. Decomposition.** Key: (student_roll, subject). Dependencies: (student_roll, subject) → faculty_name, and faculty_name → faculty_phone. The second is transitive (key → faculty_name → faculty_phone), so the table is not in 3NF.

| Step | Tables |
|---|---|
| Split off the transitive part | faculty(faculty_name, faculty_phone) |
| Keep the rest | teaches(student_roll, subject, faculty_name) |

Now a faculty member's phone is stored once, not once per student.

**4. Total fee per student.**

```sql
CREATE TABLE payment (student_roll INTEGER, amount INTEGER);
INSERT INTO payment VALUES (101, 12500), (101, 8000), (102, 15000), (103, 6000), (103, 6000);
SELECT student_roll, SUM(amount) AS total
FROM payment
GROUP BY student_roll
ORDER BY student_roll;
```

```output
101|20500
102|15000
103|12000
```

Check: 101 paid 12500 + 8000 = 20500; 103 paid 6000 + 6000 = 12000.

**5. Lost update.** Two agents both read "1 berth left" on the same train and each writes "0 left" after selling it, so two passengers hold one berth. The second write overwrote the first because the transactions were not isolated.

**6.** 3NF is broken. roll → pincode and pincode → city, so city depends on the key only transitively. Fix: student(roll, name, pincode) and pincode_area(pincode, city).

**7. CHECK constraint.**

```sql
CREATE TABLE result (roll INTEGER PRIMARY KEY, percentage REAL CHECK (percentage BETWEEN 0 AND 100));
INSERT OR IGNORE INTO result VALUES (101, 87.5);
INSERT OR IGNORE INTO result VALUES (102, 104.0);
INSERT OR IGNORE INTO result VALUES (103, 0);
SELECT roll, percentage FROM result ORDER BY roll;
```

```output
101|87.5
103|0.0
```

Row 102 (104 %) is rejected; 0 is allowed because BETWEEN includes both ends. SQLite stores 0 as 0.0 because the column is REAL.

**8.** Super key: any set of columns that uniquely identifies a row (extra columns allowed). Candidate key: a super key with no unnecessary column, so removing any column breaks uniqueness.

**9.** The index on phone does not help when: the table is tiny (scanning is already fast); the query is `phone LIKE '%4321'` (leading wildcard, so the sorted order cannot be used); a function wraps the column, such as `substr(phone, 1, 3) = '987'`; or the query returns most of the rows anyway.

**10.** Durability means a committed transaction survives a **crash** (power cut, process kill), achieved with a write-ahead log on the same server. A backup is a separate **copy** for disasters such as a dead disk, fire or accidental `DELETE`. A durable database with no backup still loses everything if its disk dies.

?? Bridge table for M:N contains? | Only one foreign key | Two foreign keys forming a pair* | No keys | This is the enrollment pattern.
?? GROUP BY with SUM(amount) returns? | One row overall | One total per student_roll* | Sorted index | Aggregates are computed per group.
?? Why does an index on phone not help phone LIKE '%4321'? | Phones are numbers | A leading wildcard stops use of the sorted order* | LIKE never uses indexes | The match could be anywhere, so every value must be checked.

Q: How do you prepare DBMS for interviews alongside coding?
A: Learn 5 stories: schema you designed, query you optimized, transaction bug you avoided, normalization example, and one real index trade-off.
T: Practice


# TAB 10 — Operating Systems (`cs-os`)

**Processes, scheduling, memory, synchronization and files — semester papers and interview favourites**

## Module map

### Part 1: Start here

- Start here — why OS matters — `os-start-here` (`010-start-here.md`)

### Part 2: Processes and CPU

- Kernel, user mode, and system calls — `os-os-role` (`020-os-role.md`)
- Processes and threads — `os-processes-threads` (`030-processes-threads.md`)
- Process states and scheduling queue — `os-process-states` (`040-process-states.md`)
- CPU scheduling — FCFS, SJF, Round Robin — `os-cpu-scheduling` (`050-cpu-scheduling.md`)

### Part 3: Memory and coordination

- Critical section, mutex, semaphore — `os-synchronization` (`060-synchronization.md`)
- Deadlock — conditions and avoidance — `os-deadlocks` (`070-deadlocks.md`)
- Paging — logical address to frame — `os-paging` (`080-paging.md`)
- Virtual memory — FIFO and LRU — `os-page-replacement` (`090-page-replacement.md`)

### Part 4: Storage and cases

- Files, directories, allocation — `os-file-systems` (`100-file-systems.md`)
- Mini case — print spooler queue — `os-mini-print-queue` (`110-mini-print-queue.md`)

### Part 5: Practice

- Practice — 10 OS drills — `os-practice` (`120-practice.md`)

## Lessons


---

## Start here — why OS matters

An **operating system (OS)** sits between your **apps** and **hardware**. It runs multiple college lab programs at once, shares one RAM chip fairly, and hides disk details behind files. In the semester paper OS carries some of the most scoring numericals, and in placements it is one of the three core subjects (with DBMS and Networks).

## What you will study

| Part | Exam topics |
|---|---|
| CPU | Processes, threads, scheduling |
| Memory | Paging, virtual memory, page replacement |
| Coordination | Mutex, semaphore, deadlock |
| Storage | Files, directories, allocation |

## One morning on your laptop

You open VS Code, a browser with lecture slides, and a music player. Behind the scenes the OS:

- creates a **process** for each app and gives each its own memory;
- switches the CPU between them many times a second (**scheduling**);
- moves rarely used pages of memory to disk when RAM is short (**virtual memory**);
- makes sure two apps saving the same file do not corrupt it (**synchronization**);
- turns "save notes.txt" into blocks on the SSD (**file system**).

Each bullet is one part of this course.

## See OS on your Mac (free)

| Command | Shows |
|---|---|
| `uname -s` | Kernel family (Darwin on Mac) |
| `ps -ax` | Processes running |
| Activity Monitor | CPU % and memory per app |

```bash
uname -s
```

```output
Darwin
```

## How OS numericals are marked

| Question type | What earns the marks |
|---|---|
| CPU scheduling | Gantt chart + waiting and turnaround table + average |
| Page replacement | Frame table per reference + fault count |
| Deadlock (Banker's) | Need matrix + safe sequence steps |
| Paging | Page number and offset split + physical address |

> warn: A common mistake is writing only the final average (say "3.67 ms") with no Gantt chart. An unsupported number earns little, while a correct chart with a small arithmetic slip still earns most of the step marks.

> tip: OS questions mix **definitions** with **numericals** (average waiting time, page faults). Always show Gantt chart or frame table in the answer sheet.

?? OS is mainly? | A compiler | Resource manager between apps and hardware* | Only Windows | It is the kernel plus services and drivers.
?? Multiprogramming means? | One program only | Several programs in memory taking turns on CPU* | No disk | It improves CPU utilisation.
?? Which OS part decides which app gets the CPU next? | File system | Scheduler* | Device driver | The scheduler picks the next process from the ready queue.

Q: Why learn OS if you will write Flutter or PHP apps?
A: You still depend on processes, threads, files, and memory limits. Interviews ask paging and deadlocks even for web roles.
T: Start here


---

## Kernel, user mode, and system calls

The **kernel** runs in **privileged mode**: it can touch hardware timers, MMU, and disks. Your **C program** runs in **user mode** and must ask via a **system call** (e.g. `read`, `write`, `fork` on Unix). "What is a system call? Give examples" is a near-certain short question, and it explains why a buggy lab program crashes alone instead of taking the whole computer down.

## Layers (simple view)

| Layer | Example on Mac |
|---|---|
| Application | Browser, VS Code |
| OS libraries | libc `printf` → `write` |
| Kernel | Schedules processes, maps memory |
| Hardware | CPU, RAM, SSD |

## What the OS must manage

| Resource | Problem without OS |
|---|---|
| CPU | One app monopolises cores |
| Memory | Apps overwrite each other |
| I/O | Chaos on shared printer |

## What happens in one system call (step by step)

1. Your program calls a library function, e.g. `write(1, msg, len)`.
2. The library puts the system-call number and arguments in registers.
3. A special **trap** instruction switches the CPU from user mode to kernel mode.
4. The kernel checks the arguments (is this memory really yours?) and does the work.
5. The kernel puts the result in a register and returns to user mode.
6. Your program continues with the return value (bytes written, or −1 on error).

## System call categories (exam table)

| Category | Unix examples |
|---|---|
| Process control | `fork`, `exec`, `exit`, `wait` |
| File management | `open`, `read`, `write`, `close` |
| Device management | `ioctl`, `read`, `write` |
| Information | `getpid`, `time` |
| Communication | `pipe`, `socket`, `shmget` |

## Calling the kernel directly

`printf` buffers text inside libc and eventually calls `write`. Here we skip `printf` and call `write` ourselves; file descriptor 1 is standard output.

```c
#include <stdio.h>
#include <string.h>
#include <unistd.h>

int main(void) {
  const char *msg = "fee receipt printed\n";
  ssize_t n = write(1, msg, strlen(msg));
  if (n < 0)
    return 1;
  printf("write returned %zd bytes\n", n);
  return 0;
}
```

```output
fee receipt printed
write returned 20 bytes
```

Count it: "fee receipt printed" is 19 characters plus the newline = 20 bytes.

> warn: **Microkernel vs monolithic** appears in theory papers. Mac/iOS use hybrid XNU; Linux is mostly monolithic — know the trade-off (speed vs isolation), not phone trivia.

> note: Viva line: "a system call is the only controlled door from user mode into kernel mode; the trap switches the mode bit, and the return switches it back."

?? User-mode program cannot? | Call printf | Access raw disk without kernel* | Use variables | It needs a system call or an API that makes one.
?? System call is? | A C macro | Request from user to kernel* | A virus | It is a controlled entry to privileged code.
?? Which of these is a process-control system call? | read | fork* | open | fork creates a new process; read and open work on files.

Q: Difference between program and process?
A: A program is the file on disk; a **process** is that program **running** with its own memory, registers, and state.
T: OS role


---

## Processes and threads

A **process** has its own **address space** (code, data, stack, heap). A **thread** is a light unit inside the process sharing that space but with its own stack and program counter. "Process vs thread" is asked in nearly every OS viva, and "how many times does this print after three `fork()` calls" is a favourite MCQ.

## Canteen analogy

| Idea | Mapping |
|---|---|
| Kitchen = process | One menu (code), one pantry (heap) |
| Cooks = threads | Same pantry, different tasks |

## Process vs thread

| | Process | Thread |
|---|---|---|
| Memory | Own address space | Shares the process's address space |
| Creation cost | High (new page tables) | Low |
| Communication | Pipes, sockets, shared memory | Plain shared variables |
| One crashes | Others keep running | Can bring down the whole process |

## PCB (Process Control Block)

| Field | Stores |
|---|---|
| Process id (PID) | Identity |
| Program counter | Next instruction |
| CPU registers | Snapshot on context switch |
| Memory limits | Page tables / segments |

## fork gives a copy, not a share

`fork()` creates a child that is a copy of the parent. Changing `x` in the child does not change the parent's `x`.

```c
#include <stdio.h>
#include <sys/wait.h>
#include <unistd.h>

int main(void) {
  int x = 10;
  pid_t pid = fork();
  if (pid < 0)
    return 1;
  if (pid == 0) {
    x += 5;
    printf("child x=%d\n", x);
    return 0;
  }
  wait(NULL);
  printf("parent x=%d\n", x);
  return 0;
}
```

```output
child x=15
parent x=10
```

## Threads share the same variable

A thread changing a global is seen by `main`, because both live in one address space.

```c
#include <pthread.h>
#include <stdio.h>

int marks = 70;

void *add_grace(void *arg) {
  (void)arg;
  marks += 5;
  return NULL;
}

int main(void) {
  pthread_t t;
  pthread_create(&t, NULL, add_grace, NULL);
  pthread_join(t, NULL);
  printf("marks=%d\n", marks);
  return 0;
}
```

```output
marks=75
```

## Worked numerical: counting fork

Each `fork()` doubles the number of processes, so n calls in a row give 2ⁿ processes.

| fork calls | Processes after | New child processes |
|---|---|---|
| 1 | 2 | 1 |
| 2 | 4 | 3 |
| 3 | 8 | 7 |

So three `fork()` calls followed by one `printf("hi\n")` print "hi" **8** times.

Threads share **heap**; two threads updating the same `balance` variable without protection causes a **race**.

> warn: Students often say "the child continues from the start of main". It does not — the child starts right after the `fork()` call, with a copy of every variable at that moment, and `fork()` returns 0 to it.

> note: **Context switch** saves old PCB, loads new PCB — pure CPU overhead; too many threads can slow the system even on an M-series Mac.

?? Threads in one process share? | Separate heaps | Code and heap; own stacks* | Nothing | They share the same address space.
?? PCB is needed because? | Compiler rule | OS must resume process after interrupt* | Disk format | It stores the CPU state.
?? How many processes exist after 4 consecutive fork() calls (starting with 1)? | 4 | 8 | 16* | Each call doubles the count: 2 to the power 4.

Q: Why use threads instead of many processes for a web server?
A: Sharing memory for caches and config is cheaper than duplicating a whole process; sync must be correct.
T: Processes


---

## Process states and scheduling queue

A process moves between **states** as it competes for the CPU and waits for disk or network. The state diagram is a guaranteed 5-mark question, and the same ideas explain why your browser tab "freezes" while a big download saves to disk.

## Five-state model (exam diagram)

| State | Meaning |
|---|---|
| New | Created, not admitted yet |
| Ready | Can run, waiting for CPU |
| Running | On a core now |
| Waiting / Blocked | Waiting for I/O or event |
| Terminated | Finished |

```
New → Ready ⇄ Running → Terminated
         ↑        ↓
         └ Waiting ┘
```

When **Running** issues disk read → **Waiting**. When disk finishes → **Ready** (not Running) because another process may hold the CPU.

## Every arrow and its cause

| Transition | Caused by |
|---|---|
| New → Ready | OS admits the process (memory and PCB ready) |
| Ready → Running | Scheduler dispatches it |
| Running → Ready | Time quantum over, or higher-priority process arrives (preemption) |
| Running → Waiting | Process asks for I/O or waits for an event |
| Waiting → Ready | I/O completes (interrupt) |
| Running → Terminated | Process calls exit or is killed |

## Worked trace: one lab program

A program reads a marks file, computes the average, and prints it. Time quantum = 4 ms.

| Time (ms) | Event | State after |
|---|---|---|
| 0 | Program launched | New |
| 1 | Admitted | Ready |
| 2 | Dispatched | Running |
| 3 | Calls `read` on the marks file | Waiting |
| 9 | Disk interrupt: data arrived | Ready |
| 10 | Dispatched again | Running |
| 14 | Quantum (4 ms) used up | Ready |
| 15 | Dispatched | Running |
| 16 | Calls exit | Terminated |

Note that at 9 ms the process does **not** jump straight to Running — it goes back to the Ready queue first.

## Dispatcher vs scheduler

| Role | Job |
|---|---|
| Long-term scheduler | Admits New → Ready (controls how many jobs are in memory) |
| Short-term scheduler | Picks Ready → Running |
| Dispatcher | Actually switches context |

> warn: Students confuse **Ready** and **Waiting**. Waiting means blocked on I/O; Ready means runnable but not scheduled.

> tip: In the exam diagram, label every arrow with its cause (as in the transition table). Unlabelled arrows often lose half the marks.

?? After I/O completes process goes to? | Running directly | Ready queue* | New | The CPU may be busy with another process.
?? Terminated process still uses? | CPU | No CPU; resources reclaimed* | Kernel forever | Its PCB is cleaned up later.
?? A running process's time quantum expires. It moves to? | Waiting | Ready* | Terminated | It can still run; it just lost its turn.

Q: What causes a context switch besides time quantum?
A: I/O block, higher-priority process becoming ready, interrupt handling.
T: Process states


---

## CPU scheduling — FCFS, SJF, Round Robin

**Scheduling** picks which **Ready** process runs. Exams ask for **Gantt chart**, **waiting time**, **turnaround time**, and **average** waiting time. This is the single most repeated OS numerical; below, the **same three processes** are solved with all three policies so you can compare.

## Formulas (write these first in the answer)

| Term | Formula |
|---|---|
| Completion time (CT) | When the process finishes, read from the Gantt chart |
| Turnaround time (TAT) | CT − arrival time |
| Waiting time (WT) | TAT − burst time |

## Three arrivals (FCFS)

Burst times ms: P1=4, P2=3, P3=2 (all arrive at 0).

| Process | Burst | Waiting | Turnaround |
|---|---|---|---|
| P1 | 4 | 0 | 4 |
| P2 | 3 | 4 | 7 |
| P3 | 2 | 7 | 9 |

**Gantt (FCFS):** `| P1(4) | P2(3) | P3(2) |` → average waiting \((0+4+7)/3 = 3.67\) ms; average turnaround (4+7+9)/3 = 6.67 ms.

## Same processes, SJF (non-preemptive)

Shortest burst first: P3 (2), then P2 (3), then P1 (4).

| Gantt slot | 0–2 | 2–5 | 5–9 |
|---|---|---|---|
| Runs | P3 | P2 | P1 |

| Process | CT | TAT | WT |
|---|---|---|---|
| P1 | 9 | 9 | 5 |
| P2 | 5 | 5 | 2 |
| P3 | 2 | 2 | 0 |

Average WT = (5+2+0)/3 = 2.33 ms; average TAT = (9+5+2)/3 = 5.33 ms.

## Same processes, Round Robin (q = 2 ms)

**Round Robin** with quantum **q**: each process gets at most q ms per turn, then goes to back of Ready queue — fair for lab terminals.

| Gantt slot | 0–2 | 2–4 | 4–6 | 6–8 | 8–9 |
|---|---|---|---|---|---|
| Runs | P1 | P2 | P3 | P1 | P2 |
| Remaining after | P1: 2 | P2: 1 | P3: 0 done | P1: 0 done | P2: 0 done |

| Process | CT | TAT | WT |
|---|---|---|---|
| P1 | 8 | 8 | 4 |
| P2 | 9 | 9 | 6 |
| P3 | 6 | 6 | 4 |

Average WT = (4+6+4)/3 = 4.67 ms; average TAT = (8+9+6)/3 = 7.67 ms.

## Check all three with one program

```c
#include <stdio.h>

int main(void) {
  int burst[] = {4, 3, 2};
  int n = 3;
  int ct[3], rem[3], done = 0, t = 0, q = 2;
  double w;

  w = 0; t = 0;
  for (int i = 0; i < n; i++) { w += t; t += burst[i]; }
  printf("FCFS avg wait %.2f\n", w / n);

  int order[] = {2, 1, 0};
  w = 0; t = 0;
  for (int k = 0; k < n; k++) { w += t; t += burst[order[k]]; }
  printf("SJF  avg wait %.2f\n", w / n);

  for (int i = 0; i < n; i++) rem[i] = burst[i];
  t = 0;
  while (done < n) {
    for (int i = 0; i < n; i++) {
      if (rem[i] == 0) continue;
      int run = rem[i] < q ? rem[i] : q;
      t += run;
      rem[i] -= run;
      if (rem[i] == 0) { ct[i] = t; done++; }
    }
  }
  w = 0;
  for (int i = 0; i < n; i++) w += ct[i] - burst[i];
  printf("RR   avg wait %.2f\n", w / n);
  return 0;
}
```

```output
FCFS avg wait 3.67
SJF  avg wait 2.33
RR   avg wait 4.67
```

| Policy | Good when | Bad when |
|---|---|---|
| FCFS | Simple batch | Long job blocks short jobs |
| SJF (non-preemptive) | Minimises average wait on paper | Needs future burst knowledge |
| Round Robin | Time-sharing | Higher context switches |

> warn: When processes arrive at different times, students forget to subtract the arrival time. TAT = CT − **arrival**, not just CT. All arrivals here are 0, so CT equals TAT only in this example.

> tip: For RR, redraw Gantt every quantum; carry **remaining burst** in a small table.

?? FCFS average waiting 0,4,7 bursts 4,3,2 is? | 3.00 | 3.67* | 7.00 | (0 + 4 + 7) / 3 = 11 / 3.
?? Round Robin needs? | No ready queue | Time quantum q* | Only one CPU | The running process is preempted after q.
?? For bursts 4, 3, 2 all arriving at 0, which policy gives the lowest average waiting time? | FCFS | SJF* | Round Robin with q = 2 | SJF gives 2.33 ms against 3.67 and 4.67.

Q: Convoy effect?
A: Many short processes stuck behind one long CPU-bound job under FCFS — CPU looks busy but response time suffers.
T: Scheduling


---

## Critical section, mutex, semaphore

When two threads update **shared** data (seat count, fee balance), you need **synchronization** so updates are not lost. Exams ask for the three requirements of a critical-section solution and for semaphore traces; interviews ask "what is a race condition and how do you fix it".

## Critical section problem

Only one thread at a time may execute the part that reads-modifies-writes shared state.

| Tool | Idea | Typical use |
|---|---|---|
| Mutex | Lock / unlock binary | Protect one variable |
| Semaphore | Integer count with wait/signal | N identical resources (N study rooms) |
| Monitor | Mutex + condition variables | Higher-level lang construct |

## Requirements (viva)

| Requirement | Meaning |
|---|---|
| Mutual exclusion | No overlap in critical section |
| Progress | Someone enters if section free |
| Bounded waiting | No starvation forever |

## How a race loses an update (worked trace)

`count++` looks like one step but the CPU does three: load, add, store. Start with `count = 5`; two threads each add 1, so the right answer is 7.

| Step | Thread A | Thread B | count in memory |
|---|---|---|---|
| 1 | load count → 5 | | 5 |
| 2 | | load count → 5 | 5 |
| 3 | add → 6 | | 5 |
| 4 | | add → 6 | 5 |
| 5 | store 6 | | 6 |
| 6 | | store 6 | 6 |

Final value 6, not 7: one increment is lost.

## Fixing it with a mutex

Two threads each add 1,00,000 attendance marks to a shared counter. With the lock around `count++`, the total is always exactly 2,00,000.

```c
#include <pthread.h>
#include <stdio.h>

long count = 0;
pthread_mutex_t lock = PTHREAD_MUTEX_INITIALIZER;

void *mark(void *arg) {
  (void)arg;
  for (int i = 0; i < 100000; i++) {
    pthread_mutex_lock(&lock);
    count++;
    pthread_mutex_unlock(&lock);
  }
  return NULL;
}

int main(void) {
  pthread_t a, b;
  pthread_create(&a, NULL, mark, NULL);
  pthread_create(&b, NULL, mark, NULL);
  pthread_join(a, NULL);
  pthread_join(b, NULL);
  printf("count = %ld\n", count);
  return 0;
}
```

```output
count = 200000
```

Remove the two lock/unlock lines and run it a few times: you will usually see totals below 2,00,000, and a different one each run.

## Semaphore trace: 3 study rooms, 4 students

Semaphore S starts at 3. `wait(S)`: decrement; if S becomes negative, block. `signal(S)`: increment; if anyone is blocked, wake one.

| Event | S after | Result |
|---|---|---|
| Anita wait | 2 | gets a room |
| Rohan wait | 1 | gets a room |
| Meera wait | 0 | gets a room |
| Kiran wait | −1 | blocks (1 waiting) |
| Anita signal | 0 | Kiran wakes and gets Anita's room |

A negative value tells you how many are waiting.

> warn: **Busy waiting** (spin lock) wastes CPU — use blocking locks in apps, understand spins for kernel/interview theory.

> tip: Keep the critical section as small as possible: lock, change the shared variable, unlock. Doing slow work such as printing or file I/O while holding the lock makes every other thread wait.

?? Mutex ensures? | Faster disk | One thread in critical section* | No deadlock | This is mutual exclusion.
?? Semaphore count 3 means? | 3 mutexes | Up to 3 holders of a resource* | 3 CPUs | It is a counting semaphore.
?? A counting semaphore has value −2. What does that mean? | 2 resources are free | 2 threads are blocked waiting* | It is an error | In this classic definition, a negative value counts the waiting threads.

Q: What is a race condition?
A: Outcome depends on interleaving of threads without proper sync — e.g. two withdrawals both read balance 100 and both write 50.
T: Synchronization


---

## Deadlock — conditions and avoidance

**Deadlock** is a cycle of processes each **waiting** for a resource held by another — nothing moves (print queue + scanner in lab). Every OS paper has either "state the four necessary conditions" or a Banker's algorithm numerical, often both.

## Four necessary conditions (memorise)

| # | Condition |
|---|---|
| 1 | Mutual exclusion |
| 2 | Hold and wait |
| 3 | No preemption of resources |
| 4 | Circular wait |

Break **any one** to prevent deadlock.

| Condition to break | How (lab example) |
|---|---|
| Hold and wait | Ask for printer and scanner together, or release before asking again |
| No preemption | If the scanner is busy, give back the printer you hold |
| Circular wait | Number resources (printer = 1, scanner = 2); always request in increasing order |

## Resource allocation graph

Process → resource edge = waiting; resource → process = held. A **cycle** with only one instance per resource type ⇒ deadlock **exists**; with several instances per type, a cycle means deadlock is only **possible**.

## Strategies

| Approach | Example |
|---|---|
| Prevention | Order all mutex locks by id |
| Avoidance | Banker's algorithm (safe state) |
| Detection + recovery | Kill or preempt |
| Ignore | Some desktop OS (rare deadlock, user reboots) |

**Banker's idea (sketch):** before granting a request, simulate allocation and check if all processes can still **finish** with available + released resources — if yes, state is **safe**.

## Banker's worked example

A lab has **12 laptops**. Three project teams declare their maximum need.

| Team | Max | Allocated | Need = Max − Allocated |
|---|---|---|---|
| P0 | 10 | 5 | 5 |
| P1 | 4 | 2 | 2 |
| P2 | 9 | 2 | 7 |

Available = 12 − (5 + 2 + 2) = 3.

| Step | Pick a team with Need ≤ Available | Available after it finishes |
|---|---|---|
| 1 | P1 (needs 2, 3 free) | 3 + 2 = 5 |
| 2 | P0 (needs 5, 5 free) | 5 + 5 = 10 |
| 3 | P2 (needs 7, 10 free) | 10 + 2 = 12 |

Safe sequence ⟨P1, P0, P2⟩ exists, so the state is **safe**. If P2 now asks for 1 more laptop, pretend to grant it: Available = 2, P2's need = 6. P1 can still finish (2 ≤ 2, Available becomes 4), but then P0 needs 5 and P2 needs 6 — neither fits. Unsafe, so the request must wait.

```c
#include <stdio.h>

int safe(int n, int avail, const int alloc[], const int need[]) {
  int done[3] = {0, 0, 0}, finished = 0;
  while (finished < n) {
    int found = 0;
    for (int i = 0; i < n; i++) {
      if (!done[i] && need[i] <= avail) {
        printf("P%d ", i);
        avail += alloc[i];
        done[i] = 1;
        finished++;
        found = 1;
      }
    }
    if (!found) {
      printf("-> unsafe\n");
      return 0;
    }
  }
  printf("-> safe\n");
  return 1;
}

int main(void) {
  int alloc[] = {5, 2, 2}, need[] = {5, 2, 7};
  safe(3, 3, alloc, need);
  int alloc2[] = {5, 2, 3}, need2[] = {5, 2, 6};
  safe(3, 2, alloc2, need2);
  return 0;
}
```

```output
P1 P0 P2 -> safe
P1 -> unsafe
```

> warn: An **unsafe** state is not the same as a deadlock. It only means the OS can no longer guarantee that everyone finishes; Banker's refuses to enter it to stay on the safe side.

> note: Placement interviews may ask "deadlock vs starvation" — deadlock is circular wait forever; starvation is one thread never scheduled.

?? Circular wait means? | Round Robin queue | Cycle in wait-for graph* | CPU full | Each process waits for the next one.
?? Banker algorithm checks? | Shortest job | Safe sequence exists* | Page faults | It is an avoidance method.
?? Total 12, allocated 5, 2 and 2. How many laptops are available? | 9 | 3* | 12 | Available = 12 − 9.

Q: Can deadlock happen with one mutex and one thread?
A: Not the classic circular-wait kind, which needs at least two holders/waiters. But with a non-recursive mutex, one thread locking it twice blocks on itself forever (self-deadlock).
T: Deadlock


---

## Paging — logical address to frame

**Paging** splits virtual memory into fixed-size **pages** mapped to physical **frames**. The **MMU** translates on every access. Paging numericals are quick marks: split an address, find the physical address, size a page table, or compute access time with a TLB.

## Address split

If page size = **4 KB** = \(2^{12}\) bytes, low **12 bits** = offset inside page, high bits = **page number**.

| Logical address | Page # | Offset |
|---|---|---|
| 8196 (decimal) | 2 | 4 |

With 4 KB pages: `8196 / 4096 = 2` remainder `4`.

## Simple page table

| Page | Frame |
|---|---|
| 0 | 5 |
| 1 | 2 |
| 2 | 7 |

Physical = `frame * page_size + offset` → page 2, offset 4 → frame 7 → `7*4096+4 = 28676`.

```c
#include <stdio.h>
int main(void) {
  int page_size = 4096;
  int logical = 8196;
  int page = logical / page_size;
  int offset = logical % page_size;
  int frame = 7;
  int physical = frame * page_size + offset;
  printf("page %d offset %d physical %d\n", page, offset, physical);
  return 0;
}
```

```output
page 2 offset 4 physical 28676
```

## The same split with bits

Because 4096 = 2¹², dividing by the page size is a right shift by 12, and the remainder is the low 12 bits. This is exactly what the MMU hardware does.

```c
#include <stdio.h>
int main(void) {
  unsigned logical = 8196;
  unsigned page = logical >> 12;
  unsigned offset = logical & 0xFFF;
  printf("page %u offset %u\n", page, offset);
  printf("logical 5000 -> page %u offset %u\n", 5000u >> 12, 5000u & 0xFFF);
  return 0;
}
```

```output
page 2 offset 4
logical 5000 -> page 1 offset 904
```

Check the second line by hand: 5000 − 4096 = 904, so page 1, offset 904.

## Worked numerical: counting bits and pages

Logical addresses are 16 bits, page size is 1 KB, physical memory is 32 KB.

| Quantity | Working | Answer |
|---|---|---|
| Offset bits | 1 KB = 2¹⁰ | 10 bits |
| Page-number bits | 16 − 10 | 6 bits |
| Number of pages | 2⁶ | 64 pages |
| Number of frames | 32 KB / 1 KB | 32 frames |

## Worked numerical: page table size

32-bit addresses, 4 KB pages, 4-byte page-table entries: pages = 2³² / 2¹² = 2²⁰ = 10,48,576 entries; size = 2²⁰ × 4 B = 4 MB per process. This is why real systems use multi-level page tables.

## Worked numerical: TLB access time

TLB lookup 20 ns, memory access 100 ns, TLB hit ratio 80 %.

| Case | Time | Weight |
|---|---|---|
| TLB hit | 20 + 100 = 120 ns | 0.8 |
| TLB miss | 20 + 100 (page table) + 100 (data) = 220 ns | 0.2 |

Effective access time = 0.8 × 120 + 0.2 × 220 = 96 + 44 = **140 ns**.

> warn: **Internal fragmentation** wastes space inside the last page; **external fragmentation** is a bigger issue for variable partitions — paging fixes external frag at cost of tables.

> tip: Convert every size to a power of two before you start (1 KB = 2¹⁰, 4 KB = 2¹², 1 MB = 2²⁰). Bit counts then fall out by subtraction.

?? Page number uses? | Disk name | High bits of logical address* | CPU id | The page size is fixed, so the low bits are the offset.
?? Page table maps? | Frame to disk | Page to frame* | Thread to process | Each process has its own table.
?? With 16-bit addresses and 1 KB pages, how many pages are there? | 16 | 64* | 1024 | 16 − 10 = 6 page-number bits, and 2 to the power 6 is 64.

Q: Why translation lookaside buffer (TLB)?
A: Caches recent page→frame entries so most accesses avoid full page table walk.
T: Paging


---

## Virtual memory — FIFO and LRU

When RAM is full, the OS **evicts** a page to disk (**swap**) and loads the needed page — a **page fault**. Policies decide whom to replace.

## Reference string (classic)

Pages referenced: `1, 2, 3, 4, 1, 2, 5, 1, 2, 3, 4, 5` with **3 frames**, **FIFO** (evict oldest).

| Step | Ref | Frames (after) | Fault? |
|---|---|---|---|
| 1 | 1 | 1 | yes |
| 2 | 2 | 1,2 | yes |
| 3 | 3 | 1,2,3 | yes |
| 4 | 4 | 2,3,4 | yes (evict 1) |
| 5 | 1 | 3,4,1 | yes (evict 2) |
| 6 | 2 | 4,1,2 | yes (evict 3) |
| 7 | 5 | 1,2,5 | yes (evict 4) |
| 8 | 1 | 1,2,5 | no (hit) |
| 9 | 2 | 1,2,5 | no (hit) |
| 10 | 3 | 2,5,3 | yes (evict 1) |
| 11 | 4 | 5,3,4 | yes (evict 2) |
| 12 | 5 | 5,3,4 | no (hit) |

Total **page faults = 9** (standard workbook answer).

```c
#include <stdio.h>
int main(void) {
  int ref[] = {1, 2, 3, 4, 1, 2, 5, 1, 2, 3, 4, 5};
  int n = 12, frames = 3;
  int mem[3], len = 0, faults = 0;
  for (int i = 0; i < n; i++) {
    int p = ref[i], hit = 0;
    for (int j = 0; j < len; j++)
      if (mem[j] == p) {
        hit = 1;
        break;
      }
    if (hit)
      continue;
    faults++;
    if (len < frames)
      mem[len++] = p;
    else {
      for (int j = 0; j < frames - 1; j++)
        mem[j] = mem[j + 1];
      mem[frames - 1] = p;
    }
  }
  printf("fifo faults %d\n", faults);
  return 0;
}
```

```output
fifo faults 9
```

**LRU** evicts **least recently used** — often fewer faults than FIFO but needs more bookkeeping (stack or counters).

## Same string, LRU (3 frames)

Evict the page whose **last use** is furthest in the past.

| Step | Ref | Frames (after) | Fault? |
|---|---|---|---|
| 1–3 | 1, 2, 3 | 1,2,3 | yes ×3 |
| 4 | 4 | 2,3,4 | yes (evict 1, last used step 1) |
| 5 | 1 | 3,4,1 | yes (evict 2) |
| 6 | 2 | 4,1,2 | yes (evict 3) |
| 7 | 5 | 1,2,5 | yes (evict 4) |
| 8 | 1 | 1,2,5 | no (hit) |
| 9 | 2 | 1,2,5 | no (hit) |
| 10 | 3 | 1,2,3 | yes (evict 5, last used step 7) |
| 11 | 4 | 2,3,4 | yes (evict 1, last used step 8) |
| 12 | 5 | 3,4,5 | yes (evict 2, last used step 9) |

LRU page faults = **10** — one **more** than FIFO on this particular string. LRU is usually better, not always.

## Same string, Optimal (3 frames)

Evict the page whose **next use** is furthest in the future (or never used again).

| Step | Ref | Frames (after) | Fault? |
|---|---|---|---|
| 1–3 | 1, 2, 3 | 1,2,3 | yes ×3 |
| 4 | 4 | 1,2,4 | yes (evict 3, next used step 10) |
| 5–6 | 1, 2 | 1,2,4 | no |
| 7 | 5 | 1,2,5 | yes (evict 4, next used step 11) |
| 8–9 | 1, 2 | 1,2,5 | no |
| 10 | 3 | 3,2,5 | yes (evict 1, never used again) |
| 11 | 4 | 3,4,5 | yes (evict 2, never used again) |
| 12 | 5 | 3,4,5 | no |

Optimal page faults = **7**, the minimum possible for 3 frames.

## Belady's anomaly, with numbers

Run FIFO on the same string with **4** frames and the faults go **up** from 9 to 10. More memory, more faults — this is Belady's anomaly, and it can happen to FIFO but never to LRU or Optimal. The program below checks every count on this page.

```c
#include <stdio.h>

int ref[] = {1, 2, 3, 4, 1, 2, 5, 1, 2, 3, 4, 5};
int n = 12;

int find(const int *mem, int len, int p) {
  for (int j = 0; j < len; j++)
    if (mem[j] == p)
      return j;
  return -1;
}

int count_faults(int frames, char policy) {
  int mem[8], stamp[8], len = 0, faults = 0, next_slot = 0;
  for (int i = 0; i < n; i++) {
    int at = find(mem, len, ref[i]);
    if (at >= 0) {
      stamp[at] = i;
      continue;
    }
    faults++;
    int victim;
    if (len < frames) {
      victim = len++;
    } else if (policy == 'F') {
      victim = next_slot;
      next_slot = (next_slot + 1) % frames;
    } else if (policy == 'L') {
      victim = 0;
      for (int j = 1; j < frames; j++)
        if (stamp[j] < stamp[victim])
          victim = j;
    } else {
      victim = 0;
      int far = -1;
      for (int j = 0; j < frames; j++) {
        int k = i + 1;
        while (k < n && ref[k] != mem[j])
          k++;
        if (k > far) {
          far = k;
          victim = j;
        }
      }
    }
    mem[victim] = ref[i];
    stamp[victim] = i;
  }
  return faults;
}

int main(void) {
  printf("FIFO 3 frames: %d\n", count_faults(3, 'F'));
  printf("FIFO 4 frames: %d\n", count_faults(4, 'F'));
  printf("LRU  3 frames: %d\n", count_faults(3, 'L'));
  printf("OPT  3 frames: %d\n", count_faults(3, 'O'));
  return 0;
}
```

```output
FIFO 3 frames: 9
FIFO 4 frames: 10
LRU  3 frames: 10
OPT  3 frames: 7
```

| Policy | Plus | Minus |
|---|---|---|
| FIFO | Simple queue | Belady's anomaly possible |
| LRU | Good locality | Overhead |
| Optimal (OPT) | Theory min faults | Needs future — not real |

> warn: In Optimal, students often evict the page used **soonest**. It is the opposite: keep pages you need soon, evict the one needed **latest** (or never).

> tip: On exams, draw **three columns** for frames and mark **F** under each reference for a fault.

?? Page fault means? | CPU overheats | Needed page not in RAM* | Disk full | Trap to OS loader.
?? FIFO evicts? | LRU page | Oldest loaded page* | Random | Pages leave in the order they arrived.
?? On 1,2,3,4,1,2,5,1,2,3,4,5 FIFO gives 9 faults with 3 frames. With 4 frames it gives? | 8 | 9 | 10* | More frames, more faults: Belady's anomaly.

Q: What is thrashing?
A: Process spends more time swapping pages than executing — working set no longer fits RAM.
T: Virtual memory

---

## Files, directories, allocation

A **file system** names bytes on disk: **files**, **directories**, permissions, and free-space tracking. Exams ask you to compare allocation methods and to compute the largest file an i-node can address; in the lab, every `fopen` you write ends up as file-system calls.

## Typical metadata per file

| Field | Purpose |
|---|---|
| Name | Human label |
| Size | Bytes |
| Permissions | Read/write for owner/group |
| Pointers | Blocks on disk |

## Allocation methods (compare)

| Method | Idea | Issue |
|---|---|---|
| Contiguous | One run of blocks | External fragmentation |
| Linked list | Each block points to next | Slow random access |
| Indexed (i-node) | Index block of pointers | Used in Unix-like FS |

## Worked numerical: reading block 10 of a file

| Method | Disk reads to reach block 10 (counting from block 1) | Why |
|---|---|---|
| Contiguous | 1 | start + 9 gives the address directly |
| Linked | 10 | must follow pointers through blocks 1 to 9 first |
| Indexed | 2 | read the index block, then the data block |

## Worked numerical: wasted space

Block size 4 KB, file `marks.csv` is 10 KB. Blocks needed = ⌈10 / 4⌉ = 3, space used = 12 KB, wasted = 12 − 10 = 2 KB. That waste inside the last block is **internal fragmentation**.

## Worked numerical: biggest file an i-node can hold

An i-node has 12 direct pointers, 1 single-indirect and 1 double-indirect pointer. Block size 4 KB, pointer size 4 bytes, so one block holds 4096 / 4 = 1024 pointers.

| Part | Blocks reachable | Size |
|---|---|---|
| 12 direct | 12 | 48 KB |
| Single indirect | 1024 | 4 MB |
| Double indirect | 1024 × 1024 | 4 GB |

```c
#include <stdio.h>
int main(void) {
  long block_kb = 4, ptrs = 4096 / 4;
  long direct = 12 * block_kb;
  long single = ptrs * block_kb;
  long dbl = ptrs * ptrs * block_kb;
  printf("direct %ld KB, single %ld KB, double %ld KB\n", direct, single, dbl);
  printf("max file %ld KB\n", direct + single + dbl);
  return 0;
}
```

```output
direct 48 KB, single 4096 KB, double 4194304 KB
max file 4198448 KB
```

## A file from C, end to end

`tmpfile()` creates a temporary file that the OS deletes on close. Behind `fputs` and `fgets`, libc calls the `write` and `read` system calls.

```c
#include <stdio.h>
int main(void) {
  FILE *f = tmpfile();
  if (!f)
    return 1;
  fputs("101,78\n102,65\n103,91\n", f);
  rewind(f);
  char line[32];
  int rows = 0;
  while (fgets(line, sizeof line, f))
    rows++;
  printf("rows read back: %d\n", rows);
  fclose(f);
  return 0;
}
```

```output
rows read back: 3
```

## Directory tree

Path `/home/student/marks.txt` — directories are special files mapping names → file ids.

> warn: **journaled** file systems (ext4 on Linux, NTFS on Windows, HFS+ on older Macs) log changes so crash recovery is faster — exam phrase: metadata integrity. Modern APFS gets the same safety with copy-on-write instead of a journal.

> tip: In the i-node numerical, first write "pointers per block = block size ÷ pointer size". Almost every mistake in this question comes from skipping that line.

?? i-node stores? | Only file name | Block pointers and metadata* | CPU registers | It is the Unix-style index block.
?? Directory entry maps? | Disk serial | File name to file identifier* | IP address | It is used for name lookup.
?? Block size 4 KB, pointer size 4 bytes. How many pointers fit in one block? | 4 | 1024* | 4096 | 4096 bytes divided by 4 bytes per pointer.

Q: Why not treat whole disk as one giant file?
A: Users need names, sharing, protection, and efficient growth — directories provide structure.
T: File systems


---

## Mini case — print spooler queue

Lab scenario: many students **submit** print jobs; **one printer**. OS uses a **spooler queue** — producer/consumer pattern with a bounded buffer. The night before record submission, thirty students hit "Print" together; this case shows how the OS keeps that orderly, and it is the classic "bounded-buffer problem" asked in exams.

## Roles

| Role | Behaviour |
|---|---|
| Student app (producer) | Adds job when queue not full |
| Spooler (consumer) | Prints when printer idle |
| Mutex | One thread updates queue length |

## The three semaphores

| Semaphore | Starts at | Counts |
|---|---|---|
| `empty` | N (queue size) | Free slots |
| `full` | 0 | Jobs waiting to print |
| `mutex` | 1 | Lets one thread touch the queue at a time |

Producer: `wait(empty); wait(mutex); add job; signal(mutex); signal(full);`
Consumer: `wait(full); wait(mutex); remove job; signal(mutex); signal(empty);`

## State sketch

| Queue length | Event | Action |
|---|---|---|
| 2 | New job | Enqueue if < max 5 |
| 5 | New job | Block producer (wait) |
| 1 | Print done | Dequeue, signal waiting producer |

## Simulating a busy evening (queue size 3)

The program replays a fixed list of events: `+` is a student submitting a job, `-` is the printer finishing one. A blocked job enters as soon as a slot frees.

```c
#include <stdio.h>

#define N 3

int main(void) {
  const char *events = "++++-+----";
  char queue[N], waiting[4];
  int head = 0, count = 0, nwait = 0, wait_head = 0;
  char next_job = 'A';

  for (int i = 0; events[i]; i++) {
    if (events[i] == '+') {
      char job = next_job++;
      if (count < N) {
        queue[(head + count) % N] = job;
        count++;
        printf("job %c queued (%d/%d)\n", job, count, N);
      } else {
        waiting[nwait++] = job;
        printf("job %c blocked: queue full\n", job);
      }
    } else {
      char done = queue[head];
      head = (head + 1) % N;
      count--;
      printf("printed %c\n", done);
      if (wait_head < nwait) {
        char job = waiting[wait_head++];
        queue[(head + count) % N] = job;
        count++;
        printf("job %c unblocked, queued (%d/%d)\n", job, count, N);
      }
    }
  }
  printf("queue empty: %s\n", count == 0 ? "yes" : "no");
  return 0;
}
```

```output
job A queued (1/3)
job B queued (2/3)
job C queued (3/3)
job D blocked: queue full
printed A
job D unblocked, queued (3/3)
job E blocked: queue full
printed B
job E unblocked, queued (3/3)
printed C
printed D
printed E
queue empty: yes
```

## Semaphore values for the first five events

| Event | empty | full | Note |
|---|---|---|---|
| start | 3 | 0 | |
| A added | 2 | 1 | |
| B added | 1 | 2 | |
| C added | 0 | 3 | |
| D tries | −1 | 3 | wait(empty) makes empty −1, so D blocks (1 waiting) |
| A printed | 0 | 3 | signal(empty) raises empty to 0 and wakes D, which takes the freed slot; full goes 3 → 2 (printer took A) → 3 (D's signal(full)) |

Jobs print in submission order A, B, C, D, E — the queue is first-in, first-out.

> warn: A common exam slip is swapping the order to `wait(mutex); wait(empty);` in the producer. If the queue is full, the producer sleeps while **holding** the mutex, the consumer can never get in to free a slot, and the system deadlocks.

> tip: Real spoolers also store the file on disk so the producer can exit before printing finishes — **async I/O**.

?? Bounded buffer when full? | Producer runs faster | Producer blocks* | Printer stops forever | This is back-pressure.
?? Consumer in spooler is? | Student | Print daemon* | CPU scheduler | It takes jobs from the queue.
?? With queue size 5, what are the starting values of empty and full? | 0 and 5 | 5 and 0* | 1 and 1 | All 5 slots are free and no jobs are waiting.

Q: How is this case related to semaphores?
A: Empty and full counts track slots; mutex protects queue structure — classic bounded-buffer problem.
T: Mini case


---

## Practice — 10 OS drills

Solve on paper first; use tables for Gantt charts and frame snapshots. These ten problems mirror the short and numerical questions in a typical OS internal test, and the solutions below show the exact working an examiner wants to see.

## Problems

1. Draw five process states and label one **Waiting** and one **Ready** transition.
2. Bursts P1=6, P2=2, P3=8 FCFS — fill waiting times and average.
3. Same bursts, **non-preemptive SJF** — who runs first?
4. RR quantum=2 on P1=5, P2=3 — draw first two quanta of Gantt.
5. Page size 4 KB: logical address **12292** → page number and offset.
6. FIFO page faults on `7,0,1,2,0,3,0,4` with 3 frames (count faults).
7. Name **four** deadlock conditions and one prevention trick for circular wait.
8. Mutex vs binary semaphore — same or different? One sentence.
9. Why does TLB help paging?
10. Viva: difference between **multiprocessing** and **multiprogramming**.

## Hints

| # | Hint |
|---|---|
| 1 | I/O request and I/O completion are the two arrows to label |
| 2 | Waiting 0, 6, 8 → avg 14/3 |
| 3 | SJF picks P2 (burst 2) first if all arrive at 0 |
| 4 | Keep a "remaining burst" column |
| 5 | 12292 / 4096 = 3, offset 12292 − 12288 = 4 |
| 6 | Track the oldest page; a hit does not change FIFO order |
| 7 | Total ordering of resource acquisition breaks circular wait |
| 8 | Think about who is allowed to unlock |
| 9 | Count memory accesses with and without it |
| 10 | Many CPUs vs many jobs in memory |

> warn: In problem 6, a common error is moving a page to the back of the queue on a **hit**. That is LRU behaviour; FIFO order changes only when a page is loaded.

> tip: Write the formula line (TAT = CT − AT, WT = TAT − BT) before every scheduling table. It earns a mark on its own and keeps your columns honest.

## Solutions

**1.** New → Ready → Running → Terminated, with Running → Waiting labelled "requests I/O (e.g. reads a file)" and Waiting → Ready labelled "I/O complete (interrupt)". Also show Running → Ready labelled "quantum expired / preempted".

**2. FCFS.** Gantt: P1 0–6, P2 6–8, P3 8–16.

| Process | Burst | CT | TAT | WT |
|---|---|---|---|---|
| P1 | 6 | 6 | 6 | 0 |
| P2 | 2 | 8 | 8 | 6 |
| P3 | 8 | 16 | 16 | 8 |

Average WT = (0 + 6 + 8) / 3 = 14 / 3 = 4.67 ms; average TAT = (6 + 8 + 16) / 3 = 10 ms.

**3. SJF.** P2 runs first (shortest burst 2). Gantt: P2 0–2, P1 2–8, P3 8–16.

| Process | CT | TAT | WT |
|---|---|---|---|
| P2 | 2 | 2 | 0 |
| P1 | 8 | 8 | 2 |
| P3 | 16 | 16 | 8 |

Average WT = (0 + 2 + 8) / 3 = 10 / 3 = 3.33 ms — better than FCFS's 4.67.

**4. Round Robin, q = 2.** The first two quanta are P1 0–2 and P2 2–4; the full chart is below.

| Slot | Runs | Remaining after |
|---|---|---|
| 0–2 | P1 | P1: 3 |
| 2–4 | P2 | P2: 1 |
| 4–6 | P1 | P1: 1 |
| 6–7 | P2 | P2: 0, done at 7 |
| 7–8 | P1 | P1: 0, done at 8 |

WT(P1) = 8 − 5 = 3 ms; WT(P2) = 7 − 3 = 4 ms; average 3.5 ms.

**5.** 4 KB = 4096. 12292 ÷ 4096 = 3 remainder 12292 − 3 × 4096 = 12292 − 12288 = 4. Page **3**, offset **4**.

**6. FIFO, 3 frames.**

| Ref | Frames after | Fault? |
|---|---|---|
| 7 | 7 | yes |
| 0 | 7,0 | yes |
| 1 | 7,0,1 | yes |
| 2 | 0,1,2 | yes (evict 7) |
| 0 | 0,1,2 | no |
| 3 | 1,2,3 | yes (evict 0) |
| 0 | 2,3,0 | yes (evict 1) |
| 4 | 3,0,4 | yes (evict 2) |

Total faults = **7** out of 8 references.

**Checking 2, 3 and 6 with code:**

```c
#include <stdio.h>

double avg_wait(const int *burst, const int *order, int n) {
  int t = 0;
  double sum = 0;
  for (int k = 0; k < n; k++) {
    sum += t;
    t += burst[order[k]];
  }
  return sum / n;
}

int main(void) {
  int burst[] = {6, 2, 8};
  int fcfs[] = {0, 1, 2}, sjf[] = {1, 0, 2};
  printf("FCFS avg wait %.2f\n", avg_wait(burst, fcfs, 3));
  printf("SJF  avg wait %.2f\n", avg_wait(burst, sjf, 3));

  int ref[] = {7, 0, 1, 2, 0, 3, 0, 4};
  int mem[3], len = 0, oldest = 0, faults = 0;
  for (int i = 0; i < 8; i++) {
    int hit = 0;
    for (int j = 0; j < len; j++)
      if (mem[j] == ref[i])
        hit = 1;
    if (hit)
      continue;
    faults++;
    if (len < 3) {
      mem[len++] = ref[i];
    } else {
      mem[oldest] = ref[i];
      oldest = (oldest + 1) % 3;
    }
  }
  printf("FIFO faults %d\n", faults);
  return 0;
}
```

```output
FCFS avg wait 4.67
SJF  avg wait 3.33
FIFO faults 7
```

**7.** Mutual exclusion, hold and wait, no preemption, circular wait. To break circular wait, number every resource and make every process request resources only in increasing number order; a cycle then cannot form.

**8.** Different in ownership: a mutex must be unlocked by the same thread that locked it, while a binary semaphore can be signalled by any thread, so semaphores also suit signalling ("job ready") and not just locking.

**9.** Without a TLB every memory access costs two memory reads (page table, then data). The TLB caches recent page → frame entries, so on a hit the translation costs only a fast TLB lookup. Example: 20 ns TLB, 100 ns memory, 80 % hits gives 140 ns instead of 200 ns.

**10.** Multiprogramming keeps several jobs in memory so one CPU switches to another job when the current one waits for I/O. Multiprocessing uses two or more CPUs (or cores) that truly run jobs at the same instant.

?? Multiprogramming improves? | Disk speed | CPU utilisation* | Monitor size | Several jobs are kept in memory.
?? TLB is? | Disk cache | Cache for page translations* | Thread list | It speeds up logical to physical translation.
?? FIFO on 7,0,1,2,0,3,0,4 with 3 frames gives how many faults? | 6 | 7* | 8 | Only the second reference to 0 is a hit.

Q: Which topic links OS and DBMS interviews?
A: Both touch **concurrency**, **buffering**, and **I/O** — transactions vs file fsync, locks vs mutex.
T: Practice


# TAB 11 — Computer Networks (`cs-networks`)

**Layers, IP, TCP, HTTP and routing — viva-ready with Indian campus examples**

## Module map

### Part 1: Start here

- Start here — networks around you — `nw-start-here` (`010-start-here.md`)

### Part 2: Foundations

- Layered models — OSI and TCP/IP — `nw-layers` (`020-layers.md`)
- IPv4 addresses and classes (basics) — `nw-ip-addressing` (`030-ip-addressing.md`)
- Subnetting — hosts per network — `nw-subnetting` (`040-subnetting.md`)

### Part 3: Transport and applications

- TCP vs UDP — `nw-tcp-udp` (`050-tcp-udp.md`)
- HTTP and DNS — `nw-http-dns` (`060-http-dns.md`)
- Switches, hubs, and routers — `nw-switch-router` (`070-switch-router.md`)
- Routing tables and default gateway — `nw-routing` (`080-routing.md`)
- Errors, checksums, and congestion — `nw-error-congestion` (`090-error-congestion.md`)

### Part 4: Campus network case

- NAT, firewalls, and HTTPS — `nw-nat-security` (`100-nat-security.md`)
- Mini case — campus LAN to internet — `nw-mini-campus` (`110-mini-campus.md`)

### Part 5: Practice

- Practice — 10 network drills — `nw-practice` (`120-practice.md`)

## Lessons


---

## Start here — networks around you

Every **Wi‑Fi login**, **UPI payment**, and **online class** uses a **computer network**. This course matches semester **CN** units: layers, IP, TCP/UDP, HTTP, routing — without employer-specific jargon. CN numericals (subnetting, transfer time, CRC) are reliable marks, and the "what happens when you type a URL" question appears in almost every campus interview.

## What you will cover

| Part | Topics |
|---|---|
| Foundations | OSI/TCP model, links, switches |
| Internet | IP, subnetting, TCP, UDP |
| Applications | HTTP, DNS, sockets idea |
| Advanced | Routing, NAT, basics of security |

## One click, many protocols

When you open the results page of Riverbend College on hostel Wi‑Fi:

- **Wi‑Fi (802.11)** carries radio frames from your phone to the access point.
- **DHCP** gave your phone its IP address when it joined.
- **DNS** turns the site name into an IP address.
- **TCP** sets up a reliable connection to the server.
- **TLS** encrypts it, and **HTTP** asks for the page.

Each of those is a later lesson.

## Observe on your Mac (no coding required)

| Action | Teaches |
|---|---|
| Toggle Wi‑Fi off/on | Link up/down |
| Open a college site in browser | HTTP over TCP |
| System Settings → Network | IP address on LAN |

## Your first CN numerical: bits vs bytes

Internet plans are sold in **megabits** per second (Mbps); files are measured in **megabytes** (MB). 1 byte = 8 bits.

| Step | Working | Result |
|---|---|---|
| File size | 250 MB lecture video | 250 MB |
| Convert to bits | 250 × 8 | 2000 Mb |
| Divide by speed | 2000 / 50 Mbps | 40 s |

```c
#include <stdio.h>
int main(void) {
  double size_mb = 250.0, speed_mbps = 50.0;
  double megabits = size_mb * 8.0;
  printf("%.0f Mb at %.0f Mbps = %.0f s\n", megabits, speed_mbps, megabits / speed_mbps);
  return 0;
}
```

```output
2000 Mb at 50 Mbps = 40 s
```

This ignores protocol overhead and other users, so real downloads take a little longer.

> warn: The most common slip in CN numericals is mixing **MB** (megabytes) and **Mb** (megabits). Forgetting the × 8 makes your answer 8 times too small.

> tip: Draw a **box diagram** in exams: phone → Wi‑Fi → router → ISP → server. Label **protocol** at each arrow when asked.

?? Computer network connects? | Only printers | Devices that exchange data* | Only phones | Shared links plus agreed rules.
?? Protocol means? | Cable colour | Rules for message format and order* | Wi‑Fi password | Both sides must agree on them.
?? How long does a 100 MB file take at 20 Mbps (ignoring overhead)? | 5 s | 40 s* | 2000 s | 100 × 8 = 800 Mb, and 800 / 20 = 40 s.

Q: Why study networks before cloud or DevOps?
A: Every API call is packets, DNS, TLS, and timeouts — interviews still ask OSI and TCP handshake.
T: Start here


---

## Layered models — OSI and TCP/IP

Networks use **layers** so each part can change without breaking everything — like floors in a hostel: electric, plumbing, rooms. "Explain the OSI model with functions of each layer" is a standard 10-mark question, and MCQs love "which layer does a router work at".

## OSI (7 layers) — names to recall

| # | Layer | PDU | Example |
|---|---|---|---|
| 7 | Application | Message | HTTP, DNS |
| 6 | Presentation | | TLS encryption |
| 5 | Session | | Login session |
| 4 | Transport | Segment | TCP, UDP |
| 3 | Network | Packet | IP, routers |
| 2 | Data link | Frame | MAC, switch |
| 1 | Physical | Bits | Cables, radio |

Memory aid, from layer 1 up: "**P**lease **D**o **N**ot **T**hrow **S**amosa **P**ieces **A**way".

## TCP/IP (4 layers) — practical stack

| TCP/IP | Maps roughly to |
|---|---|
| Application | OSI 5–7 |
| Transport | OSI 4 |
| Internet | OSI 3 |
| Link | OSI 1–2 |

**Encapsulation:** HTTP body → TCP segment → IP packet → Ethernet frame → bits.

## Encapsulation, step by step

Sending a 1000-byte form submission over wired Ethernet (minimum headers, no options):

| Layer adds | Bytes added | Unit size after |
|---|---|---|
| Application data | — | 1000 |
| TCP header | 20 | 1020 (segment) |
| IP header | 20 | 1040 (packet) |
| Ethernet header + trailer (CRC) | 14 + 4 | 1058 (frame) |

Overhead = 58 bytes out of 1058, about 5.5 %. At the receiver each layer strips its own header in reverse order (**decapsulation**).

```c
#include <stdio.h>
int main(void) {
  int data = 1000, tcp = 20, ip = 20, eth = 14 + 4;
  int frame = data + tcp + ip + eth;
  printf("frame %d bytes, overhead %.1f%%\n", frame, 100.0 * (frame - data) / frame);
  return 0;
}
```

```output
frame 1058 bytes, overhead 5.5%
```

## Who works at which layer

| Device or tool | Layer | Looks at |
|---|---|---|
| Hub, cable | 1 | Bits only |
| Switch | 2 | MAC addresses |
| Router | 3 | IP addresses |
| Browser, web server | 7 | HTTP messages |

> warn: Memorise **order** for MCQs; project work cares about **TCP/IP** names.

> tip: In a 10-mark answer, give each OSI layer three things: its main function, its PDU, and one protocol or device. A neat 7-row table like the one above scores well.

?? TCP segment lives at layer? | Network | Transport* | Physical | Transport handles end-to-end delivery.
?? Router works mainly at? | Data link | Network (IP)* | Application | It forwards packets using IP addresses.
?? 1000 bytes of data plus TCP (20), IP (20) and Ethernet (18) gives a frame of? | 1040 bytes | 1058 bytes* | 1000 bytes | 1000 + 20 + 20 + 18.

Q: Advantages of layering?
A: Modularity, easier troubleshooting (ping = network, curl = application), vendors can innovate per layer.
T: Layers


---

## IPv4 addresses and classes (basics)

An **IPv4** address is **32 bits**, written as four decimals **0–255** — your hostel LAN might give `192.168.1.24`. Before you can subnet, you must convert between dotted decimal and binary quickly; that skill alone is worth several marks in every CN paper.

## Parts

| Term | Meaning |
|---|---|
| Network part | Identifies LAN/campus |
| Host part | Identifies one device |
| Subnet mask | Divides network vs host bits |

Example: `192.168.1.24` mask `255.255.255.0` → network `192.168.1.0`, host `.24`.

## Decimal to binary (worked)

Each octet is 8 bits with place values 128, 64, 32, 16, 8, 4, 2, 1.

| Octet | Breakdown | Binary |
|---|---|---|
| 192 | 128 + 64 | 11000000 |
| 168 | 128 + 32 + 8 | 10101000 |
| 1 | 1 | 00000001 |
| 24 | 16 + 8 | 00011000 |

The mask 255.255.255.0 is 24 ones followed by 8 zeros, which is why it is written `/24`.

## Classful addressing (still asked in exams)

| Class | First octet | Default mask | Use |
|---|---|---|---|
| A | 1–126 | /8 | Very large networks |
| B | 128–191 | /16 | Medium networks |
| C | 192–223 | /24 | Small networks |
| D | 224–239 | — | Multicast |
| E | 240–255 | — | Reserved / experimental |

127 is missing from class A because 127.x.x.x is the loopback block. Modern networks use **CIDR** (any prefix length), but the class table is still a standard question.

## Private ranges (RFC 1918)

| Range | Prefix |
|---|---|
| 10.0.0.0 – 10.255.255.255 | 10.0.0.0/8 |
| 172.16.0.0 – 172.31.255.255 | 172.16.0.0/12 |
| 192.168.0.0 – 192.168.255.255 | 192.168.0.0/16 |

## Special addresses (exam)

| Address | Use |
|---|---|
| 127.0.0.1 | Loopback (this machine) |
| 0.0.0.0 | “Any” / not configured |
| 255.255.255.255 | Limited broadcast |

```c
#include <stdio.h>
int main(void) {
  unsigned char o1 = 192, o2 = 168, o3 = 1, o4 = 24;
  unsigned int ip = (o1 << 24) | (o2 << 16) | (o3 << 8) | o4;
  unsigned int mask = 0xFFFFFF00;
  unsigned int net = ip & mask;
  printf("network %u.%u.%u.%u\n", (net >> 24) & 255, (net >> 16) & 255, (net >> 8) & 255, net & 255);
  return 0;
}
```

```output
network 192.168.1.0
```

The router does exactly this: a bitwise **AND** of address and mask gives the network address.

```c
#include <stdio.h>
void bits(unsigned v) {
  for (int i = 7; i >= 0; i--)
    putchar((v >> i) & 1 ? '1' : '0');
}
int main(void) {
  unsigned octets[] = {192, 168, 1, 24};
  for (int k = 0; k < 4; k++) {
    bits(octets[k]);
    putchar(k < 3 ? '.' : '\n');
  }
  return 0;
}
```

```output
11000000.10101000.00000001.00011000
```

> warn: A common mistake is calling 172.32.5.1 private. The private 172 block is only 172.16 to 172.31; 172.32 onward is public.

> note: **IPv6** uses 128 bits (hex groups). Syllabus still drills IPv4 subnetting first.

?? 255.255.255.0 has how many host bits typically? | 32 | 8* | 16 | It is a /24 network.
?? 127.0.0.1 is? | Broadcast | Loopback* | Router default | It is used for local testing.
?? 150.10.4.2 belongs to which class? | A | B* | C | The first octet 150 lies in 128–191.

Q: Public vs private IP?
A: Private ranges (10.x, 172.16–31.x, 192.168.x) used inside campus; NAT translates to public on ISP side.
T: IP addressing


---

## Subnetting — hosts per network

**Subnetting** splits one network into smaller LANs — e.g. separate **CSE lab** and **library** Wi‑Fi. It is the most common CN numerical: "find the network, broadcast and host range" or "divide this /24 into N subnets". Learn the block-size method once and every variant becomes routine.

## CIDR quick idea

`/24` means **24 network bits**, **8 host bits** → \(2^8 - 2 = 254\) usable hosts (minus the network and broadcast addresses, which every ordinary IPv4 subnet reserves; /31 and /32 are special cases).

| Prefix | Mask (dotted) | Host bits | Block size | Usable hosts |
|---|---|---|---|---|
| /24 | 255.255.255.0 | 8 | 256 | 254 |
| /25 | 255.255.255.128 | 7 | 128 | 126 |
| /26 | 255.255.255.192 | 6 | 64 | 62 |
| /27 | 255.255.255.224 | 5 | 32 | 30 |
| /28 | 255.255.255.240 | 4 | 16 | 14 |

Block size = 256 − (last mask octet). For /26: 256 − 192 = 64.

## Worked example

Network `192.168.10.0/26`: block size 64 in the fourth octet (subnets .0, .64, .128, .192); this subnet is .0–.63, usable .1–.62 — **62** hosts.

All four /26 subnets of 192.168.10.0/24:

| Subnet | Network | First host | Last host | Broadcast |
|---|---|---|---|---|
| 1 | .0 | .1 | .62 | .63 |
| 2 | .64 | .65 | .126 | .127 |
| 3 | .128 | .129 | .190 | .191 |
| 4 | .192 | .193 | .254 | .255 |

Which subnet holds 192.168.10.100? 100 lies between 64 and 127, so subnet 2: network .64, broadcast .127.

```c
#include <stdio.h>
int main(void) {
  int prefix = 26;
  int block = 1 << (32 - prefix);
  for (int net = 0; net < 256; net += block)
    printf("192.168.10.%d  hosts .%d-.%d  bcast .%d\n", net, net + 1, net + block - 2, net + block - 1);
  printf("usable hosts per subnet %d\n", block - 2);
  return 0;
}
```

```output
192.168.10.0  hosts .1-.62  bcast .63
192.168.10.64  hosts .65-.126  bcast .127
192.168.10.128  hosts .129-.190  bcast .191
192.168.10.192  hosts .193-.254  bcast .255
usable hosts per subnet 62
```

## Worked example: six labs from one /24

Riverbend College has `192.168.20.0/24` and needs **6** lab subnets.

| Step | Working | Result |
|---|---|---|
| Bits to borrow | 2² = 4 is too few; 2³ = 8 ≥ 6 | borrow 3 bits |
| New prefix | 24 + 3 | /27 |
| Mask | 256 − 32 = 224 | 255.255.255.224 |
| Block size | 2⁵ | 32 |
| Usable hosts each | 32 − 2 | 30 |
| Subnets | .0, .32, .64, .96, .128, .160, .192, .224 | 8 (2 spare) |

If any lab needs more than 30 PCs, /27 is too small — check the host requirement too, not only the subnet count.

> warn: Some books exclude network+broadcast; always write **your formula** on the answer sheet.

> tip: Never convert the whole address to binary in the exam. Find the block size from the mask, list multiples of it in the interesting octet, and read off network and broadcast.

?? /26 leaves host bits? | 26 | 6* | 8 | 32 minus the prefix length.
?? Subnetting main benefit? | Faster CPU | Smaller broadcast domains* | No routers | It gives isolation and security too.
?? In 192.168.10.0/26, what is the broadcast address of the subnet containing .100? | 192.168.10.63 | 192.168.10.127* | 192.168.10.255 | 100 falls in the .64 block, which ends at .127.

Q: Why subtract 2 for usable hosts?
A: The all-zeros host address names the network and the all-ones host address is the broadcast; both are reserved in any subnet except /31 and /32.
T: Subnetting


---

## TCP vs UDP

**Transport** layer delivers data **end-to-end** using **port numbers** (80 for HTTP, 53 for DNS). "Compare TCP and UDP" and "draw the three-way handshake" are among the most asked CN questions in both semester papers and interviews; sequence-number numericals are the follow-up.

## Compare

| | TCP | UDP |
|---|---|---|
| Connection | Connection-oriented | Connectionless |
| Reliability | Ack, retransmit | Best effort |
| Order | In order | Not guaranteed |
| Overhead | Higher | Lower |
| Header size | 20–60 bytes | 8 bytes |
| Flow and congestion control | Yes | No |
| Examples | HTTP, SMTP | DNS queries, live class video (often) |

## Well-known ports

| Port | Protocol |
|---|---|
| 20/21 | FTP data / control |
| 22 | SSH |
| 25 | SMTP (mail) |
| 53 | DNS |
| 80 | HTTP |
| 443 | HTTPS |

## TCP handshake (3-way) — viva diagram

| Step | From | To | Flag |
|---|---|---|---|
| 1 | Client | Server | SYN |
| 2 | Server | Client | SYN-ACK |
| 3 | Client | Server | ACK |

Only after this does **HTTP** request flow (on same connection in HTTP/1.1).

## Worked example: sequence and acknowledgement numbers

Client's initial sequence number (ISN) is 1000, server's is 5000. A SYN uses up one sequence number. The client then sends two segments of 500 bytes each.

| Segment | From | seq | ack | Why |
|---|---|---|---|---|
| SYN | Client | 1000 | — | client ISN |
| SYN-ACK | Server | 5000 | 1001 | next byte expected after the SYN |
| ACK | Client | 1001 | 5001 | handshake done |
| Data, 500 B | Client | 1001 | 5001 | bytes 1001–1500 |
| ACK | Server | 5001 | 1501 | 1001 + 500 |
| Data, 500 B | Client | 1501 | 5001 | bytes 1501–2000 |
| ACK | Server | 5001 | 2001 | 1501 + 500 |

Rule: **ack = next byte the receiver expects** = seq + length.

```c
#include <stdio.h>
int main(void) {
  int seq = 1000 + 1;
  int lengths[] = {500, 500, 300};
  for (int i = 0; i < 3; i++) {
    printf("send seq %d len %d -> ack %d\n", seq, lengths[i], seq + lengths[i]);
    seq += lengths[i];
  }
  return 0;
}
```

```output
send seq 1001 len 500 -> ack 1501
send seq 1501 len 500 -> ack 2001
send seq 2001 len 300 -> ack 2301
```

## Closing a connection

TCP usually closes with four steps: FIN from one side, ACK, FIN from the other side, ACK — because each direction closes separately.

> warn: A common mistake is writing ack = seq + 1 for data segments. The "+1" applies only to SYN and FIN, which use one sequence number each; for data, add the number of bytes.

> tip: Say **UDP is fine when loss is acceptable** (streaming); **TCP when bytes must be correct** (fee payment JSON).

?? Port 80 usually? | DNS | HTTP* | FTP data | It is a well-known port.
?? TCP guarantees? | No delay | Reliable ordered byte stream* | Fixed path | Bandwidth is not guaranteed.
?? A segment has seq 3001 and carries 200 bytes. The receiver's ack is? | 3002 | 3201* | 3200 | The next byte expected is 3001 + 200.

Q: What is a socket?
A: (IP address, port, protocol) endpoint — programming API wraps TCP/UDP send/receive.
T: Transport


---

## HTTP and DNS

**DNS** translates `college.ac.in` → IP. **HTTP** fetches web pages and APIs. "What happens when you type a URL and press Enter?" is the single most common networking interview question, and it is answered with exactly these two protocols plus TCP.

## DNS steps (simplified)

| Step | Who answers |
|---|---|
| 1 | Browser cache |
| 2 | OS resolver |
| 3 | Recursive resolver (ISP/college) |
| 4 | Root → TLD → authoritative |

## DNS record types

| Record | Maps | Example use |
|---|---|---|
| A | Name → IPv4 address | results.college.ac.in → 203.0.113.10 |
| AAAA | Name → IPv6 address | same name over IPv6 |
| CNAME | Name → another name (alias) | www → results.college.ac.in |
| MX | Domain → mail server | where college email is delivered |
| NS | Domain → its name servers | who is authoritative |

## HTTP request/response

| Method | Use |
|---|---|
| GET | Read page or API |
| POST | Submit form / create |
| PUT/PATCH | Update |
| DELETE | Remove |

| Status | Meaning |
|---|---|
| 200 | OK |
| 301/302 | Redirect |
| 404 | Not found |
| 500 | Server error |

An HTTP/1.1 request is plain text: a request line, headers, a blank line, then an optional body. The status line of the reply looks like this:

```bash
printf '%s\n' 'GET /results?roll=101 HTTP/1.1' 'Host: college.ac.in' '' 'HTTP/1.1 200 OK'
```

```output
GET /results?roll=101 HTTP/1.1
Host: college.ac.in

HTTP/1.1 200 OK
```

Real browser adds TLS on port **443** (`https://`).

## Typing a URL, step by step

1. Browser parses `https://college.ac.in/results`.
2. **DNS** lookup gives the server's IP (cache first, then resolvers).
3. **TCP** three-way handshake to port 443.
4. **TLS** handshake: certificate check, session keys.
5. Browser sends `GET /results` with a `Host` header.
6. Server replies `200 OK` with HTML; the browser then fetches CSS, JS and images, often on the same connection.
7. Browser renders the page.

## Worked numerical: first-visit delay

Assume DNS lookup 20 ms and round-trip time (RTT) 30 ms; TCP handshake costs 1 RTT, TLS 1.3 costs 1 RTT, and the HTTP request-reply costs 1 RTT.

| Phase | Time (ms) |
|---|---|
| DNS | 20 |
| TCP handshake | 30 |
| TLS 1.3 | 30 |
| HTTP GET → first byte | 30 |
| Total | 110 |

```bash
echo "first visit: $((20 + 30 + 30 + 30)) ms"
echo "second visit (DNS cached): $((30 + 30 + 30)) ms"
```

```output
first visit: 110 ms
second visit (DNS cached): 90 ms
```

> warn: **HTTPS** = HTTP inside **TLS** tunnel — content encrypted on the wire; still write “HTTP” when describing methods.

> tip: Students often say "DNS uses TCP". Ordinary queries use **UDP** port 53; DNS switches to TCP for large replies and zone transfers. Saying both earns the full mark.

?? DNS primary job? | Encrypt data | Name to IP address* | Route packets | It is an application-layer helper.
?? HTTP status 404 means? | Success | Resource not found* | Redirect | It is a client error.
?? Which DNS record makes www an alias of another name? | A | CNAME* | MX | CNAME means canonical name.

Q: Why not only use IP in the browser?
A: Humans remember names; IPs change when servers move. DNS is the phone book.
T: Application layer


---

## Switches, hubs, and routers

**LAN** devices connect through **switches** (layer 2) and reach other networks via **routers** (layer 3). Exams ask you to count collision and broadcast domains in a diagram, and the lab network in your department is built from exactly these boxes.

## Device roles

| Device | Layer | Forwards using |
|---|---|---|
| Hub (legacy) | 1 | Broadcast — noisy |
| Switch | 2 | MAC address table |
| Router | 3 | IP routing table |

## MAC vs IP

| | MAC | IP |
|---|---|---|
| Scope | One LAN hop | End-to-end path |
| Changes | Fixed on NIC | Can change when you move Wi‑Fi |
| Size | 48 bits | 32 bits (IPv4) |

Switch learns: “port 3 has MAC aa:bb:…” by reading **source** MAC on incoming frames.

## Worked trace: how a switch learns

Three lab PCs: A on port 1, B on port 2, C on port 3. The MAC table starts empty.

| Frame | Learns | Destination known? | Action |
|---|---|---|---|
| A → B | A is on port 1 | No | Flood to ports 2, 3 |
| B → A | B is on port 2 | Yes (port 1) | Forward to port 1 only |
| C → A | C is on port 3 | Yes (port 1) | Forward to port 1 only |
| A → C | (already known) | Yes (port 3) | Forward to port 3 only |

```c
#include <stdio.h>

int table[26];

void frame(char src, int in_port, char dst) {
  table[src - 'A'] = in_port;
  int out = table[dst - 'A'];
  if (out)
    printf("%c->%c: forward to port %d\n", src, dst, out);
  else
    printf("%c->%c: flood (dest unknown)\n", src, dst);
}

int main(void) {
  frame('A', 1, 'B');
  frame('B', 2, 'A');
  frame('C', 3, 'A');
  frame('A', 1, 'C');
  return 0;
}
```

```output
A->B: flood (dest unknown)
B->A: forward to port 1
C->A: forward to port 1
A->C: forward to port 3
```

## Worked numerical: counting domains

Rule: every **switch port** is its own collision domain; every **router interface** is its own broadcast domain; a hub is one collision domain for all its ports.

| Network | Collision domains | Broadcast domains |
|---|---|---|
| 1 hub with 6 PCs | 1 | 1 |
| 1 switch with 6 PCs | 6 | 1 |
| Router with 2 interfaces, a 4-PC switch on each | 4 + 4 + 2 router-to-switch links = 10 | 2 |

## ARP in four steps

1. PC wants to send to 10.20.5.1 but knows only the IP.
2. It broadcasts "Who has 10.20.5.1?" to the whole LAN.
3. The owner replies by unicast with its MAC address.
4. The PC caches the IP → MAC pair and sends the frame.

> warn: A common mistake is saying "a switch separates broadcast domains". It does not — a broadcast frame still reaches every port. Only routers (or VLANs) split broadcast domains.

> note: Home **Wi‑Fi router** = access point + switch + router + NAT in one box.

?? Switch reduces? | IP addresses | Collisions in LAN by sending only to port* | HTTP latency | It is smarter than a hub.
?? Router connects? | Two PCs with cable only | Different IP networks* | Keyboards | It moves packets between subnets.
?? A 12-port switch with a PC on every port has how many broadcast domains? | 12 | 1* | 0 | A switch forwards broadcasts to all ports.

Q: Why both MAC and IP?
A: IP finds destination globally; MAC delivers on the local link hop — ARP maps IP→MAC on LAN.
T: Devices


---

## Routing tables and default gateway

A **router** chooses the **next hop** toward destination IP using a **routing table**. Exams ask "which route matches this address" (longest prefix match) and "find shortest paths with Dijkstra"; in the lab, a wrong default gateway is why a PC reaches the printer but not the internet.

## Sample table (concept)

| Destination | Next hop | Interface |
|---|---|---|
| 192.168.1.0/24 | direct | Wi‑Fi |
| 0.0.0.0/0 | 192.168.1.1 | Wi‑Fi |

`0.0.0.0/0` is **default gateway** — traffic to internet goes to your router.

## Longest prefix match (worked)

When several entries match, the router picks the one with the **longest** prefix (the most specific).

| Destination | Next hop |
|---|---|
| 10.0.0.0/8 | R1 |
| 10.20.0.0/16 | R2 |
| 10.20.5.0/24 | R3 |
| 0.0.0.0/0 | ISP |

| Packet to | Matching entries | Chosen |
|---|---|---|
| 10.20.5.44 | /8, /16, /24, /0 | R3 (/24) |
| 10.20.9.1 | /8, /16, /0 | R2 (/16) |
| 10.99.1.1 | /8, /0 | R1 (/8) |
| 203.0.113.5 | /0 only | ISP |

```c
#include <stdio.h>

unsigned ip(unsigned a, unsigned b, unsigned c, unsigned d) {
  return (a << 24) | (b << 16) | (c << 8) | d;
}

int main(void) {
  unsigned net[] = {ip(10, 0, 0, 0), ip(10, 20, 0, 0), ip(10, 20, 5, 0), 0};
  int len[] = {8, 16, 24, 0};
  const char *hop[] = {"R1", "R2", "R3", "ISP"};
  unsigned dst[] = {ip(10, 20, 5, 44), ip(10, 20, 9, 1), ip(10, 99, 1, 1), ip(203, 0, 113, 5)};
  for (int d = 0; d < 4; d++) {
    int best = -1;
    for (int r = 0; r < 4; r++) {
      unsigned mask = len[r] ? 0xFFFFFFFFu << (32 - len[r]) : 0;
      if ((dst[d] & mask) == net[r] && (best < 0 || len[r] > len[best]))
        best = r;
    }
    printf("packet %d -> %s\n", d + 1, hop[best]);
  }
  return 0;
}
```

```output
packet 1 -> R3
packet 2 -> R2
packet 3 -> R1
packet 4 -> ISP
```

## Distance vector vs link state (one line each)

| Algorithm family | Idea |
|---|---|
| Distance vector (RIP) | Share whole table to neighbours — count hops |
| Link state (OSPF) | Map of topology — Dijkstra shortest path |

## Dijkstra on a tiny campus (worked)

Links with costs: A–B 4, A–C 1, C–B 2, B–D 5, C–D 8. Find shortest paths from A.

| Step | Fixed node | dist B | dist C | dist D |
|---|---|---|---|---|
| start | A (0) | 4 | 1 | ∞ |
| 1 | C (1) | min(4, 1+2) = 3 | 1 | 1+8 = 9 |
| 2 | B (3) | 3 | 1 | min(9, 3+5) = 8 |
| 3 | D (8) | 3 | 1 | 8 |

Shortest path A → D costs 8 via A–C–B–D, even though A–C–D has fewer hops.

**TTL** field in IP drops loops — decremented each hop.

> warn: **ICMP** “time exceeded” is how `traceroute` learns hops — mention in viva if asked about tools.

> tip: In Dijkstra questions, keep one row per step and circle the node you fix in that row. Examiners look for the "min(old, new)" updates, so write them out.

?? Default route sends unknown IPs to? | DNS | Gateway router* | Switch | That is the 0.0.0.0/0 entry.
?? TTL purpose? | Encrypt | Prevent infinite loop* | Speed up TCP | The packet is dropped when TTL reaches 0.
?? Routes 10.0.0.0/8 and 10.20.0.0/16 both match 10.20.9.1. Which is used? | 10.0.0.0/8 | 10.20.0.0/16* | Both alternately | The longest (most specific) prefix wins.

Q: Static vs dynamic routing?
A: Static = admin enters routes; dynamic = protocols (OSPF, BGP) learn changes — campus edge uses BGP to ISP.
T: Routing


---

## Errors, checksums, and congestion

Bits flip on noisy links; networks detect errors and **TCP** also recovers from loss. A CRC division and a congestion-window trace are two of the most common CN numericals, and both explain why a video call on crowded hostel Wi‑Fi stutters instead of simply failing.

## Link-layer error detection

| Technique | Idea | Detects |
|---|---|---|
| Parity | Count of 1-bits even/odd | Any odd number of flipped bits |
| Checksum | Add data words, send the complement | Many errors; used in IP, TCP, UDP headers |
| CRC | Polynomial remainder — strong | All burst errors no longer than the generator degree; used in Ethernet |

## Simple even parity (teaching)

```c
#include <stdio.h>
int main(void) {
  unsigned char data = 0b10110010;
  int ones = 0;
  for (int i = 0; i < 8; i++)
    if ((data >> i) & 1)
      ones++;
  int parity = ones % 2;
  printf("parity bit %d\n", parity);
  return 0;
}
```

```output
parity bit 0
```

The data has four 1s, already even, so the parity bit is 0. If two bits flip, the count stays even and parity misses the error.

## CRC worked example

Data `1101011011`, generator `10011` (degree 4, so append four 0s). Divide using XOR (no carries):

| Step | Working |
|---|---|
| 1 | Message with zeros: 11010110110000 |
| 2 | Long-divide by 10011, XOR at each step where the leading bit is 1 |
| 3 | Remainder (4 bits) = 1110 |
| 4 | Transmit data + remainder: 11010110111110 |

The receiver divides the received 14 bits by 10011; a remainder of 0000 means no error was detected.

```c
#include <stdio.h>
#include <string.h>

int main(void) {
  char msg[32] = "1101011011";
  const char *gen = "10011";
  int g = (int)strlen(gen), n = (int)strlen(msg);
  for (int i = 0; i < g - 1; i++)
    msg[n + i] = '0';
  msg[n + g - 1] = '\0';
  char work[32];
  strcpy(work, msg);
  for (int i = 0; i < n; i++)
    if (work[i] == '1')
      for (int j = 0; j < g; j++)
        work[i + j] = (work[i + j] == gen[j]) ? '0' : '1';
  printf("remainder %s\n", work + n);
  printf("sent %.*s%s\n", n, msg, work + n);
  return 0;
}
```

```output
remainder 1110
sent 11010110111110
```

## Congestion

When routers overflow queues, packets **drop**. TCP backs off (**congestion window**) — UDP does not unless app handles it.

| Signal | Who reacts |
|---|---|
| Packet loss | TCP retransmit |
| ECN bit | TCP slows (if enabled) |

## Congestion window trace (worked)

Window in segments (MSS), threshold starts at 8. **Slow start** doubles each RTT until the threshold, then **congestion avoidance** adds 1 per RTT. A loss at window 12 halves the threshold to 6.

| RTT | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 (after loss) |
|---|---|---|---|---|---|---|---|---|---|
| cwnd | 1 | 2 | 4 | 8 | 9 | 10 | 11 | 12 | Tahoe: 1, Reno (3 dup ACKs): 6 |
| Phase | slow start | slow start | slow start | reaches threshold | linear | linear | linear | loss here | new threshold 6 |

> warn: Students often keep doubling after the threshold. Once cwnd reaches ssthresh, growth becomes **linear** (+1 per RTT) — that is the "additive increase" in AIMD.

> tip: Distinguish **flow control** (receiver buffer) vs **congestion control** (network capacity).

?? CRC mainly detects? | Routing loops | Bit errors* | DNS typos | It sits in the frame trailer.
?? TCP on congestion? | Drops app | Reduces send rate* | Uses UDP | AIMD and modern variants back off.
?? With generator 10011, how many 0s are appended before dividing? | 5 | 4* | 1 | Append as many zeros as the generator's degree, which is length minus 1.

Q: Why checksum at multiple layers?
A: Each layer protects its header+payload scope; only what that layer processes.
T: Reliability


---

## NAT, firewalls, and HTTPS

Home and college networks hide many private IPs behind **NAT**. **Firewalls** filter traffic; **TLS** protects content. These three explain why 2,000 hostel students share a handful of public IPs, why the lab cannot reach an old telnet server, and why the fee portal shows a padlock — all common viva questions.

## NAT (Network Address Translation)

| Inside | Outside world sees |
|---|---|
| 192.168.1.10:5000 | ISP public IP : translated port |

Many devices share one public IP — saves IPv4 addresses.

## NAT table, worked

The hostel router's public IP is 203.0.113.7. Two students open the same results site (203.0.113.80, port 443).

| Private source | Public source after NAT | Destination |
|---|---|---|
| 192.168.1.10:5000 | 203.0.113.7:40001 | 203.0.113.80:443 |
| 192.168.1.22:5000 | 203.0.113.7:40002 | 203.0.113.80:443 |

Both students happened to pick port 5000, so NAT must give them **different public ports**. When a reply arrives at 203.0.113.7:40002, the router looks up the table and sends it to 192.168.1.22:5000. This port-based form is called **PAT** or NAT overload.

Rough capacity: port numbers are 16 bits, so one public IP has at most 65,536 ports, minus reserved ones — tens of thousands of simultaneous connections, not unlimited.

## Firewall rules (idea)

| Rule | Action |
|---|---|
| Allow outbound TCP 443 | Students browse HTTPS |
| Block inbound telnet 23 | Old insecure admin |

Rules are checked **top to bottom**; the first match decides, and a final "deny everything else" rule is common.

## TLS handwave

| Step | Purpose |
|---|---|
| Certificate | Server proves name |
| Key exchange | Shared secret |
| Symmetric encrypt | Fast data transfer |

## Symmetric vs asymmetric

| | Symmetric | Asymmetric |
|---|---|---|
| Keys | One shared secret key | Public key + private key |
| Speed | Fast | Slow |
| Used in TLS for | Bulk data (AES) | Key exchange and certificates |

## Toy cipher (not secure!)

A Caesar shift shows the idea of a shared key: both sides know "shift by 3".

```c
#include <stdio.h>

void shift(const char *in, char *out, int k) {
  int i = 0;
  for (; in[i]; i++)
    out[i] = (char)('A' + (in[i] - 'A' + k + 26) % 26);
  out[i] = '\0';
}

int main(void) {
  char enc[16], dec[16];
  shift("FEESPAID", enc, 3);
  shift(enc, dec, -3);
  printf("cipher %s, back to %s\n", enc, dec);
  return 0;
}
```

```output
cipher IHHVSDLG, back to FEESPAID
```

With only 25 possible keys, anyone can break this by trying them all. Real TLS uses AES with 128- or 256-bit keys, far beyond brute force.

> warn: **VPN** encrypts a tunnel; **HTTPS** encrypts one site — different use cases (whole device vs browser tab).

> tip: NAT is not a security feature by design, but it blocks unsolicited inbound connections as a side effect. Say "NAT saves addresses; the firewall enforces policy" in the viva.

?? NAT rewrites? | DNS names | IP addresses and ports* | MAC only | It happens at the router.
?? HTTPS protects? | CPU speed | Data on the wire from eavesdroppers* | Routing table | It gives confidentiality and integrity.
?? Why does NAT change the source port as well as the IP? | To speed up TCP | So replies to devices sharing one public IP reach the right device* | Because ports are encrypted | The public port is the key the router uses to look up the private address.

Q: Symmetric vs asymmetric crypto in TLS?
A: Asymmetric for safe key setup; symmetric (AES) for bulk data speed after handshake.
T: Security


---

## Mini case — campus LAN to internet

Trace one **assignment upload** from lab PC to cloud storage. This case ties every earlier lesson into one story, which is exactly how a 10-mark "explain with a diagram" question or an interviewer's "walk me through a request" question is framed.

## Path

| Hop | Device | Protocol highlight |
|---|---|---|
| 1 | Lab PC | HTTP POST over TCP |
| 2 | Switch | Ethernet frames by MAC |
| 3 | Department router | IP route to campus core |
| 4 | Campus firewall | Allow 443 outbound |
| 5 | ISP | BGP path to data centre |
| 6 | Server | TLS terminate, store file |

## The upload, step by step

1. The lab PC already has an IP from **DHCP** (10.20.5.44, gateway 10.20.5.1, DNS 10.20.0.53).
2. It asks the campus resolver for the storage site's IP (**DNS**, UDP 53).
3. The destination is outside 10.20.5.0/24, so the frame goes to the gateway's MAC (found with **ARP**).
4. Routers forward the packet hop by hop by **longest prefix match**, lowering **TTL** each time.
5. The campus edge **NAT**s 10.20.5.44 to the college's public IP and the **firewall** allows TCP 443.
6. **TCP** handshake, then **TLS**, then the **HTTP POST** carrying the file.
7. The server replies `201 Created` (or `200 OK`) and the browser shows "uploaded".

## Addressing sketch

| Location | IP type | Example |
|---|---|---|
| Lab PC | Private | 10.20.5.44 |
| Default gateway | Router LAN | 10.20.5.1 |
| DNS | Campus resolver | 10.20.0.53 |

## Bandwidth vs latency (vivas)

| Term | Student feels |
|---|---|
| Bandwidth (Mbps) | Large file download speed |
| Latency (ms RTT) | Video call lag |

```c
#include <stdio.h>
int main(void) {
  double size_mb = 40.0;
  double rate_mbps = 80.0;
  double seconds = (size_mb * 8.0) / rate_mbps;
  printf("download %.1f s\n", seconds);
  return 0;
}
```

```output
download 4.0 s
```

## Worked numerical: two kinds of delay for one packet

One 1500-byte packet crosses a 10 Mbps link to a data centre 2000 km away; signals travel at about 2 × 10⁸ m/s in fibre.

| Delay | Formula | Working | Result |
|---|---|---|---|
| Transmission | size in bits / bandwidth | 1500 × 8 / 10,000,000 s | 1.2 ms |
| Propagation | distance / speed | 2,000,000 m / 200,000,000 m/s | 10 ms |
| Total (ignoring queues) | sum | 1.2 + 10 | 11.2 ms |

```c
#include <stdio.h>
int main(void) {
  double bits = 1500 * 8.0, bw = 10e6;
  double dist = 2000e3, speed = 2e8;
  double tx = bits / bw * 1000, prop = dist / speed * 1000;
  printf("transmission %.1f ms, propagation %.1f ms, total %.1f ms\n", tx, prop, tx + prop);
  return 0;
}
```

```output
transmission 1.2 ms, propagation 10.0 ms, total 11.2 ms
```

A faster link shrinks only the transmission part; the 10 ms of distance stays. That is why buying more bandwidth does not fix video-call lag to a far-away server.

> warn: Do not mix up the two delays. Transmission delay depends on **packet size and bandwidth**; propagation delay depends on **distance and signal speed** and has nothing to do with bandwidth.

> tip: Draw this case in **90 seconds** in exams — layers + devices beats long prose.

?? Bottleneck at 80 Mbps for 40 MB file size math uses? | DNS | Size in bits / rate* | TTL | 40 × 8 / 80 seconds.
?? Private IP 10.x visible on internet? | Yes directly | No — NAT at edge* | Only on Wi‑Fi | It is an RFC 1918 private range.
?? Upgrading the link from 10 Mbps to 100 Mbps changes which delay? | Propagation | Transmission* | Both equally | Propagation depends only on distance and signal speed.

Q: Where would you troubleshoot “site works on phone data but not college Wi‑Fi”?
A: DNS, proxy, firewall blocking port, or captive portal — compare paths.
T: Mini case


---

## Practice — 10 network drills

Suitable for internal marks and campus-placement technical panels. These ten cover the questions that repeat most in CN papers; attempt each one on paper, then compare with the worked solutions.

## Problems

1. List OSI layers 1–4 with one protocol each.
2. Convert mask `/28` to dotted decimal and count usable hosts (class convention).
3. Draw TCP 3-way handshake with SYN, SYN-ACK, ACK.
4. Why is UDP used for DHCP/DNS queries but TCP for HTTP?
5. Difference between hub and switch (two lines).
6. What does ARP do on a LAN?
7. Explain default gateway with a hostel Wi‑Fi example.
8. HTTP 301 vs 302 in one line each.
9. Purpose of TTL in IP header.
10. Viva: circuit switching vs packet switching.

## Hints

| # | Hint |
|---|---|
| 1 | Bits, frames, packets, segments |
| 2 | 32-28=4 host bits → 14 usable |
| 3 | Number each arrow and name the flag on it |
| 4 | Small request, speed; HTTP needs reliability |
| 5 | Who receives a frame? |
| 6 | IP known, MAC unknown |
| 7 | Where does a packet go when the destination is not on your LAN? |
| 8 | Permanent vs temporary |
| 9 | What happens in a routing loop? |
| 10 | Packet = shared links, statistical multiplexing |

> warn: In problem 2, students write 16 hosts. 2⁴ = 16 addresses, but the network and broadcast addresses are reserved, so only 14 are usable.

> tip: For "difference between" questions, answer in a two-column table. It is faster to write and examiners can award marks point by point.

## Solutions

**1.**

| Layer | Name | Protocol / example |
|---|---|---|
| 1 | Physical | Ethernet cable signalling, Wi‑Fi radio |
| 2 | Data link | Ethernet (MAC), ARP is often placed here |
| 3 | Network | IP, ICMP |
| 4 | Transport | TCP, UDP |

**2.** /28 = 28 ones then 4 zeros. Last octet 11110000 = 128 + 64 + 32 + 16 = 240, so the mask is **255.255.255.240**. Host bits = 32 − 28 = 4; addresses = 2⁴ = 16; usable = 16 − 2 = **14**; block size 256 − 240 = 16.

```c
#include <stdio.h>
int main(void) {
  int prefix = 28;
  int h = 32 - prefix;
  unsigned mask = 0xFFFFFFFFu << h;
  printf("mask %u.%u.%u.%u\n", mask >> 24, (mask >> 16) & 255, (mask >> 8) & 255, mask & 255);
  printf("usable %d\n", (1 << h) - 2);
  return 0;
}
```

```output
mask 255.255.255.240
usable 14
```

**3.**

| Step | Direction | Flags | Meaning |
|---|---|---|---|
| 1 | Client → Server | SYN, seq = x | "I want to connect; my numbers start at x" |
| 2 | Server → Client | SYN + ACK, seq = y, ack = x + 1 | "Agreed; mine start at y" |
| 3 | Client → Server | ACK, ack = y + 1 | "Got it" — connection established |

**4.** A DHCP or DNS query is a single small request and reply; setting up a TCP connection (one extra round trip) would cost more than the data itself, and the client simply retries if the reply is lost. DHCP also runs before the client has an IP address, when a TCP connection is not possible. HTTP pages and files must arrive complete and in order, which TCP guarantees.

**5.** A hub (layer 1) repeats every incoming signal out of all ports, so all PCs share one collision domain. A switch (layer 2) learns MAC addresses and forwards each frame only to the port of its destination.

**6.** ARP finds the MAC address for a known IP on the same LAN: the sender broadcasts "who has 10.20.5.1?", the owner replies with its MAC, and the sender caches the pair.

**7.** Your phone on hostel Wi‑Fi is 192.168.1.24/24 with default gateway 192.168.1.1 (the hostel router). To reach the results site, which is not in 192.168.1.0/24, the phone sends the packet to the gateway, and the router forwards it towards the internet.

**8.** 301 Moved Permanently: the resource has a new URL for good, and browsers and search engines should update to it. 302 Found: a temporary redirect, so clients should keep using the original URL next time.

**9.** TTL (time to live) is decremented by 1 at each router; when it reaches 0 the packet is dropped and an ICMP "time exceeded" is sent back. This stops packets circling forever in a routing loop; traceroute uses it to discover each hop.

**10.**

| | Circuit switching | Packet switching |
|---|---|---|
| Path | Dedicated path reserved for the whole call | No reservation; packets share links |
| Resources | Wasted when silent | Used only when sending (statistical multiplexing) |
| Delay | Setup delay, then steady | No setup, but variable queuing delay |
| Example | Old landline telephone | The internet |

?? Packet switching shares? | One dedicated wire per call | Link among many flows* | Only Wi‑Fi | This is statistical multiplexing.
?? ARP maps? | IP to MAC on LAN* | MAC to URL | Port to process | It resolves layer 3 addresses to layer 2.
?? What is the dotted mask for /28? | 255.255.255.224 | 255.255.255.240* | 255.255.255.248 | The last octet 11110000 is 240.

Q: One network skill to practice on a laptop?
A: `ping` for reachability, browser devtools Network tab for HTTP — ties layers to real debugging.
T: Practice


# TAB 12 — OOP Concepts (`cs-oop`)

**Classes, inheritance, polymorphism and design basics — language-neutral for exams and interviews**

## Module map

### Part 1: Start here

- Start here — OOP in any language — `oop-start-here` (`010-start-here.md`)

### Part 2: Core pillars

- Class, object, and message passing — `oop-class-object` (`020-class-object.md`)
- Encapsulation and access control — `oop-encapsulation` (`030-encapsulation.md`)
- Inheritance — is-a relationships — `oop-inheritance` (`040-inheritance.md`)

### Part 3: Design skills

- Polymorphism — one interface, many forms — `oop-polymorphism` (`050-polymorphism.md`)
- Abstraction and interfaces — `oop-abstraction` (`060-abstraction.md`)
- Composition vs inheritance — `oop-composition` (`070-composition.md`)
- Cohesion, coupling, and SOLID sketch — `oop-cohesion-coupling` (`080-cohesion-coupling.md`)

### Part 4: Case and practice

- Mini case — library classes — `oop-mini-library` (`090-mini-library-oop.md`)
- Practice — 10 OOP drills — `oop-practice` (`100-practice.md`)

## Lessons


---

## Start here — OOP in any language

OOP questions appear in almost every semester exam, every campus interview and every project viva: "What are the four pillars?", "Explain polymorphism with an example from your project". This short course gives you clear answers that work whether your lab uses Java, C++, C# or Python.

**Object-oriented programming (OOP)** models software as **objects** that combine **data** (fields) and **behaviour** (methods).

## The four pillars

| Pillar | One-line meaning | College example |
|---|---|---|
| Encapsulation | Keep data private, change it only through methods | `balance` changed only by `deposit()` |
| Inheritance | A child class reuses and extends a parent | `HostelStudent` is a `Student` |
| Polymorphism | One call, different behaviour per type | `fee()` differs for day scholar and hosteller |
| Abstraction | Show what an object does, hide how | `pay(amount)` without the bank's internal steps |

## Why colleges teach OOP

| Benefit | Example |
|---|---|
| Map to real things | `Student`, `FeeBill`, `TrainTicket` |
| Reuse | `SavingsAccount` extends `Account` |
| Hide details | PIN checked inside `withdraw()` |
| Teamwork | One student writes `Library`, another `Member` |

## Procedural vs OOP in one program

The same canteen bill, written as a function and as a class:

```cpp
#include <iostream>
#include <string>
#include <utility>

double billTotal(double price, int qty) { return price * qty; }

class Order {
  std::string item;
  double price;
  int qty;
public:
  Order(std::string i, double p, int q) : item(std::move(i)), price(p), qty(q) {}
  double total() const { return price * qty; }
  void print() const { std::cout << item << " x" << qty << " = Rs " << total() << "\n"; }
};

int main() {
  std::cout << "Procedural: Rs " << billTotal(60, 2) << "\n";
  Order o("Masala Dosa", 60, 2);
  o.print();
  return 0;
}
```

```output
Procedural: Rs 120
Masala Dosa x2 = Rs 120
```

In the procedural version, the data travels separately from the function. In the OOP version, `Order` carries its own data and knows how to total and print itself.

## How this course works

1. Diagrams and tables you can reproduce in a viva.
2. Runnable samples in **C++20** (compiled with `clang++ -std=c++20 -Wall -Wextra -Werror`). The same ideas map directly to Java and C# `class`.
3. A mini case (library system) and 10 practice drills with solutions.

> warn: Common mistake: saying "OOP is faster than procedural code". OOP is about organising code; it is not automatically faster. Say "easier to maintain and extend" instead.

> tip: Interview tip: prepare one class from your own project (login, library, hostel) with its fields, methods and one relationship. Most OOP follow-up questions can be answered from it.

?? OOP bundles? | Only functions | Data and methods in objects* | Only SQL tables | An object holds its state and behaviour together.
?? Inheritance mainly gives? | Faster CPU | Reuse and an is-a relationship* | No classes | The child extends the parent.
?? Which pillar keeps balance private behind deposit()? | Polymorphism | Encapsulation* | Inheritance | Data is hidden and changed through methods.

Q: OOP vs procedural?
A: Procedural code is organised around functions that act on separate data; OOP is organised around objects that own their data and the functions that work on it. For large programs, OOP makes it easier to find, reuse and safely change code.
T: Start here


---

## Class, object, and message passing

"Differentiate class and object" is one of the most repeated two-mark questions in OOP papers. The answer is simple once you see one class producing several objects, each with its own values.

A **class** is the blueprint; an **object** is one instance created from it at run time.

## Class vs object

| | Class | Object |
|---|---|---|
| What | Design, template | A real instance in memory |
| When | Written at compile time | Created at run time |
| How many | One `MenuItem` class | Many items: dosa, idli, tea |
| Memory | No field storage by itself | Each object has its own fields |

## Canteen item example

| Class field | Object value |
|---|---|
| `name` | `"Masala Dosa"` |
| `price` | `60.0` |

```cpp
#include <iostream>
#include <string>
struct MenuItem {
  std::string name;
  double price;
};
int main() {
  MenuItem dosa{"Masala Dosa", 60.0};
  std::cout << dosa.name << " Rs " << dosa.price << "\n";
  return 0;
}
```

```output
Masala Dosa Rs 60
```

## State, behaviour and messages

An object has **state** (its field values) and **behaviour** (its methods). Calling a method on an object is called **message passing**: you send `applyDiscount(10)` to the dosa object, and only that object changes.

```cpp
#include <iostream>
#include <string>
#include <utility>

class MenuItem {
  std::string name;
  double price;
public:
  MenuItem(std::string n, double p) : name(std::move(n)), price(p) {}
  void applyDiscount(int percent) { price -= price * percent / 100; }
  void display() const { std::cout << name << " Rs " << price << "\n"; }
};

int main() {
  MenuItem dosa("Masala Dosa", 60);
  MenuItem tea("Tea", 15);
  dosa.applyDiscount(10);
  dosa.display();
  tea.display();
  return 0;
}
```

```output
Masala Dosa Rs 54
Tea Rs 15
```

What happened, step by step:

1. The **constructor** `MenuItem(...)` runs when each object is created and sets its starting state.
2. `dosa.applyDiscount(10)` sends a message to `dosa` only: 60 − 6 = 54.
3. `tea` is a separate object with separate fields, so it stays at 15.
4. `display()` is marked `const`, meaning it promises not to change the object.

## Identity

Two objects can have equal values and still be different objects. Two `Tea` items at Rs 15 have the same state but different **identity** (different memory addresses).

> warn: Common mistake: saying "a class takes memory for its fields". Only objects store field values. The class is the design; each object created from it gets its own copy of the fields.

> note: In C++, `struct` and `class` are the same except for the default access: `struct` members are public by default, `class` members are private by default.

?? Object is? | A file | An instance of a class* | A function | It lives in memory at run time.
?? `MenuItem dosa{...}` creates? | A class | One object* | An interface | Aggregate initialisation builds one instance.
?? After dosa.applyDiscount(10), the tea price is? | 13.5 | 15* | 54 | Each object has its own state.

Q: What is state vs behaviour?
A: State is the current values of an object's fields, such as marks or balance. Behaviour is the set of methods that read or change that state, such as addMarks() or withdraw().
T: Class and object


---

## Encapsulation and access control

If any part of your hostel app can write `room.beds = -3`, the bug can come from anywhere. **Encapsulation** fixes that: data is private and every change goes through a method that checks the rule. Expect a question on access modifiers in every OOP paper.

Encapsulation hides internal fields and exposes a small **public** API — like an ATM: you press buttons, you never touch the cash drawer.

## Access modifiers

| Modifier | Who can access |
|---|---|
| private | Same class only |
| protected | Class + subclasses (Java: also same package) |
| public | Everyone |

C++ has no "package" level. Java adds a fourth, **package-private** (no keyword), meaning the same package only. C# adds `internal` (same assembly).

## A bank account with one rule

```cpp
#include <iostream>
class BankAccount {
  double balance{0};
public:
  void deposit(double amt) {
    if (amt > 0) balance += amt;
  }
  double getBalance() const { return balance; }
};
int main() {
  BankAccount a;
  a.deposit(500);
  std::cout << "balance " << a.getBalance() << "\n";
  return 0;
}
```

```output
balance 500
```

Writing `a.balance = 99999;` in `main` does not compile: `balance` is private.

## Guarding more rules: hostel room

```cpp
#include <iostream>
#include <string>

class HostelRoom {
  int capacity;
  int occupied{0};
public:
  explicit HostelRoom(int cap) : capacity(cap > 0 ? cap : 1) {}
  bool allot() {
    if (occupied == capacity) return false;
    ++occupied;
    return true;
  }
  bool vacate() {
    if (occupied == 0) return false;
    --occupied;
    return true;
  }
  int freeBeds() const { return capacity - occupied; }
};

int main() {
  HostelRoom r(2);
  for (int i = 1; i <= 3; ++i)
    std::cout << "student " << i << (r.allot() ? " allotted" : " waitlisted") << "\n";
  std::cout << "free beds: " << r.freeBeds() << "\n";
  std::cout << (r.vacate() ? "one bed vacated" : "nothing to vacate") << "\n";
  std::cout << "free beds: " << r.freeBeds() << "\n";
  return 0;
}
```

```output
student 1 allotted
student 2 allotted
student 3 waitlisted
free beds: 0
one bed vacated
free beds: 1
```

How encapsulation protects the room, step by step:

1. `occupied` can only change through `allot()` and `vacate()`.
2. Both methods check the **invariant** `0 <= occupied <= capacity` before changing it.
3. Nobody outside can set `occupied` to 5 or −1, so `freeBeds()` is always correct.
4. If the rule changes (say, reserve one bed for wardens), you edit one class, not the whole program.

## Getters and setters

A getter (`getBalance`) gives read access. Add a setter only if outside code really needs to change the value, and validate inside it. A setter that assigns anything without checks is not encapsulation; it is a public field in disguise.

> warn: Common mistake: making every field private and then adding a plain `setX` for every field. The data is still unprotected. Expose meaningful actions (`deposit`, `allot`) instead of raw setters.

> tip: Exam tip: define encapsulation as "binding data and the methods that operate on it into one unit, and restricting direct access to the data". Then give the bank account example.

?? Encapsulation hides? | Public methods | Internal representation* | Constructors | Data stays behind the public API.
?? deposit checks amt > 0 to? | Slow the code | Reject invalid input* | Bypass the bank | It guards the class invariant.
?? A protected member in C++ can be used by? | Everyone | The class and its subclasses* | Only main | Subclasses inherit access to protected members.

Q: Are getters and setters always needed?
A: No. Add them only when outside code needs that access. A read-only value like an account balance gets a getter but no setter; changes happen through actions like deposit and withdraw that check rules.
T: Encapsulation


---

## Inheritance — is-a relationships

Your library project has `Student` and `Faculty` members who share a name, an ID and a borrow limit rule. Copy-pasting the same fields into both classes means fixing every bug twice. **Inheritance** puts the shared part in a parent once.

**Inheritance** lets a **child** (derived class) reuse and extend a **parent** (base class) — `HostelStudent` **is-a** `Student`.

## Types of inheritance (exam list)

| Type | Shape | Example |
|---|---|---|
| Single | A → B | `Person` → `Student` |
| Multilevel | A → B → C | `Person` → `Student` → `HostelStudent` |
| Hierarchical | A → B, A → C | `Member` → `Student`, `Member` → `Faculty` |
| Multiple | A, B → C | C++ and Python allow it for classes; Java/C# use interfaces |

## Rules of thumb

| Good is-a | Bad is-a |
|---|---|
| Car extends Vehicle | Circle extends Rectangle |
| SavingsAccount extends Account | Stack extends Array (prefer has-a) |

## Reusing parent members

```cpp
#include <iostream>
#include <string>
struct Person {
  std::string name;
  void greet() const { std::cout << "Hi " << name << "\n"; }
};
struct Student : Person {
  int roll{};
  void study() const { std::cout << roll << " studying\n"; }
};
int main() {
  Student s;
  s.name = "Anita";
  s.roll = 101;
  s.greet();
  s.study();
  return 0;
}
```

```output
Hi Anita
101 studying
```

`Student` never declares `name` or `greet()`, yet it has both.

## Constructors and multilevel inheritance

```cpp
#include <iostream>
#include <string>
#include <utility>

class Person {
protected:
  std::string name;
public:
  explicit Person(std::string n) : name(std::move(n)) { std::cout << "Person ctor\n"; }
};

class Student : public Person {
protected:
  int roll;
public:
  Student(std::string n, int r) : Person(std::move(n)), roll(r) { std::cout << "Student ctor\n"; }
};

class HostelStudent : public Student {
  int room;
public:
  HostelStudent(std::string n, int r, int rm) : Student(std::move(n), r), room(rm) {
    std::cout << "HostelStudent ctor\n";
  }
  void card() const { std::cout << name << " roll " << roll << " room " << room << "\n"; }
};

int main() {
  HostelStudent h("Meera", 204, 12);
  h.card();
  return 0;
}
```

```output
Person ctor
Student ctor
HostelStudent ctor
Meera roll 204 room 12
```

How it works, step by step:

1. Constructors run **parent first**: `Person`, then `Student`, then `HostelStudent`.
2. Each child passes values up with the initializer list `: Student(...)`.
3. `name` and `roll` are `protected`, so `HostelStudent::card()` can read them, but `main` cannot.
4. Destructors run in the reverse order: child first, parent last.

> warn: Common mistake: using inheritance only to reuse code when there is no true is-a. `Stack : std::vector` exposes `insert` in the middle, which breaks the idea of a stack. Hold a vector inside instead (composition).

> note: Java and C# allow only **single** class inheritance. C++ allows **multiple** inheritance, which can cause the **diamond problem** when two parents share a grandparent; C++ solves it with `virtual` inheritance.

?? `struct Student : Person` means? | Has-a | Is-a inheritance* | Interface | Student extends Person.
?? Inherited greet() means? | Must rewrite it | Student can call the Person method* | Compile error | That is code reuse.
?? Which constructor runs first for HostelStudent? | HostelStudent | Person* | Student | Base classes are built before derived ones.

Q: Why favour composition when is-a is wrong?
A: Inheritance couples the child tightly to the parent and exposes all of the parent's public methods. Composition (a Car has an Engine) reuses behaviour through a member object, keeps the interface small, and lets you swap the part later.
T: Inheritance


---

## Polymorphism — one interface, many forms

"Explain compile-time and run-time polymorphism with one example each" is a near-certain 5-mark question. The fee module of a college app is the perfect example: every student has a fee, but a hosteller's fee is calculated differently from a day scholar's.

**Polymorphism** ("many forms") lets one name or one call do different things depending on the type.

## Two kinds

| | Compile-time (static) | Run-time (dynamic) |
|---|---|---|
| How | Function **overloading**, operator overloading, templates | **virtual** functions overridden in subclasses |
| Decided by | Compiler, from argument types | The actual object type, while running |
| C++ needs | Different parameter lists | `virtual` + pointer or reference to base |
| Example | `area(int)` vs `area(int, int)` | `Student* s; s->fee()` |

## Run-time polymorphism

| Type | `fee()` |
|---|---|
| DayScholar | Bus pass Rs 1200 |
| Hosteler | Room Rs 45000 |

```cpp
#include <iostream>
struct Student {
  virtual int fee() const = 0;
  virtual ~Student() = default;
};
struct DayScholar : Student {
  int fee() const override { return 1200; }
};
struct Hosteler : Student {
  int fee() const override { return 45000; }
};
int main() {
  DayScholar d;
  Hosteler h;
  Student* s = &d;
  std::cout << s->fee() << "\n";
  s = &h;
  std::cout << s->fee() << "\n";
  return 0;
}
```

```output
1200
45000
```

The same line `s->fee()` gives two answers because `s` points to different object types.

How the call is resolved, step by step:

1. A class with a `virtual` function gets a hidden **vtable**: a table of function addresses.
2. Each object stores a pointer to its class's vtable.
3. `s->fee()` looks up `fee` in the vtable of the object `s` points to, then calls it.
4. Without `virtual`, the compiler would use the pointer's type (`Student`) and never reach the child version.

## Compile-time polymorphism

```cpp
#include <iostream>

int area(int side) { return side * side; }
int area(int length, int width) { return length * width; }
double area(double radius) { return 3.14 * radius * radius; }

int main() {
  std::cout << "square " << area(4) << "\n";
  std::cout << "rectangle " << area(4, 6) << "\n";
  std::cout << "circle " << area(10.0) << "\n";
  return 0;
}
```

```output
square 16
rectangle 24
circle 314
```

The compiler picks the overload from the argument types, so nothing is decided at run time. 3.14 × 10 × 10 = 314.

> warn: Common mistake: forgetting the `virtual` destructor in a polymorphic base class. Deleting a `Hosteler` through a `Student*` then skips the `Hosteler` destructor, which is undefined behaviour in C++.

> tip: Exam tip: write `override` on every overriding function. If the signature does not match the base (for example a missing `const`), the compiler reports an error instead of silently creating a new function.

?? Calling an overridden virtual fee() through a base pointer is? | Compile-time only | Runtime dispatch via the vtable* | A macro | It is dynamic polymorphism.
?? Abstract class with =0 means? | No objects of Student (pure abstract type)* | Delete class | C struct | Must subclass.
?? area(4, 6) is chosen by? | The vtable at run time | The compiler from argument types* | Random choice | That is compile-time polymorphism by overloading.

Q: Can you have polymorphism without inheritance?
A: Yes. Function and operator overloading and C++ templates give compile-time polymorphism without any class hierarchy, and Python uses duck typing (any object with the right method works). Most syllabi still stress the inheritance plus virtual function route.
T: Polymorphism


---

## Abstraction and interfaces

When you pay the college fee online, you choose "pay" and get "success" or "failed". You never see how the bank moves the money. Your code should work the same way: callers see **what** an object does, not **how**. That is abstraction, and "abstract class vs interface" is a favourite interview question.

**Abstraction** shows the **essential** operations and hides the implementation details.

## Interface idea (Java / C# style)

| Method | Contract |
|---|---|
| `pay(amount)` | Debit if funds are enough, report success |
| `name()` | A label for receipts |

## Abstract class vs interface

| | Abstract class | Interface (Java / C#) |
|---|---|---|
| Fields (state) | Yes | No instance fields |
| Constructors | Yes | No |
| Methods with bodies | Yes | Default methods (Java 8+, C# 8+) |
| A class can extend / implement | One | Many |
| C++ equivalent | Class with at least one `= 0` function | Class with only `= 0` functions and no data |

## One contract, two implementations

```cpp
#include <iostream>
#include <string>

class PaymentGateway {
public:
  virtual bool pay(double amt) = 0;
  virtual std::string name() const = 0;
  virtual ~PaymentGateway() = default;
};

class UpiWallet : public PaymentGateway {
  double wallet{1000};
public:
  bool pay(double amt) override {
    if (amt > wallet) return false;
    wallet -= amt;
    return true;
  }
  std::string name() const override { return "UPI wallet"; }
};

class CampusCard : public PaymentGateway {
  int credits{3};
public:
  bool pay(double) override {
    if (credits == 0) return false;
    --credits;
    return true;
  }
  std::string name() const override { return "Campus card"; }
};

void checkout(PaymentGateway& g, double amt) {
  std::cout << g.name() << " pays Rs " << amt << ": " << (g.pay(amt) ? "ok" : "fail") << "\n";
}

int main() {
  UpiWallet u;
  CampusCard c;
  checkout(u, 250);
  checkout(u, 900);
  checkout(c, 60);
  return 0;
}
```

```output
UPI wallet pays Rs 250: ok
UPI wallet pays Rs 900: fail
Campus card pays Rs 60: ok
```

How it works, step by step:

1. `PaymentGateway` is **abstract**: it only lists `pay` and `name` with `= 0`. You cannot create a `PaymentGateway` object.
2. `checkout` takes a `PaymentGateway&`. It has no idea which concrete class it has.
3. The wallet starts at 1000: 250 succeeds (750 left), 900 fails because 900 > 750.
4. The campus card uses a completely different rule (credits), yet `checkout` did not change.

Adding a third method of payment means writing one new class. `checkout` and every other caller stay untouched.

## Abstraction vs encapsulation

| Abstraction | Encapsulation |
|---|---|
| Design level: which operations to expose | Implementation level: how data is protected |
| Answers "what does it do?" | Answers "who may touch the data?" |
| Tool: abstract class, interface | Tool: `private`, methods that check rules |

> warn: Common mistake: forgetting to override one pure virtual function. The child then stays abstract too, and `UpiWallet u;` fails to compile with "cannot declare variable of abstract type".

> note: In C++, the closest thing to a Java interface is a class with only pure virtual functions and a virtual destructor, like `PaymentGateway` above.

?? Abstraction focuses on? | Memory addresses | What an object does* | Private keywords only | It exposes the essential operations.
?? pay(900) on the wallet fails because? | Any amount fails | Only 750 is left in the wallet* | Always fails | The implementation guards the balance.
?? Can you create an object of PaymentGateway? | Yes | No, it has pure virtual functions* | Only on the heap | An abstract class cannot be instantiated.

Q: Difference between abstraction and encapsulation?
A: Abstraction decides which operations to show and hides how they work, using abstract classes or interfaces. Encapsulation protects an object's data by making it private and changing it only through methods that enforce rules. Abstraction is about design; encapsulation is about implementation.
T: Abstraction


---

## Composition vs inheritance

"Favour composition over inheritance" is a line every interviewer expects you to explain. Students often build `class Car extends Engine` in projects because it compiles. It also gives the car a `rpm()` method and makes "a car is an engine", which is wrong.

**Has-a** (**composition**) often beats a weak **is-a** (**inheritance**).

## Relationship words for UML and viva

| Relationship | Meaning | Lifetime | Example |
|---|---|---|---|
| Inheritance | is-a | — | `HostelStudent` is a `Student` |
| Association | uses / knows | Independent | `Student` uses a `Library` |
| Aggregation | has-a, parts can exist alone | Part outlives whole | `Department` has `Professor`s |
| Composition | has-a, strong ownership | Part dies with whole | `Car` has an `Engine`; `Order` has `OrderLine`s |

## Car and engine

| Design | Code smell |
|---|---|
| `Car has Engine` | `Car extends Engine` |

```cpp
#include <iostream>
struct Engine {
  void start() const { std::cout << "engine on\n"; }
};
struct Car {
  Engine engine;
  void drive() const {
    engine.start();
    std::cout << "car moving\n";
  }
};
int main() {
  Car c;
  c.drive();
  return 0;
}
```

```output
engine on
car moving
```

`Car::drive` **delegates** to its part. The engine is created and destroyed with the car: composition.

## Swapping a part at run time

Composition plus an abstract part lets you change behaviour without new subclasses.

```cpp
#include <iostream>
#include <memory>
#include <utility>

struct FeePolicy {
  virtual int fee(int base) const = 0;
  virtual ~FeePolicy() = default;
};
struct Regular : FeePolicy {
  int fee(int base) const override { return base; }
};
struct Scholarship : FeePolicy {
  int fee(int base) const override { return base / 2; }
};

class Admission {
  std::unique_ptr<FeePolicy> policy;
public:
  explicit Admission(std::unique_ptr<FeePolicy> p) : policy(std::move(p)) {}
  void setPolicy(std::unique_ptr<FeePolicy> p) { policy = std::move(p); }
  int payable(int base) const { return policy->fee(base); }
};

int main() {
  Admission a(std::make_unique<Regular>());
  std::cout << "before scholarship: " << a.payable(60000) << "\n";
  a.setPolicy(std::make_unique<Scholarship>());
  std::cout << "after scholarship: " << a.payable(60000) << "\n";
  return 0;
}
```

```output
before scholarship: 60000
after scholarship: 30000
```

With inheritance you would need `RegularAdmission` and `ScholarshipAdmission`, and an object could never switch between them. Here one `Admission` changes its policy while running. This is the **Strategy** design pattern.

## When to use which

| Prefer inheritance when | Prefer composition when |
|---|---|
| True is-a and Liskov substitution holds | You only want to reuse behaviour |
| You need one shared interface for polymorphism | Parts must change at run time |
| The hierarchy is shallow and stable | The "parent" has methods the child should not expose |

> warn: Common mistake: deep inheritance trees (`Person → Student → UGStudent → HostelUGStudent → ...`). Every change at the top ripples down and testing gets hard. Two levels is usually enough; use composition for the rest.

> tip: Viva tip: for composition vs aggregation, ask "if the whole is deleted, does the part die too?" Yes means composition; no means aggregation.

?? Car contains an Engine object. This is? | Inheritance | Composition* | Polymorphism | It is a has-a relationship with ownership.
?? drive() calling engine.start() shows? | Tight coupling is always bad | Delegation to a part* | Multiple inheritance | Composition in action.
?? Why could Admission switch from Regular to Scholarship? | It inherits both | It holds a replaceable policy object* | Templates | The policy is a member, not a base class.

Q: Explain the Liskov substitution principle in plain words.
A: A child object must work anywhere the parent is expected without breaking the parent's promises. Square extending Rectangle is the classic violation: setting the width of a square also changes its height, which surprises code written for rectangles.
T: Composition


---

## Cohesion, coupling, and SOLID sketch

In placement interviews, "What is SOLID?" separates students who wrote code from students who designed it. You do not need to recite a textbook; you need one example from a real project. This lesson gives you two runnable ones.

Good OO design has **high cohesion** (one class, one job) and **low coupling** (few, simple dependencies between classes).

## Cohesion vs coupling

| Term | Good | Bad |
|---|---|---|
| Cohesion | `FeeCalculator` only does fees | God class does UI + DB + email |
| Coupling | Classes talk through small interfaces | Every class knows every other class |

## SOLID (one line each)

| Letter | Idea |
|---|---|
| S | Single responsibility — one reason to change |
| O | Open for extension, closed for modification |
| L | Liskov substitution — a child must work wherever the parent is expected |
| I | Interface segregation — small, focused interfaces |
| D | Depend on abstractions, not concretions |

## S in practice: tax rule in its own class

```cpp
#include <iostream>
class Gst {
public:
  static double on(double base) { return base * 0.05; }
};
class CanteenBill {
  double subtotal;
public:
  explicit CanteenBill(double s) : subtotal(s) {}
  double total() const { return subtotal + Gst::on(subtotal); }
};
int main() {
  CanteenBill b(200);
  std::cout << "total " << b.total() << "\n";
  return 0;
}
```

```output
total 210
```

`CanteenBill` computes the total; the GST rule lives in `Gst`. If the rate changes, only `Gst` changes: one reason to change per class.

## D in practice: loosening coupling

Here the report screen depends on an abstract `MarksSource`, not on a concrete database class.

```cpp
#include <iostream>
#include <vector>

struct MarksSource {
  virtual std::vector<int> marks() const = 0;
  virtual ~MarksSource() = default;
};

struct FakeMarks : MarksSource {
  std::vector<int> marks() const override { return {72, 31, 88}; }
};

class ReportScreen {
  const MarksSource& source;
public:
  explicit ReportScreen(const MarksSource& s) : source(s) {}
  void show() const {
    int passed = 0;
    for (int m : source.marks())
      if (m >= 35) ++passed;
    std::cout << "passed " << passed << " of " << source.marks().size() << "\n";
  }
};

int main() {
  FakeMarks fake;
  ReportScreen screen(fake);
  screen.show();
  return 0;
}
```

```output
passed 2 of 3
```

How it lowers coupling, step by step:

1. `ReportScreen` only knows `MarksSource`, an abstraction.
2. In tests we pass `FakeMarks`; in the real app we pass a class that reads the database.
3. Replacing MySQL with SQLite changes one class, not the screen.
4. The dependency is handed in through the constructor (**dependency injection**).

> warn: Common mistake: a `ReportScreen` that creates `MySqlConnection` inside its own methods. The screen can then never be tested without a running database, and every database change forces UI changes.

> tip: Placement tip: pick **one** SOLID letter and tie it to a real class from your project, for example "Single responsibility: I split email sending out of `RegistrationController` into `EmailService`."

?? High cohesion means? | Many unrelated jobs | One focused purpose per class* | Many globals | It matches single responsibility.
?? Depending on an abstraction supports which principle? | SOLID D* | Only C language rules | No interfaces | Inject a MarksSource instead of a concrete database class.
?? How many marks pass in the FakeMarks sample? | 3 | 2* | 1 | 72 and 88 are at least 35.

Q: What are signs of low cohesion in student code?
A: One huge file or class that mixes HTML, SQL queries, validation and email sending, so every change touches it. Split it by responsibility: a page class, a repository for data, a validator and a mail service.
T: Design


---

## Mini case — library classes

"Design the classes for a library management system" is one of the most common OOP case questions in exams and interviews. This mini case turns the library you may have modelled in the DBMS course into classes, relationships and working code.

## Class diagram (table)

| Class | Key fields | Methods |
|---|---|---|
| Member | id, name, maxBooks | borrow(), returnBook() |
| Book | isbn, title | — |
| BookCopy | copyId, available | lend(), giveBack() |
| Loan | copy, member, days | fine() |

## Collaborations

| From | To | Relationship |
|---|---|---|
| BookCopy | Book | Each copy is of one book (association) |
| Loan | BookCopy | Uses one copy |
| Member | Loan | Has many loans |
| Library | BookCopy | Owns its copies (composition) |

## Version 1: the core rule

```cpp
#include <iostream>
#include <string>
#include <utility>
class BookCopy {
  bool available{true};
public:
  bool lend() {
    if (!available) return false;
    available = false;
    return true;
  }
};
class Member {
  std::string name;
public:
  explicit Member(std::string n) : name(std::move(n)) {}
  bool borrow(BookCopy& c) {
    return c.lend();
  }
};
int main() {
  Member m("Anita");
  BookCopy c;
  std::cout << (m.borrow(c) ? "issued" : "busy") << "\n";
  std::cout << (m.borrow(c) ? "issued" : "busy") << "\n";
  return 0;
}
```

```output
issued
busy
```

## Version 2: loans, limits and fines

```cpp
#include <iostream>
#include <string>
#include <utility>
#include <vector>

class BookCopy {
  std::string title;
  bool available{true};
public:
  explicit BookCopy(std::string t) : title(std::move(t)) {}
  bool lend() { if (!available) return false; available = false; return true; }
  void giveBack() { available = true; }
  const std::string& name() const { return title; }
};

class Loan {
  BookCopy* copy;
  int days;
public:
  Loan(BookCopy* c, int d) : copy(c), days(d) {}
  int fine() const { return days > 14 ? (days - 14) * 2 : 0; }
  BookCopy* item() const { return copy; }
};

class Member {
  std::string name;
  std::size_t maxBooks;
  std::vector<Loan> loans;
public:
  Member(std::string n, std::size_t max) : name(std::move(n)), maxBooks(max) {}
  bool borrow(BookCopy& c, int daysKept) {
    if (loans.size() == maxBooks || !c.lend()) return false;
    loans.emplace_back(&c, daysKept);
    return true;
  }
  int returnAll() {
    int total = 0;
    for (const Loan& l : loans) {
      total += l.fine();
      l.item()->giveBack();
    }
    loans.clear();
    return total;
  }
};

int main() {
  BookCopy dbms("DBMS Concepts"), os("Operating Systems"), cn("Computer Networks");
  Member ravi("Ravi", 2);
  std::cout << "DBMS: " << (ravi.borrow(dbms, 10) ? "issued" : "refused") << "\n";
  std::cout << "OS: " << (ravi.borrow(os, 20) ? "issued" : "refused") << "\n";
  std::cout << "CN: " << (ravi.borrow(cn, 5) ? "issued" : "refused") << "\n";
  std::cout << "fine on return: Rs " << ravi.returnAll() << "\n";
  std::cout << "OS: " << (ravi.borrow(os, 3) ? "issued again" : "refused") << "\n";
  return 0;
}
```

```output
DBMS: issued
OS: issued
CN: refused
fine on return: Rs 12
OS: issued again
```

Step by step:

1. Ravi's limit is 2, so the third request (CN) is refused even though the copy is free.
2. OS was kept 20 days: (20 − 14) × Rs 2 = Rs 12. DBMS (10 days) has no fine.
3. `returnAll` gives the copies back, so OS can be issued again.
4. Each rule lives in the class that owns the data: availability in `BookCopy`, fine in `Loan`, limit in `Member`.

> warn: Common mistake: putting every rule inside one `Library` class with arrays of strings. It works for the demo and becomes impossible to change. Give each rule to the class that holds the data it needs.

> note: A full system would store loans in a database and pass dates instead of day counts. The class diagram stays the same; only persistence is added.

?? Second borrow of the same copy fails because? | The member is blocked | The copy is not available* | No SQL | lend() guards the copy's state.
?? Loan as a separate class stores? | Only the ISBN | The issue record: which copy, for how long* | A CPU id | It is a historical fact with its own rule (the fine).
?? Why was CN refused? | The copy was busy | Ravi already had his limit of 2 books* | CN does not exist | Member enforces maxBooks.

Q: How does this case link to the ER diagram from the DBMS course?
A: Entities such as Member, Book, Copy and Loan become classes; their attributes become fields; one-to-many relationships become collections (a Member has many Loans) in code and foreign keys in tables. It is the same model in two notations.
T: Mini case


---

## Practice — 10 OOP drills

These ten drills match the OOP questions that come up in semester papers, lab vivas and campus interviews. Attempt each on paper or in code first, then compare with the worked solutions below. Tie your own answers to college life: fees, hostel, sports, train tickets.

## Problems

| # | Grade | Topic |
|---|---|---|
| 1–3 | Easy | Class basics, encapsulation, inheritance |
| 4–6 | Medium | Polymorphism, interfaces, composition |
| 7–10 | Viva / interview | SOLID, coupling, UML, diamond problem |

1. **Easy.** Define class, object, attribute and method using a `TrainTicket` example.
2. **Easy.** Show encapsulation: private `pin`, public `withdraw(amount, pin)`.
3. **Easy.** When is inheritance appropriate for `Employee` → `Professor`?
4. **Medium.** Explain compile-time vs run-time polymorphism with one example each.
5. **Medium.** Compare an interface and an abstract class in at least four rows.
6. **Medium.** Why is composition better than `class Stack extends Array`?
7. **Viva.** Name two SOLID principles and apply them to a login module.
8. **Viva.** What is tight coupling between `Ui` and `MySqlConnection`? How do you loosen it?
9. **Viva.** Draw a 3-class diagram: User, Order, Product (associations only).
10. **Interview.** Explain the multiple-inheritance diamond problem in C++ and its fix.

## Hints

| # | Hint |
|---|---|
| 2 | Wrong PIN or amount above balance must not change the balance |
| 4 | Overload = compile time; virtual override = run time |
| 6 | What extra public methods would the stack inherit? |
| 8 | Introduce a repository interface between UI and DB |
| 10 | Two paths to the same base give two copies of its data |

> warn: Common mistake: answering "inheritance" for every relationship question. Check is-a first; if the sentence sounds wrong ("an order is a product"), it is association or composition.

> tip: In a viva, draw first, then talk. A small class box with fields and methods earns marks even if your sentence is not perfect.

## Solutions

**1. TrainTicket.** The class `TrainTicket` is the design. An object is one ticket, e.g. PNR 4521, Pune to Nagpur. Attributes are its fields (`pnr`, `from`, `to`, `fare`). Methods are its behaviour (`print()`, `cancel()`).

```cpp
#include <iostream>
#include <string>
#include <utility>
class TrainTicket {
  int pnr;
  std::string from, to;
  int fare;
public:
  TrainTicket(int p, std::string f, std::string t, int fr)
      : pnr(p), from(std::move(f)), to(std::move(t)), fare(fr) {}
  void print() const { std::cout << "PNR " << pnr << " " << from << "-" << to << " Rs " << fare << "\n"; }
};
int main() {
  TrainTicket t(4521, "Pune", "Nagpur", 450);
  t.print();
  return 0;
}
```

```output
PNR 4521 Pune-Nagpur Rs 450
```

**2. Encapsulated ATM account.**

```cpp
#include <iostream>
class Account {
  int pin;
  double balance;
public:
  Account(int p, double b) : pin(p), balance(b) {}
  bool withdraw(double amt, int enteredPin) {
    if (enteredPin != pin || amt <= 0 || amt > balance) return false;
    balance -= amt;
    return true;
  }
  double getBalance() const { return balance; }
};
int main() {
  Account a(1234, 2000);
  std::cout << (a.withdraw(500, 1111) ? "ok" : "wrong pin") << "\n";
  std::cout << (a.withdraw(500, 1234) ? "ok" : "refused") << "\n";
  std::cout << (a.withdraw(5000, 1234) ? "ok" : "refused") << "\n";
  std::cout << "balance " << a.getBalance() << "\n";
  return 0;
}
```

```output
wrong pin
ok
refused
balance 1500
```

**3. Employee → Professor.** It fits when every professor truly is an employee and can be used anywhere an employee is expected: both have an employee ID, salary and leave rules, and `Professor` adds `subjects` and `publications`. If a "professor" can be a visiting guest who is not on the payroll, use composition (a `Person` with an optional `Employment` record) instead.

**4. Two kinds of polymorphism.** Compile time: overloaded `area(int)` and `area(int, int)`, chosen by the compiler. Run time: a virtual `area()` called through a base pointer, chosen by the object's real type.

```cpp
#include <iostream>
int area(int s) { return s * s; }
int area(int l, int w) { return l * w; }
struct Shape {
  virtual int area() const = 0;
  virtual ~Shape() = default;
};
struct Square : Shape {
  int side;
  explicit Square(int s) : side(s) {}
  int area() const override { return side * side; }
};
int main() {
  std::cout << "overload: " << area(3) << " " << area(3, 5) << "\n";
  Square sq(4);
  Shape* p = &sq;
  std::cout << "virtual: " << p->area() << "\n";
  return 0;
}
```

```output
overload: 9 15
virtual: 16
```

**5. Interface vs abstract class.**

| | Interface | Abstract class |
|---|---|---|
| State | No instance fields | Can have fields |
| Constructor | No | Yes |
| Method bodies | Default and static methods (Java 8+, C# 8+) | Any |
| How many per class | Many | One |
| Use for | A capability (`Printable`) | A shared base (`Account`) |

**6. Stack vs Array.** If `Stack` extends `Array`, it inherits `insertAt(i)` and `get(i)`, so callers can break last-in-first-out order. With composition the stack holds an array privately and exposes only `push`, `pop` and `top`.

**7. SOLID in a login module.** Single responsibility: `LoginController` handles the request, `PasswordHasher` hashes, `UserRepository` reads users; a hashing change touches only one class. Dependency inversion: `LoginController` depends on an `IUserRepository` interface, so tests can pass an in-memory repository.

**8. Loosening Ui–MySqlConnection coupling.** Tight coupling means `Ui` creates and calls `MySqlConnection` directly, so it cannot run without MySQL. Introduce a repository interface and inject it:

```cpp
#include <iostream>
#include <string>
struct StudentRepo {
  virtual std::string nameOf(int roll) const = 0;
  virtual ~StudentRepo() = default;
};
struct InMemoryRepo : StudentRepo {
  std::string nameOf(int roll) const override { return roll == 101 ? "Anita" : "unknown"; }
};
class Ui {
  const StudentRepo& repo;
public:
  explicit Ui(const StudentRepo& r) : repo(r) {}
  void show(int roll) const { std::cout << roll << ": " << repo.nameOf(roll) << "\n"; }
};
int main() {
  InMemoryRepo repo;
  Ui ui(repo);
  ui.show(101);
  ui.show(999);
  return 0;
}
```

```output
101: Anita
999: unknown
```

A `MySqlRepo` class implementing `StudentRepo` is used in production; `Ui` never changes.

**9. Class diagram.** User 1 —— * Order (a user places many orders). Order * —— * Product, usually resolved through an `OrderLine` class holding quantity and price. Product has no link back to User.

| Class | Fields | Association |
|---|---|---|
| User | id, name | places many Orders |
| Order | id, date | belongs to one User; contains many Products |
| Product | id, title, price | appears in many Orders |

**10. Diamond problem.** `TA` inherits from `Student` and `Employee`, both of which inherit `Person`. Without help, `TA` gets two `Person` parts and `name` is ambiguous. Declaring `virtual` inheritance shares one `Person`:

```cpp
#include <iostream>
#include <string>
struct Person { std::string name{"Kiran"}; };
struct Student : virtual Person {};
struct Employee : virtual Person {};
struct TA : Student, Employee {};
int main() {
  TA t;
  std::cout << "TA name: " << t.name << "\n";
  std::cout << "one Person part: " << (&t.Student::name == &t.Employee::name ? "yes" : "no") << "\n";
  return 0;
}
```

```output
TA name: Kiran
one Person part: yes
```

Without `virtual`, `t.name` does not compile ("ambiguous"). Java and C# avoid the problem by allowing only one base class plus interfaces.

?? Runtime polymorphism in C++ needs? | No virtual | A virtual function called through a pointer or reference* | Only structs | That enables dynamic dispatch.
?? Loose coupling is achieved via? | Global variables | Abstractions such as interfaces* | Copy-paste | Depend on contracts, not concrete classes.
?? How many Person parts does TA have with virtual inheritance? | Two | One* | Zero | Virtual inheritance shares a single base subobject.

Q: What is one OOP mistake freshers make in projects?
A: Turning every relationship into inheritance. Many links are has-a (composition) or simply uses (association), and forcing them into is-a creates fragile hierarchies that are hard to change.
T: Practice

