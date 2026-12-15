---
id: css-specificity-cascade
title: Specificity and the cascade
level: 3
minutes: 10
module: Part 4: Advanced CSS
---
"I wrote the rule, but the colour does not change" is the most common CSS complaint in any lab. The reason is almost always the cascade: another rule is winning. Knowing how specificity is scored lets you fix it properly, and "calculate the specificity" is a standard exam question.

## How the cascade picks a winner

When two declarations set the same property on the same element, the browser checks, in order:

1. **Origin and importance**: `!important` declarations beat normal ones; your stylesheet beats browser defaults.
2. **Specificity**: the more specific selector wins.
3. **Source order**: if still tied, the rule that comes later wins.

An inline `style=""` attribute beats any selector in a stylesheet (unless the stylesheet uses `!important`).

## Scoring specificity as (A, B, C)

| Column | Counts | Examples |
|---|---|---|
| A | Id selectors | `#welcome` |
| B | Classes, attributes, pseudo-classes | `.intro`, `[type="email"]`, `:hover` |
| C | Element types, pseudo-elements | `p`, `li`, `::before` |
| (none) | Universal selector and combinators | `*`, `>`, space, `+` |

Compare column A first; only if equal, compare B; then C. A single id (1,0,0) beats any number of classes, like (0,11,0).

## Worked scores

| Selector | Score |
|---|---|
| `p` | (0,0,1) |
| `.intro` | (0,1,0) |
| `p.intro` | (0,1,1) |
| `nav ul li a` | (0,0,4) |
| `.card .title:hover` | (0,3,0) |
| `#welcome.intro` | (1,1,0) |

## Why two rules fight

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Welcome</title>
  <link rel="stylesheet" href="cascade.css" />
</head>
<body>
  <p id="welcome" class="intro">Welcome to Lakeview Institute.</p>
  <p class="intro">Classes begin on 1 July.</p>
  <p>Fee counter opens at 10 am.</p>
</body>
</html>
```

```css
#welcome.intro {
  color: #2b8a3e;
}

.intro {
  color: #1864ab;
}

p {
  color: #212529;
}

.intro {
  color: #e8590c;
}
```

```output
First paragraph: green. #welcome.intro (1,1,0) beats everything below it, even though it comes first
Second paragraph: orange. Both .intro rules tie at (0,1,0), so the later one wins
Third paragraph: dark grey from the p rule
```

Source order only matters when specificity is equal. That is why the first rule wins for the welcome paragraph despite being written at the top.

> warn: Reaching for `!important` to "fix" a losing rule starts an arms race: the next fix needs another `!important`. Instead, raise the selector slightly, reorder the rules, or reduce the specificity of the rule that is winning.

> tip: In DevTools (F12), the Styles panel lists every matching rule for the selected element, with losing declarations struck through. That shows you exactly which rule won and why.

?? For `<p id="welcome" class="intro">`, which rule wins? | p | .intro | #welcome.intro* | It scores (1,1,0), the highest.
?? Two rules with equal specificity set the same property. Which wins? | The first one | The later one* | Neither | Source order breaks the tie.
?? What is the specificity of `nav ul li a`? | (0,1,3) | (0,0,4)* | (1,0,0) | Four element selectors; combinators add nothing.

Q: What does @layer in modern CSS help with?
A: It lets you declare cascade layers, for example reset, base, components and utilities. Layer order is checked before specificity, so a simple selector in a later layer beats a complex one in an earlier layer, which removes the need for specificity battles and most uses of !important.
T: Cascade
