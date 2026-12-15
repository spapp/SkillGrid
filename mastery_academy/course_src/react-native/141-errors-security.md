---
id: rn-errors-security
title: Errors, logging and security
level: 3
minutes: 14
module: Part 7: Advanced
---
Production apps **catch** failures gracefully and **never leak** secrets. A fee app that shows a white screen when the server sends bad JSON, or prints a student's login token into logs, loses trust on the first day. Pair this lesson with the fetch and AsyncStorage lessons.

## Where errors come from and who catches them

1. **Render errors** (a component throws while rendering) are caught by an **error boundary**, which shows a fallback instead of unmounting the whole app.
2. **Event handler and async errors** (`onPress`, `await fetch`) are **not** caught by error boundaries. Wrap them in `try/catch` and set error state.
3. **Unhandled errors** anywhere else reach the global handler; crash-reporting SDKs hook in there to send stack traces with source maps.

React 19 still has no hook for error boundaries, so the boundary itself is a class. Most teams use the `react-error-boundary` package so their own code stays in function components:

```javascript
// nocheck
import { Pressable, StyleSheet, Text, View } from "react-native";
import { ErrorBoundary } from "react-error-boundary";
import FeeHomeScreen from "./FeeHomeScreen";

function FeeFallback({ error, resetErrorBoundary }) {
  return (
    <View style={styles.box}>
      <Text style={styles.title}>Could not show your fees</Text>
      <Text>{__DEV__ ? error.message : "Please try again."}</Text>
      <Pressable accessibilityRole="button" onPress={resetErrorBoundary} style={styles.button}>
        <Text style={styles.buttonText}>Try again</Text>
      </Pressable>
    </View>
  );
}

export default function SafeFeeHome() {
  return (
    <ErrorBoundary
      FallbackComponent={FeeFallback}
      onError={(error) => {
        // send to your crash reporter here, without personal data
      }}
    >
      <FeeHomeScreen />
    </ErrorBoundary>
  );
}

const styles = StyleSheet.create({
  box: { flex: 1, justifyContent: "center", padding: 24, gap: 12 },
  title: { fontSize: 18, fontWeight: "600" },
  button: { backgroundColor: "#1e40af", padding: 12, borderRadius: 8, alignItems: "center" },
  buttonText: { color: "#fff", fontWeight: "600" },
});
```

## Safe logging

Redact before you log. A helper keeps the rule in one place:

```javascript
function redactToken(header) {
  if (!header) return "";
  return header.startsWith("Bearer ") ? "Bearer ***" : "***";
}
function safeLog(event) {
  const copy = { ...event };
  if (copy.authorization) copy.authorization = redactToken(copy.authorization);
  if (copy.phone) copy.phone = copy.phone.slice(0, 2) + "******" + copy.phone.slice(-2);
  return JSON.stringify(copy);
}
console.log(redactToken("Bearer abc123xyz"));
console.log(safeLog({ path: "/fees/101", authorization: "Bearer abc", phone: "9876543210" }));
```

```output
Bearer ***
{"path":"/fees/101","authorization":"Bearer ***","phone":"98******10"}
```

| Risk | Mitigation |
|---|---|
| Token or phone number in logs | Redact; log only under `__DEV__` |
| HTTP cleartext | HTTPS only; Android blocks cleartext by default since API 28 |
| Token in AsyncStorage | `expo-secure-store` (Keychain / Keystore) plus short-lived tokens |
| API secret in the JS bundle | Never ship it; the bundle (even Hermes bytecode) can be extracted. Keep secrets on the server |
| Remote code | Only signed OTA updates from your own pipeline |

## React Native vs Flutter

| Concern | React Native | Flutter |
|---|---|---|
| UI error fallback | Error boundary | `ErrorWidget.builder` |
| Global error hook | Global JS handler, crash SDK | `FlutterError.onError`, `PlatformDispatcher.onError` |
| Secure storage | `expo-secure-store` | `flutter_secure_storage` |

## The common mistake

Expecting the error boundary to catch a failed `fetch` inside `onPress`. It will not: the promise rejects outside rendering. Spot it when the fallback never appears and the console shows an unhandled promise rejection. Fix it with `try/catch` and an `error` state, or rethrow into rendering on purpose.

> tip: Crash reporters such as **Sentry** or **Crashlytics** need **source maps** uploaded for release builds, or stack traces show minified code; set this up before the first store release.

> warn: `eval` and downloading JavaScript from arbitrary URLs are security holes — only ship code through a signed OTA pipeline you control.

?? redactToken hides? | Roll number | Secret tail of Bearer* | Server URL | It keeps the scheme and masks the token value.
?? HTTPS for fees API? | Optional | Required for production* | Slower only | TLS protects tokens and marks on the wire.
?? Does an error boundary catch a rejected fetch inside onPress? | Yes, always | No, handle it with try/catch* | Only in release | Boundaries catch errors thrown during rendering, not in event handlers or async code.

Q: Offline queue security?
A: Queue only what you must, never store tokens or full card data in it, and keep sensitive items in secure storage or encrypted — a stolen or rooted phone exposes plain AsyncStorage.
T: Security
Q: Where do you keep an auth token in a React Native app?
A: In the platform keystore through expo-secure-store or react-native-keychain, not AsyncStorage; keep access tokens short-lived with a refresh flow, and never log them.
T: Security
