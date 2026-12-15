---
id: rn-props
title: Props — data from parent to child
level: 1
minutes: 12
module: Part 2: Components and hooks
---
**Props** are how a parent screen passes data down — student name, fee amount, whether the row is paid. They are **read-only** in the child: if the amount changes, the **parent** re-renders and passes new props; the child never writes to `props.amount`. This one-way flow is why a React screen is easy to reason about: to find who changed a value, look up the tree, never down.

## How props work, step by step

1. The parent writes `<FeeRow label="Lab" amount={1200} />`.
2. React collects the attributes into one object: `{ label: "Lab", amount: 1200 }`.
3. It calls `FeeRow(props)`; the child destructures what it needs.
4. Next time the parent renders with different values, React calls `FeeRow` again with a new object.

Strings can be passed in quotes; everything else (numbers, booleans, objects, functions) goes inside `{ }`.

## Fee row logic you can test in Node

```javascript
function FeeRow({ label, amount, paid }) {
  const status = paid ? "Paid" : "Due";
  return `${label}: Rs ${amount} (${status})`;
}
console.log(FeeRow({ label: "Lab", amount: 1200, paid: false }));
console.log(FeeRow({ label: "Exam", amount: 800, paid: true }));
```

```output
Lab: Rs 1200 (Due)
Exam: Rs 800 (Paid)
```

## Defaults and callback props

Default values in the parameter list protect you from missing data. A function passed as a prop lets the child report an event *up* without owning the data.

```javascript
function PayButton({ amount = 0, label = "Pay", onPay }) {
  if (amount <= 0) return "nothing to pay";
  onPay(amount);
  return `${label} Rs ${amount}`;
}
const paid = [];
console.log(PayButton({ amount: 1500, onPay: (a) => paid.push(a) }));
console.log(PayButton({}));
console.log(`parent recorded ${paid.join(",")}`);
```

```output
Pay Rs 1500
nothing to pay
parent recorded 1500
```

## The same idea in a real component

```javascript
// nocheck
// FeeList.jsx
import { useState } from "react";
import { Pressable, StyleSheet, Text, View } from "react-native";

function FeeRow({ label, amount = 0, paid, onPay, children }) {
  return (
    <View style={styles.row}>
      <View>
        <Text style={styles.label}>{label}</Text>
        {children}
      </View>
      {paid ? (
        <Text>Paid</Text>
      ) : (
        <Pressable onPress={() => onPay(label)} style={styles.btn}>
          <Text style={styles.btnText}>Pay Rs {amount}</Text>
        </Pressable>
      )}
    </View>
  );
}

export default function FeeList() {
  const [paidHeads, setPaidHeads] = useState([]);
  const markPaid = (label) => setPaidHeads((prev) => [...prev, label]);
  return (
    <View style={styles.screen}>
      <FeeRow label="Hostel" amount={18000} paid={paidHeads.includes("Hostel")} onPay={markPaid}>
        <Text style={styles.hint}>Due 15 July</Text>
      </FeeRow>
      <FeeRow label="Canteen" amount={2400} paid={paidHeads.includes("Canteen")} onPay={markPaid} />
    </View>
  );
}

const styles = StyleSheet.create({
  screen: { padding: 16, gap: 12 },
  row: { flexDirection: "row", justifyContent: "space-between", alignItems: "center" },
  label: { fontWeight: "600" },
  hint: { color: "#666" },
  btn: { backgroundColor: "#1c7ed6", paddingHorizontal: 12, paddingVertical: 8, borderRadius: 6 },
  btnText: { color: "white" },
});
```

The parent owns `paidHeads`; `FeeRow` only displays and calls `onPay`. Whatever sits between `<FeeRow>` and `</FeeRow>` arrives as `children`.

## Props vs state (interview table)

| | Props | State |
|---|---|---|
| Owned by | Parent | Current component |
| Changed by | Parent re-render | Hook setter (`setX`) |
| Direction | One-way down | Local |
| Flutter analogue | Constructor fields of a widget | `State` / `setState` |

> tip: Destructure in the parameter list: `function Card({ title, children })` — `children` is everything between the opening and closing tags.

> warn: Spreading unknown API JSON straight into props (`<FeeRow {...apiItem} />`) without checking can crash render when `amount` is undefined. Give defaults (`amount = 0`) or validate first. The common mistake to spot: a child doing `props.amount = 0` — props objects are frozen in development, so it throws.

?? Props flow? | Child to parent | Parent to child* | Global only | One-way down.
?? Child should mutate props? | Yes to cache | Never* | Only numbers | Parent owns the source of truth.
?? How does a child tell the parent a button was pressed? | Edits props | Calls a function passed as a prop* | Uses a global variable | Callback props lift events up.

Q: How pass a function as prop?
A: Parent passes `onPay={() => startPayment(roll)}`; the child calls `onPay()` in its button's `onPress`. The data and the logic stay in the parent; the child only reports the event.
T: Props

Q: What is prop drilling and how do you avoid it?
A: Passing a prop through several components that do not use it just to reach a deep child. Fix it with composition (pass `children`), React Context for app-wide values like the logged-in student, or a state library for larger apps.
T: Props
