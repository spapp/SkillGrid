---
id: pb-lists
title: Lists and indexing
level: 1
minutes: 8
module: Part 2: Core ideas
---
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
