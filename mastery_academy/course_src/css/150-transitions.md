---
id: css-transitions
title: Transitions and simple motion
level: 3
minutes: 9
module: Part 4: Advanced CSS
---
A button that changes colour smoothly on hover feels finished; one that snaps feels like a lab draft. Transitions add that polish with one line of CSS. But some students get dizzy or distracted by motion, so a good page also turns it off when they ask their phone or laptop to reduce motion.

## The transition property

`transition: background 0.2s ease;` has these parts:

| Part | Example | Meaning |
|---|---|---|
| Property | `background` | What to animate (avoid `all`) |
| Duration | `0.2s` or `200ms` | How long it takes |
| Timing function | `ease`, `linear`, `ease-in-out` | Speed curve |
| Delay (optional) | `0.1s` | Wait before starting |

Separate several transitions with commas: `transition: background 0.2s ease, transform 0.15s ease;`

## Good and poor properties to animate

| Smooth and cheap | Often janky or impossible |
|---|---|
| `transform` (move, scale, rotate) | `width`, `height`, `top`, `left` (force re-layout) |
| `opacity` | `display` (does not animate by default) |
| `background-color`, `color` | `font-family` |

## Button feedback with reduced motion

```css
button {
  background: #1971c2;
  color: #fff;
  border: none;
  padding: 0.6rem 1.2rem;
  border-radius: 6px;
  transition: background 0.2s ease, transform 0.15s ease;
}

button:hover,
button:focus-visible {
  background: #1864ab;
  transform: translateY(-1px);
}

@media (prefers-reduced-motion: reduce) {
  button,
  button:hover,
  button:focus-visible {
    transition: none;
    transform: none;
  }
}
```

```output
Normally: on hover or keyboard focus the button darkens and lifts 1px over a short smooth animation
With "reduce motion" turned on: the colour still changes, but instantly, and the button does not move
```

## Why the reduced-motion block lists `button:hover`

1. `button:hover` has higher specificity (one element plus one pseudo-class) than plain `button`.
2. If the media query only reset `button { transform: none; }`, the hover rule would still win and the button would still lift.
3. So the query repeats the same selectors, `button:hover` and `button:focus-visible`. Equal specificity, later in the file, so these win.

## Where the setting comes from

The student turns it on in their device: Windows (Settings, Accessibility, Visual effects, Animation effects off), macOS and iOS (Reduce motion), or Android (Remove animations). The browser then matches `prefers-reduced-motion: reduce`.

> warn: Common mistake: resetting only `button` inside the reduced-motion query. The more specific `button:hover` rule still applies the transform, so the motion stays. Repeat the state selectors, as in the sample.

> note: Transitions plus `:hover` and `:focus` states are enough for most college labs. `@keyframes` animations are used when you need several steps or a loop, like a loading spinner.

?? What does the transition property list? | Only a duration | Which properties animate, and their timing* | HTML ids | Commas separate several transitions.
?? prefers-reduced-motion reflects? | A slow network | The user's operating system accessibility setting* | An ad blocker | Users switch it on to cut down motion.
?? Why must the reduced-motion block include `button:hover`? | Hover rules cannot be overridden | button:hover is more specific than button, so it would still apply the transform* | Media queries ignore plain selectors | Matching specificity and coming later lets the reset win.

Q: What is the difference between a transition and a @keyframes animation?
A: A transition animates between two values when a property changes, such as on hover. A @keyframes animation defines several steps on a timeline and can run by itself, repeat, or loop without any state change.
T: Motion
