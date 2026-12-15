---
id: pb-functions
title: Functions — name a block of work
level: 1
minutes: 9
module: Part 2: Core ideas
---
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
