---
id: rn-context-state
title: Context and lifting state
level: 2
minutes: 14
module: Part 4: State and architecture
---
In a hostel fee app, the logged-in student's **roll** is needed on the fee home, the receipt list and the profile screen. Passing it as a prop through every layer ("prop drilling") makes each middle component carry data it never uses. React gives you two tools: **lifting state** moves data up to the lowest component that all users share, and **Context** lets any component below a provider read a value directly.

## Lifting state, step by step

1. Find the components that need the same data (Login sets the roll, FeeHome reads it).
2. Find their closest common parent.
3. Move the `useState` into that parent.
4. Pass the value down as props and pass a setter (or a callback) to the child that changes it.

```javascript
function totalDue(heads) {
  return heads.reduce((s, h) => s + h.due, 0);
}
const shared = { roll: 101, heads: [{ due: 1000 }, { due: 500 }] };
console.log(`${shared.roll} due ${totalDue(shared.heads)}`);
```

```output
101 due 1500
```

The parent holds `shared`; Login and FeeHome read it through props. That works well for two or three siblings. When the data is needed many levels down, move to Context.

## Context with a custom hook

```javascript
// nocheck
import { createContext, useContext, useMemo, useState } from "react";
import { Pressable, Text, View } from "react-native";

const SessionContext = createContext(null);

export function SessionProvider({ children }) {
  const [roll, setRoll] = useState(null);
  // Memoize so consumers re-render only when roll changes.
  const value = useMemo(() => ({ roll, setRoll }), [roll]);
  return <SessionContext value={value}>{children}</SessionContext>;
}

export function useSession() {
  const ctx = useContext(SessionContext);
  if (ctx === null) throw new Error("useSession must be used inside SessionProvider");
  return ctx;
}

function FeeHeader() {
  const { roll, setRoll } = useSession();
  return (
    <View>
      <Text>{roll ? `Roll ${roll}` : "Not signed in"}</Text>
      <Pressable onPress={() => setRoll(101)} accessibilityRole="button">
        <Text>Sign in as 101</Text>
      </Pressable>
    </View>
  );
}

export default function App() {
  return (
    <SessionProvider>
      <FeeHeader />
    </SessionProvider>
  );
}
```

How it works: the provider stores state, exposes it as `value`, and every component that calls `useContext(SessionContext)` re-renders when that value changes. In React 19 you can render `<SessionContext value={...}>` directly; older code writes `<SessionContext.Provider value={...}>`, which still works. The custom hook hides the context object and gives a clear error if someone forgets the provider.

| Approach | When |
|---|---|
| `useState` only | One screen |
| Lifted state | Two or three siblings |
| Context | Theme, auth session, locale: changes rarely, read widely |
| Zustand / Redux Toolkit | Large apps, many slices, frequent updates |

## React Native vs Flutter

| Idea | React Native | Flutter |
|---|---|---|
| Share a value down the tree | Context | `InheritedWidget` / Provider |
| App-wide store | Zustand, Redux Toolkit | Riverpod, Bloc |
| Read it | `useContext` / custom hook | `ref.watch` / `context.watch` |

> tip: Flutter's Riverpod maps to **context plus custom hooks** or a small store like Zustand. The interview talking point is the same: one **single source of truth** per piece of data.

> warn: Writing `value={{ roll, setRoll }}` creates a new object every render, so every consumer re-renders even when `roll` did not change. Spot it with the React DevTools "highlight updates" option; fix it with `useMemo`.

> note: Context is not a performance tool. Putting fast-changing data (a search box, a timer) in one big context re-renders every consumer on each keystroke. Split contexts or use a store with selectors.

?? Lifting state means? | Copy database | Parent owns shared data* | Delete child | The lowest common ancestor holds state and passes it down.
?? useContext reads? | Props only | Nearest Provider value* | Redux always | It reads the closest provider above, skipping prop drilling.
?? Why wrap the context value in useMemo? | It is required by React | To keep the same object between renders so consumers do not re-render needlessly* | To save it to disk | A new object each render counts as a changed value.

Q: Context vs global variable?
A: Context is part of React: when the value changes, React re-renders exactly the components that read it. A plain global variable changes silently, so the UI does not update, and it is shared by every test, which breaks predictability.
T: State

Q: When would you choose Zustand or Redux Toolkit over Context?
A: When state changes often and many components read different parts of it. Stores let a component subscribe to one slice with a selector, so a change to the cart does not re-render the profile header. Context re-renders every consumer of that context.
T: State
