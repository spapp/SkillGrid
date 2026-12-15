---
id: rn-forms
title: Forms and TextInput
level: 2
minutes: 14
module: Part 3: Building screens
---
A fee lookup starts with a **roll number** field, and a hostel leave request needs dates and a reason. Forms are where users make mistakes, so they decide whether your app feels careful or sloppy. In React Native, inputs are **controlled**: React state holds the string, `TextInput` displays it through `value`, and `onChangeText` writes every keystroke back to state. State is the single source of truth, so you can clean, validate and submit it without asking the input.

## How a controlled field works, step by step

1. `useState("")` creates the field's value.
2. `TextInput` gets `value={roll}`, so it always shows state.
3. The user types; `onChangeText` receives the new text as a plain string.
4. You clean it (keep digits only) and call `setRoll`.
5. On submit you validate state, show errors under the field, and only then call the API.

## Sanitize input before the API call

```javascript
function sanitizeRoll(text) {
  return text.replace(/\D/g, "").slice(0, 6);
}
console.log(sanitizeRoll("10a1b23c"));
console.log(sanitizeRoll("9912345678"));
```

```output
10123
991234
```

`keyboardType="number-pad"` is only a hint: users can paste letters, and some keyboards still show symbols. Always sanitize in code.

## A complete roll lookup form

```javascript
// nocheck
import { useState } from "react";
import { Keyboard, Pressable, StyleSheet, Text, TextInput, View } from "react-native";

function sanitizeRoll(text) {
  return text.replace(/\D/g, "").slice(0, 6);
}

export default function RollLookupScreen() {
  const [roll, setRoll] = useState("");
  const [error, setError] = useState("");

  function onChange(text) {
    setRoll(sanitizeRoll(text));
    if (error) setError("");
  }

  function onSubmit() {
    if (roll.length < 3) {
      setError("Enter at least 3 digits");
      return;
    }
    Keyboard.dismiss();
    // Call the fee API with roll here.
  }

  return (
    <View style={styles.screen}>
      <Text style={styles.label}>Roll number</Text>
      <TextInput
        style={[styles.input, error ? styles.inputError : null]}
        value={roll}
        onChangeText={onChange}
        keyboardType="number-pad"
        maxLength={6}
        placeholder="e.g. 101"
        returnKeyType="done"
        onSubmitEditing={onSubmit}
        accessibilityLabel="Roll number"
      />
      {error ? <Text style={styles.error}>{error}</Text> : null}
      <Pressable style={styles.button} onPress={onSubmit} accessibilityRole="button">
        <Text style={styles.buttonText}>Check fees</Text>
      </Pressable>
    </View>
  );
}

const styles = StyleSheet.create({
  screen: { flex: 1, padding: 16, gap: 8 },
  label: { fontWeight: "600" },
  input: { borderWidth: 1, borderColor: "#adb5bd", borderRadius: 8, padding: 12, fontSize: 16 },
  inputError: { borderColor: "#c92a2a" },
  error: { color: "#c92a2a" },
  button: { backgroundColor: "#087f5b", padding: 14, borderRadius: 8, alignItems: "center" },
  buttonText: { color: "#ffffff", fontWeight: "700" },
});
```

| Prop | Why |
|---|---|
| `keyboardType` | Numeric pad for roll |
| `secureTextEntry` | Password fields |
| `autoCapitalize="none"` | Email and login IDs |
| `returnKeyType="done"` | Label on the keyboard's action key |
| `onSubmitEditing` | Submit when that key is pressed |

## Validation on submit

```javascript
function canSubmit(roll) {
  if (roll.length < 3) return "Enter at least 3 digits";
  return "";
}
const err = canSubmit("10");
const ok = canSubmit("101") === "";
console.log(err || "ok");
console.log(ok ? "submit" : "block");
```

```output
Enter at least 3 digits
submit
```

Keeping validation in a plain function means you can test it in Node and reuse it on every screen that asks for a roll.

## React Native vs Flutter

| Idea | React Native | Flutter |
|---|---|---|
| Text field | `TextInput` | `TextField` / `TextFormField` |
| Current value | React state | `TextEditingController` |
| Validation | Your own function, or React Hook Form | `Form` with `validator` |

For forms with many fields, libraries such as React Hook Form with a schema validator (Zod, Yup) save a lot of state code.

> tip: Show the error **below** the field in red text and clear it as soon as the user types again. That is kinder than an alert, and screen readers can announce it.

> warn: On small phones the keyboard covers the submit button. Wrap the form in `KeyboardAvoidingView` (with `behavior="padding"` on iOS) or a `ScrollView` with `keyboardShouldPersistTaps="handled"`, and call `Keyboard.dismiss()` after a successful submit.

?? Controlled input value comes from? | TextInput internally | React state* | AsyncStorage | The value prop reads state on every render.
?? sanitizeRoll removes? | Every non-digit character* | Only letters | Only spaces | \D matches any character that is not 0-9, then slice keeps 6 digits.
?? Why sanitize even with keyboardType number-pad? | It is faster | Users can still paste non-digits* | Android requires it | The keyboard type is only a hint.

Q: multiline notes field?
A: Use `TextInput` with `multiline`, set `textAlignVertical: "top"` so Android starts text at the top, and give it a `minHeight`. `numberOfLines` sets the visible lines on both platforms (on iOS it needs the New Architecture, which is the default since React Native 0.76).
T: Forms

Q: Controlled or uncontrolled input: which would you choose and why?
A: Controlled, for almost everything: state holds the value, so sanitizing, validation and resetting the form are simple. Uncontrolled inputs (`defaultValue` plus a ref) avoid a re-render per keystroke and are fine for a plain search box where you only read the text on submit.
T: Forms
