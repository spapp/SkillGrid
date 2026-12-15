---
id: c-functions
title: Functions and parameters
level: 2
minutes: 10
module: Part 3: Functions and arrays
---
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
