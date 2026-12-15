---
id: css-custom-properties
title: CSS variables (custom properties)
level: 3
minutes: 9
module: Part 4: Advanced CSS
---
Your college changes its brand colour and suddenly 40 rules across five files need editing. With CSS custom properties you change one line. They also make dark mode a few lines of work, which is a popular addition in final-year mini projects.

## Syntax at a glance

| Task | Code |
|---|---|
| Declare | `--brand: #364fc7;` |
| Use | `color: var(--brand);` |
| Use with fallback | `color: var(--accent, #e8590c);` |
| Scope | Declared on `:root` for the whole page, or on any selector for just that part |
| Override | Redeclare on a child, a class or inside a media query |

Custom properties **inherit**, like `color` does, so a value set on `:root` reaches every element. Names are case-sensitive: `--Brand` and `--brand` are different.

## College brand tokens with dark mode

```css
:root {
  --brand: #364fc7;
  --brand-soft: #edf2ff;
  --text: #212529;
  --surface: #ffffff;
  --radius: 8px;
  --space: 1rem;
}

@media (prefers-color-scheme: dark) {
  :root {
    --brand: #91a7ff;
    --brand-soft: #1c2541;
    --text: #e9ecef;
    --surface: #121212;
  }
}

body {
  background: var(--surface);
  color: var(--text);
}

.badge {
  background: var(--brand-soft);
  color: var(--brand);
  border-radius: var(--radius);
  padding: calc(var(--space) / 4) calc(var(--space) / 2);
}

.alert {
  --brand: #c92a2a;
  border-left: 4px solid var(--brand);
  padding: var(--space);
}
```

```output
Light mode: white page, dark text, blue badge on pale blue
If the device is in dark mode: dark page, light text, lighter blue badge
Badge padding is 4px by 8px (1rem / 4 and 1rem / 2 at a 16px root)
Inside .alert, --brand is red, so its border is red while the rest of the page stays blue
```

## How var() is resolved, step by step

1. The browser looks for `--brand` on the element itself.
2. If not set there, it inherits the value from the nearest ancestor that sets it.
3. If no ancestor sets it, it uses the fallback in `var(--brand, ...)` if one is given.
4. If there is no fallback either, the declaration fails and the property falls back to its inherited value (for inherited properties like `color`) or its initial value.

> warn: Forgetting the two dashes is the classic error. `var(brand)` or declaring `brand: blue;` is invalid. A custom property always starts with `--`, and must be read with `var()`.

> tip: Name variables by role, like `--surface`, `--text`, `--danger`, not by colour, like `--blue`. When the theme changes to green, `--blue: green` would be confusing.

?? Custom properties are declared with? | $name | --name* | @name | A custom property name starts with two dashes.
?? The second argument in var(--brand, blue) is? | Required | A fallback if the variable is not set* | An animation | It is used only when the property is missing.
?? Setting --brand on .alert affects? | Every element on the page | That element and its descendants* | Only the :root | Custom properties cascade and inherit downward.

Q: How are CSS variables different from Sass variables?
A: CSS custom properties live in the browser, follow the cascade, and can change at runtime, for example in a dark mode media query or from JavaScript. Sass variables are replaced by fixed values when the Sass file is compiled, so they cannot change after the page loads.
T: Variables
