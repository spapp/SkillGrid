---
id: rn-fetch
title: Networking with fetch
level: 2
minutes: 15
module: Part 5: Navigation and data
---
A fee app is only as good as its data: dues, receipts and hostel allotments all live on the college server and travel over **HTTPS**. The **fetch** API you know from browser JavaScript is built into React Native, so you pair it with **async/await** and the loading/error states from the useEffect lesson. The hard part is not the happy path; it is slow campus Wi-Fi, expired sessions and servers that answer with errors.

## How a request works, step by step

1. `fetch(url, options)` returns a promise of a **Response** once the headers arrive.
2. `fetch` only rejects on **network** failure. A 404 or 500 still resolves, so you must check `res.ok` (true for status 200 to 299) or `res.status`.
3. `await res.json()` reads and parses the body; it rejects if the body is not valid JSON.
4. Validate the shape before the UI uses it.
5. Map each failure to a message a student understands.

## Parse a successful JSON body

```javascript
async function parseFee(json) {
  if (!json || typeof json.due !== "number") throw new Error("bad payload");
  return `due Rs ${json.due}`;
}
const msg = await parseFee({ due: 12500, status: "pending" });
console.log(msg);
```

```output
due Rs 12500
```

## Timeouts with AbortController

React Native's `fetch` has no timeout option, so a request on a weak signal can hang for a long time. An `AbortController` lets you cancel it: abort after a deadline, and the promise rejects with an error named `AbortError`.

```javascript
function fakeFetch(url, { signal }) {
  return new Promise((resolve, reject) => {
    const timer = setTimeout(() => resolve({ ok: true, status: 200 }), 200);
    signal.addEventListener("abort", () => {
      clearTimeout(timer);
      reject(new DOMException("Aborted", "AbortError"));
    });
  });
}

async function fetchWithTimeout(url, ms) {
  const controller = new AbortController();
  const timer = setTimeout(() => controller.abort(), ms);
  try {
    return await fakeFetch(url, { signal: controller.signal });
  } finally {
    clearTimeout(timer);
  }
}

function messageFor(error) {
  return error.name === "AbortError" ? "Campus Wi-Fi is slow. Tap to retry." : "Something went wrong.";
}

try {
  await fetchWithTimeout("/fees/101", 50);
} catch (e) {
  console.log(messageFor(e));
}
const res = await fetchWithTimeout("/fees/101", 500);
console.log(res.status);
```

```output
Campus Wi-Fi is slow. Tap to retry.
200
```

`fakeFetch` stands in for the real `fetch` so the sample runs without a network; the real one takes the same `signal` option.

## A complete screen

```javascript
// nocheck
import { useEffect, useState } from "react";
import { ActivityIndicator, Text, View } from "react-native";

const API = "https://api.sunrise-college.example";

export default function FeeDueScreen({ roll }) {
  const [state, setState] = useState({ status: "loading" });

  useEffect(() => {
    const controller = new AbortController();
    let timedOut = false;
    const timer = setTimeout(() => {
      timedOut = true;
      controller.abort();
    }, 15000);

    async function load() {
      try {
        const res = await fetch(`${API}/fees/${roll}`, {
          headers: { Accept: "application/json" },
          signal: controller.signal,
        });
        if (!res.ok) throw new Error(`HTTP ${res.status}`);
        const data = await res.json();
        setState({ status: "done", due: data.due });
      } catch (e) {
        if (e.name === "AbortError" && !timedOut) return; // screen left, ignore
        setState({ status: "error", message: timedOut ? "Request timed out" : e.message });
      } finally {
        clearTimeout(timer);
      }
    }

    load();
    return () => controller.abort();
  }, [roll]);

  if (state.status === "loading") return <ActivityIndicator />;
  if (state.status === "error") return <Text>Could not load fees: {state.message}</Text>;
  return (
    <View>
      <Text>Due: Rs {state.due}</Text>
    </View>
  );
}
```

The cleanup function aborts the request when the screen unmounts or `roll` changes, so a slow old response can never overwrite newer data.

| Status | UI message |
|---|---|
| 200–299 | Show data |
| 401 | "Session expired, log in again" |
| 404 | "Roll not found" |
| 5xx | "Server busy, retry" |

## React Native vs Flutter

| Idea | React Native | Flutter |
|---|---|---|
| HTTP client | Built-in `fetch` (or axios) | `http` package or `dio` |
| Parse JSON | `await res.json()` | `jsonDecode` + `fromJson` |
| Cancel | `AbortController` | `CancelToken` (dio) |

> tip: For screens that fetch, cache and refetch, a library such as TanStack Query handles loading, errors, retries and caching for you. Learn plain `fetch` first so you know what it is doing.

> warn: Never embed **API secrets** in the app; use short-lived tokens from your login endpoint. Anyone can unzip an APK or an IPA and read every string in your bundle.

> warn: A common bug is `catch` only around `fetch`: a 500 resolves normally, nothing throws, and the screen shows `undefined`. Always check `res.ok`.

?? res.ok is true when? | status 200–299* | body is JSON | offline | It covers the HTTP success range only.
?? await res.json() returns? | Response | Parsed JavaScript object* | Stream | It is the second step after fetch resolves.
?? Does fetch reject on a 404 response? | Yes, always | No, it resolves and you check res.ok* | Only on Android | fetch rejects only when the request itself fails.

Q: Why centralize fetch in one `api.ts` file?
A: One place for the base URL, auth header injection, timeouts and error mapping. Screens stay readable, and a fix (say, a new header) is made once.
T: Networking

Q: How do you stop an old response from overwriting new data when the user switches roll numbers quickly?
A: Create an `AbortController` inside the effect and abort it in the cleanup function. When `roll` changes, React runs the cleanup, the old request is cancelled, and only the latest response sets state.
T: Networking
