---
id: rn-useeffect
title: useEffect — side effects
level: 1
minutes: 14
module: Part 2: Components and hooks
---
Rendering should be **pure**: given props and state, return UI and touch nothing else. Anything that reaches outside the component — fetching fees, subscribing to the keyboard or network status, starting a timer — is a **side effect**. User-driven work belongs in event handlers; work that must stay **in sync** with what is on screen belongs in **useEffect**. Misused effects are the top cause of loops, flicker and stale data in RN apps.

## How it works, step by step

1. React renders and commits the UI to the screen.
2. After that, it runs your effect function.
3. On the next render it compares each value in the dependency array with the previous one (`Object.is`).
4. If any changed, it first runs the **cleanup** returned last time, then the effect again.
5. When the component unmounts, the last cleanup runs.

| Dependency array | Runs |
|---|---|
| omitted | After **every** render (rare, easy to loop) |
| `[]` | After the **first mount** only |
| `[roll]` | After mount, and whenever `roll` changes |

## Load fee when roll changes

The data function, testable in Node:

```javascript
async function fakeFetch(roll) {
  if (!roll) return null;
  return { roll, due: 4500 + (roll % 100) };
}
const data = await fakeFetch(101);
console.log(data ? `due ${data.due}` : "no roll");
```

```output
due 4501
```

The component, with loading, error and data states and a cleanup that ignores stale responses:

```javascript
// nocheck
// FeeStatus.jsx
import { useEffect, useState } from "react";
import { ActivityIndicator, StyleSheet, Text, View } from "react-native";

export default function FeeStatus({ roll }) {
  const [fee, setFee] = useState(null);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState(null);

  useEffect(() => {
    if (!roll) { setFee(null); setLoading(false); return; }
    const controller = new AbortController();
    setLoading(true);
    setError(null);
    fetch(`https://api.sunrise-college.example/fees/${roll}`, { signal: controller.signal })
      .then((res) => {
        if (!res.ok) throw new Error(`HTTP ${res.status}`);
        return res.json();
      })
      .then((json) => setFee(json))
      .catch((e) => {
        if (e.name !== "AbortError") setError(e.message);
      })
      .finally(() => {
        if (!controller.signal.aborted) setLoading(false);
      });
    return () => controller.abort();
  }, [roll]);

  if (loading) return <ActivityIndicator />;
  if (error) return <Text style={styles.error}>Could not load: {error}</Text>;
  if (!fee) return <Text>Enter a roll number</Text>;
  return (
    <View>
      <Text>Due: Rs {fee.due}</Text>
    </View>
  );
}

const styles = StyleSheet.create({ error: { color: "#c92a2a" } });
```

If the user switches from roll 101 to 102 before the first response arrives, the cleanup aborts request 101, so an old answer can never overwrite the new one. That race — not a warning message — is the real reason for cleanup.

## Why the stale response matters

```javascript
// Two requests finish out of order; only the latest should win
const results = [];
function makeRequest(roll, delayMs, isCurrent) {
  return new Promise((resolve) => setTimeout(() => resolve(roll), delayMs)).then((r) => {
    if (isCurrent()) results.push(r);
  });
}
let current = 101;
const first = makeRequest(101, 30, () => current === 101);
current = 102;
const second = makeRequest(102, 10, () => current === 102);
await Promise.all([first, second]);
console.log(`shown: ${results.join(",")}`);
```

```output
shown: 102
```

## Do you even need an effect?

| Situation | Use |
|---|---|
| Value computed from props/state (total fee) | Compute during render |
| Response to a tap (pay button) | Event handler |
| Keep in sync with an outside system (API, listener, timer) | `useEffect` with cleanup |

Flutter comparison: an effect with `[]` is like `initState`, its cleanup like `dispose`, and `[roll]` like reacting in `didUpdateWidget`.

> tip: Separate **loading**, **error**, and **data** into three `useState` values (or one object) for any API screen — examiners draw that triangle on the board. Later you will move fetching into a library such as TanStack Query, which handles caching and races for you.

> warn: An effect that sets state it also depends on (`useEffect(() => setCount(count + 1), [count])`) loops forever. And a subscription without cleanup leaks listeners — always `return () => subscription.remove()`. In development, React's StrictMode mounts, unmounts and remounts components once to expose missing cleanups, so a request firing twice in dev is expected.

?? useEffect [] is for? | Every keystroke | Mount / once per mount* | Unmount only | Initial load pattern.
?? Cleanup function runs when? | Before the next effect run or on unmount* | Never | Only on error | Cancels stale work and listeners.
?? A total that is just tuition + hostel should be? | Stored by an effect | Computed during render* | Fetched again | Derived values need no effect.

Q: Why not fetch inside render?
A: Render must be fast, pure and repeatable; React may call it many times. A network call in render would fire on every re-render, cause loops when it sets state, and flicker the UI. Fetch in an effect (or a data library) and render from state.
T: Effects

Q: What goes in the dependency array?
A: Every prop, state value or function from the component that the effect reads. Leaving one out makes the effect use a stale value; the `react-hooks/exhaustive-deps` lint rule catches this.
T: Effects
