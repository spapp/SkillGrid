---
id: rn-navigation
title: Navigation with React Navigation
level: 2
minutes: 15
module: Part 5: Navigation and data
---
Real apps have a **login** screen, a **home** screen and **detail** screens, and users expect the Android back button and the iOS swipe-back gesture to work. React Native has no built-in router, so most apps use **React Navigation** (Expo Router is built on top of it). This lesson uses **React Navigation 7** with its **static API**, where you describe screens as a config object.

## Install (Expo)

```bash
# nocheck
npx expo install @react-navigation/native @react-navigation/native-stack
npx expo install react-native-screens react-native-safe-area-context
```

## Mental model

| Navigator | Student app mapping |
|---|---|
| **Native stack** | Login → FeeHome → ReceiptDetail |
| **Bottom tabs** | Fees / Notices / Profile |
| **Modal** (stack screen with `presentation: "modal"`) | Pay confirmation sheet |

A stack is an array of routes. `navigate` or `push` adds one on top, `goBack` removes the top one, and the user always sees the last route.

```javascript
const routes = ["Login", "FeeHome", "ReceiptDetail"];
console.log(routes.join(" → "));
```

```output
Login → FeeHome → ReceiptDetail
```

## A complete stack (static API)

```javascript
// nocheck
import { createStaticNavigation, useNavigation } from "@react-navigation/native";
import { createNativeStackNavigator } from "@react-navigation/native-stack";
import { Pressable, Text, View } from "react-native";

function FeeHomeScreen() {
  const navigation = useNavigation();
  return (
    <View style={{ flex: 1, padding: 16 }}>
      <Text>Semester 5 fees</Text>
      <Pressable
        accessibilityRole="button"
        onPress={() => navigation.navigate("ReceiptDetail", { receiptId: "R-101" })}
      >
        <Text>Open receipt R-101</Text>
      </Pressable>
    </View>
  );
}

function ReceiptDetailScreen({ route }) {
  const { receiptId } = route.params;
  return (
    <View style={{ flex: 1, padding: 16 }}>
      <Text>Receipt {receiptId}</Text>
    </View>
  );
}

const RootStack = createNativeStackNavigator({
  initialRouteName: "FeeHome",
  screens: {
    FeeHome: { screen: FeeHomeScreen, options: { title: "Fees" } },
    ReceiptDetail: { screen: ReceiptDetailScreen, options: { title: "Receipt" } },
  },
});

const Navigation = createStaticNavigation(RootStack);

export default function App() {
  return <Navigation />;
}
```

Step by step: `createNativeStackNavigator` builds the stack from the `screens` object, `createStaticNavigation` turns it into a component that owns the navigation state, and any screen calls `useNavigation()` to move. The detail screen reads its arguments from `route.params`. The **dynamic API** (`<Stack.Navigator>` with `<Stack.Screen>` children inside `<NavigationContainer>`) does the same job and is what you will see in older tutorials.

## Params must be serializable

Pass **ids**, not whole API objects. Params are stored in navigation state, which can be saved, restored and turned into a deep link.

| Bad param | Better |
|---|---|
| Entire student JSON | `roll: 101`, then fetch on the detail screen |
| Function | A callback in context or a store |

## React Native vs Flutter

| Idea | React Navigation 7 | Flutter (go_router) |
|---|---|---|
| Push a screen | `navigation.navigate("Detail", { id })` | `context.push('/detail/42')` |
| Go back | `navigation.goBack()` | `context.pop()` |
| Typed routes | TypeScript param list | Typed route classes |

> tip: In TypeScript, a param list such as `type RootStack = { FeeHome: undefined; ReceiptDetail: { receiptId: string } }` catches wrong screen names and missing params at compile time.

> warn: Nesting a stack inside a tab without `headerShown: false` on one of them gives **double headers**. Spot it when two title bars stack on top of each other; hide the outer or inner header.

?? navigate pushes? | Tab only | Usually new stack screen* | Kills app | In a stack it adds a route on top of the history.
?? route.params hold? | Style objects | Serializable route arguments* | Native modules | Small values passed between screens.

Q: goBack vs navigate('FeeHome')?
A: `goBack()` pops one screen. In React Navigation 7, `navigate` no longer jumps back to an earlier copy of a screen in the stack; to return to one, call `popTo('FeeHome')`, and `popToTop()` returns to the first screen.
T: Navigation

Q: Why does React Navigation's native stack feel more native than a JavaScript animation?
A: It uses `react-native-screens`, which hands each screen to the platform's own navigation container (`UINavigationController` on iOS, fragments on Android), so transitions and the swipe-back gesture are the real native ones.
T: Navigation
