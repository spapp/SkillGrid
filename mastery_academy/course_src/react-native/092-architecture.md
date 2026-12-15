---
id: rn-architecture
title: Project structure and layers
level: 2
minutes: 13
module: Part 4: State and architecture
---
A fee app that calls `fetch` directly inside screens works for a demo, then turns into spaghetti: the same URL is typed in five places, error handling differs on every screen, and nothing can be tested without a phone. Interviewers for campus placements often ask "how did you structure your project?" A clear answer is **layers**, the same idea as Flutter's clean architecture: screens show UI, hooks hold screen logic, an API layer talks to the server, and models are plain data.

## Suggested Expo layout

| Folder | Holds |
|---|---|
| `app/` or `src/screens/` | Screens (Expo Router uses `app/`; React Navigation apps often use `src/screens/`) |
| `src/components/` | Reusable FeeRow, PrimaryButton |
| `src/lib/api.ts` | `fetch` wrapper: base URL, auth header, error mapping |
| `src/lib/types.ts` | Roll, FeeHead types |
| `src/hooks/` | `useFees(roll)` custom hooks |

## The dependency rule

Screens → hooks → api → (no imports back from api to screens).

Each layer only imports the layer below it. The API layer never knows a screen exists. That gives three wins: you can swap `fetch` for another client in one file, you can test `mapFeeDto` with plain Node, and screens stay short.

## Step 1: normalize server data at the edge

```javascript
function mapFeeDto(dto) {
  if (!dto || !Array.isArray(dto.heads)) throw new Error("invalid");
  return { roll: dto.roll, heads: dto.heads.map((h) => ({ ...h, due: Number(h.due) })) };
}
console.log(mapFeeDto({ roll: 1, heads: [{ due: "100" }] }).heads[0].due);
```

```output
100
```

The server sent `due` as a string; the mapper fixes it once, so every screen gets a number.

## Step 2: a hook that screens call

```javascript
const fakeApi = {
  async getFees(roll) {
    return { roll, heads: [{ name: "Tuition", due: "42000" }, { name: "Hostel", due: "18000" }] };
  },
};

async function loadFees(api, roll) {
  const dto = await api.getFees(roll);
  const heads = dto.heads.map((h) => ({ ...h, due: Number(h.due) }));
  const total = heads.reduce((s, h) => s + h.due, 0);
  return { heads, total };
}

const result = await loadFees(fakeApi, 101);
console.log(result.heads.length, result.total);
```

```output
2 60000
```

Because `loadFees` receives the API as a parameter, a test passes a fake one. In the app, a `useFees(roll)` hook calls it inside `useEffect` and returns `{ data, loading, error }`, and the screen only renders those three states.

## Layers vs features

| Style | Good for |
|---|---|
| Layer folders (`screens/`, `components/`, `lib/`) | Small and medium apps, one or two developers |
| Feature folders (`features/fees/`, `features/hostel/`) | Large apps, many teams, each feature owns its screens, hooks and API calls |

## React Native vs Flutter

| Layer | React Native | Flutter |
|---|---|---|
| UI | Screen components | Widgets / pages |
| Screen logic | Custom hooks | Controllers, Riverpod notifiers, Blocs |
| Data | `api.ts`, repositories | Repositories, `dio` client |

> tip: Keep navigation types next to your navigator file (for example `RootStack.tsx`), the same idea as typed routes in go_router.

> warn: Importing a screen into `api.ts` for a quick hack creates a **require cycle**. Metro prints a "Require cycle" warning and, worse, one module can see the other's exports as `undefined` at startup, which crashes in confusing places. Treat that warning as a bug.

?? mapFeeDto belongs in? | Screen JSX | lib layer* | app.json | DTO normalization lives with the API code, not in the UI.
?? api layer should not import? | fetch | Screens* | types | Importing UI from the data layer creates cycles.

Q: Feature folders vs layer folders?
A: Layers (screens, components, lib) work well up to medium apps; feature folders (`features/fees/`) help large teams because each feature owns everything it needs. Pick one and stay consistent.
T: Architecture

Q: How do you make screen logic testable without a phone?
A: Keep logic in plain functions and hooks, and pass dependencies (the API client) in as parameters. Then a unit test can call the function with a fake API in Node, and the screen just renders the result.
T: Architecture
