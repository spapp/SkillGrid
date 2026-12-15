---
id: rn-js-basics
title: JavaScript you need for RN
level: 1
minutes: 14
module: Part 1: Start here
---
React Native is still **JavaScript**. You do not need every new language feature on day one — but **arrow functions**, **destructuring**, **array methods**, **spread**, **modules**, and **async/await** appear in every RN job screen and lab exam that includes a JS snippet. Every hook and prop you write later is built from these pieces.

## const, let, and arrow functions

`const` means the *binding* cannot be reassigned; the array it points to can still change. Arrow functions are short functions you pass to `map`, `filter`, and event handlers like `onPress`.

```javascript
const feeHeads = ["tuition", "lab", "exam"];
const total = feeHeads
  .map((h) => h.toUpperCase())
  .join(",");
console.log(total);
```

```output
TUITION,LAB,EXAM
```

## Objects and destructuring (props preview)

```javascript
const student = { name: "Anita", roll: 101, branch: "CSE" };
const { name, roll } = student;
const label = `${name} (${roll})`;
console.log(label);
```

```output
Anita (101)
```

## Array methods and spread: the state toolkit

React decides whether to re-render by checking if the new state is a **different object** (`Object.is`). So you never edit an array in place; you build a new one. `filter`, `map`, `reduce` and spread `...` all return new values.

```javascript
const marks = [
  { subject: "Maths", score: 78 },
  { subject: "Physics", score: 34 },
  { subject: "Chemistry", score: 62 },
];
const failed = marks.filter((m) => m.score < 40).map((m) => m.subject);
const avg = marks.reduce((sum, m) => sum + m.score, 0) / marks.length;
const updated = marks.map((m) => (m.subject === "Physics" ? { ...m, score: 41 } : m));
console.log(failed.join(", "));
console.log(avg.toFixed(1));
console.log(updated === marks, updated[1].score, marks[1].score);
```

```output
Physics
58.0
false 41 34
```

The last line is the key idea: `updated` is a new array, the original is untouched, so React would see the change.

## async/await (fetch preview)

```javascript
async function loadFee() {
  // In the app this will be await fetch(...)
  return { due: 4500, currency: "INR" };
}
const fee = await loadFee();
console.log(`${fee.currency} ${fee.due}`);
```

```output
INR 4500
```

An `async` function always returns a Promise; `await` pauses that function (not the whole app) until the Promise settles. Wrap real network calls in `try/catch`.

## Features you will meet daily

| Feature | RN use | Dart equivalent |
|---|---|---|
| `import` / `export` | Split screens into files | `import 'file.dart'` |
| `?.` optional chaining | Safe `user?.profile?.name` | `?.` |
| `??` nullish coalescing | Default when value is null/undefined | `??` |
| Spread `{ ...obj }` | Copy state before updating | `copyWith` |
| Template literal `` `${x}` `` | Build labels | `'$x'` interpolation |

> tip: Use **TypeScript** (`.tsx`) — the Expo template already does. Props become self-documenting (`roll: number`), and most teams use it in production.

> warn: **Mutating** arrays/objects in state (`arr.push(x)`, `obj.name = "x"`) keeps the same reference, so React may skip the re-render. Always copy: `setItems([...items, x])`. Also note `??` differs from `||`: `0 || 100` is `100`, but `0 ?? 100` is `0` — use `??` for a fee that can legitimately be zero.

## Interview angle

Expect “what is the output” questions on `==` vs `===` (always use `===`), `let` vs `var` scope, and whether `map` changes the original array (it does not).

?? What does the total variable hold after map then join? | One comma-joined string* | A number | A Promise | map returns a new array; join turns it into a string.
?? Destructuring { name, roll }? | Creates globals | Pulls fields from student* | Deletes keys | Same pattern as reading props.
?? Why build a new array with map or spread instead of push? | It is faster | React compares references to detect changes* | push is deprecated | Same reference means React may skip the update.

Q: var vs let in 2026 code?
A: Avoid `var` — it is function-scoped and hoisted, so a loop variable leaks out and closures capture the wrong value. Use `const` by default and `let` only when reassignment is required; both are block-scoped.
T: JavaScript

Q: What is the difference between ?? and ||?
A: `||` falls back on any falsy value (`0`, `""`, `false`, `null`, `undefined`). `??` falls back only on `null` or `undefined`, so a balance of `0` or an empty name is kept.
T: JavaScript
