---
id: pb-mini-project-fees
title: Mini project — semester fee receipt
level: 2
minutes: 14
module: Part 3: Projects and practice
---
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
