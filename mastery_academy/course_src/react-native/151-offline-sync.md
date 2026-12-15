---
id: rn-offline-sync
title: Offline-first sketch
level: 3
minutes: 14
module: Part 7: Advanced
---
Campus Wi-Fi drops during fee week and trains lose signal between stations. An **offline-first** app shows the last saved data at once, lets the student keep working, queues their actions and syncs when the network returns. The Flutter course covers the same idea with a cache and an outbox; the design is identical, only the libraries change.

## The shape

1. The screen reads from a **local store** (AsyncStorage for small data, SQLite via `expo-sqlite` for tables you query).
2. A refresh fetches from the server and **writes into the local store**; the screen re-renders from there.
3. Every change (mark a canteen coupon used, request a hostel room change) goes into an **outbox queue** with an id made on the phone.
4. A **sync worker** sends the outbox when `NetInfo` reports a connection, removing each item only after the server says OK.

```javascript
const queue = [];
function enqueue(action) {
  queue.push(action);
  return queue.length;
}
function flush() {
  return queue.splice(0, queue.length);
}
enqueue({ type: "MARK_PAID", head: "lab" });
console.log(flush().length);
```

```output
1
```

## A safer outbox

The toy above loses actions if a send fails. A real sync keeps failed items and gives each one an id so a retried request cannot pay twice:

```javascript
async function sync(outbox, send) {
  const left = [];
  for (const item of outbox) {
    try {
      await send(item);
      console.log("sent", item.id);
    } catch (e) {
      item.tries += 1;
      left.push(item);
      console.log("kept", item.id, "tries", item.tries);
    }
  }
  return left;
}
const fakeServer = async (item) => {
  if (item.head === "hostel") throw new Error("timeout");
};
const outbox = [
  { id: "a1", head: "lab", tries: 0 },
  { id: "a2", head: "hostel", tries: 0 },
];
const left = await sync(outbox, fakeServer);
console.log("left", left.length);
```

```output
sent a1
kept a2 tries 1
left 1
```

The server stores each `id` it has seen, so sending `a1` again is a no-op. That property is called **idempotency**.

## Wiring it to the network

```javascript
// nocheck
import { useEffect, useState } from "react";
import { StyleSheet, Text, View } from "react-native";
import NetInfo from "@react-native-community/netinfo";
import { syncOutbox } from "../lib/outbox";

export default function OfflineBanner() {
  const [online, setOnline] = useState(true);

  useEffect(() => {
    const unsubscribe = NetInfo.addEventListener((state) => {
      const connected = state.isConnected === true && state.isInternetReachable !== false;
      setOnline(connected);
      if (connected) syncOutbox();
    });
    return unsubscribe;
  }, []);

  if (online) return null;
  return (
    <View style={styles.banner} accessibilityRole="alert">
      <Text style={styles.text}>Offline - showing saved fees. Changes will sync later.</Text>
    </View>
  );
}

const styles = StyleSheet.create({
  banner: { backgroundColor: "#fef3c7", padding: 8 },
  text: { color: "#92400e", textAlign: "center" },
});
```

| Layer | Role | React Native | Flutter |
|---|---|---|---|
| Cache | Last known fees | AsyncStorage / `expo-sqlite` | shared_preferences / drift |
| Queue | Pending changes | Outbox table or JSON list | Outbox table |
| Trigger | Retry when online | `NetInfo` listener | connectivity_plus |

## The common mistake

Removing items from the queue **before** the server confirms them, as the toy `flush` does. One timeout and the student's request is gone. Spot it when "Saved" items silently disappear after a bad network; fix it by deleting only on success and retrying with backoff.

> tip: Show a **stale banner** such as "Showing saved data" when offline — students trust an honest app more than a silent failure.

> warn: Two phones can pay the same fee head offline — the server must resolve conflicts and reject duplicates; the client shows the server's truth after sync.

?? enqueue stores? | UI colour | Pending action* | APK | The outbox holds changes until the server accepts them.
?? flush on reconnect? | Deletes app | Sends queued actions* | Clears cache only | The sync worker drains the outbox when NetInfo reports a connection.
?? Why give each queued action an id made on the phone? | Faster rendering | So a retried send is not applied twice* | It is required by AsyncStorage | The server can ignore an id it has already processed.

Q: Optimistic UI?
A: Update the screen before the server acknowledges, keep the change in the outbox, and roll back with a message if the request finally fails — it feels instant on good and bad networks.
T: Offline
Q: Design offline support for a canteen coupon app.
A: The UI reads coupons from a local store; marking one used writes locally and to an outbox with a phone-made id; a NetInfo listener syncs the outbox with retries and backoff to idempotent endpoints, then refreshes from the server; conflicts follow the server's answer and the UI shows saved-locally versus synced.
T: Offline
