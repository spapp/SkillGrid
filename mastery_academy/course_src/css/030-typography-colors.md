---
id: css-typography-colors
title: Colour and typography
level: 1
minutes: 9
module: Part 2: Core styling
---
Students read long notes pages on small phone screens, often in bright sunlight. Good font size, line height and contrast make the difference between notes you can study from and notes you skip. Colour formats like hex and rgb are common one-mark questions.

## Colour formats

| Format | Example | Notes |
|---|---|---|
| Name | `teal` | 140+ named colours |
| Hex | `#0b7285` | Red, green, blue pairs in base 16 |
| Short hex | `#0bf` | Same as `#00bbff`; each digit is doubled |
| rgb | `rgb(11 114 133)` | 0 to 255 per channel |
| rgb with alpha | `rgb(0 0 0 / 0.5)` | Last value is opacity, 0 to 1 |
| hsl | `hsl(190 85% 28%)` | Hue angle, saturation, lightness |

## Typography properties

| Property | Example | Effect |
|---|---|---|
| `font-family` | `Georgia, serif` | List of fonts; last is a generic fallback |
| `font-size` | `1.125rem` | Text size |
| `font-weight` | `700` | 400 is normal, 700 is bold |
| `line-height` | `1.6` | Space between lines (no unit = times the font size) |
| `text-align` | `center` | Left, right, center, justify |
| `text-transform` | `uppercase` | Change letter case |

## Marks card styles

```css
body {
  font-family: system-ui, "Segoe UI", Roboto, sans-serif;
  font-size: 1rem;
  line-height: 1.6;
  color: #212529;
}

h1 {
  color: #0b7285;
  font-size: 1.75rem;
  font-weight: 800;
  letter-spacing: -0.02em;
}

p.subtitle {
  color: #495057;
  font-style: italic;
}

.grade-a {
  color: hsl(140 60% 30%);
  font-weight: 700;
}
```

```output
Body text 16px with comfortable 1.6 line spacing
Teal, extra-bold 28px heading
Grey italic subtitle; "A" grades in dark green bold
```

At the default 16px root size, `1.75rem` is 16 times 1.75 = 28px.

> warn: Light grey text on white looks stylish but often fails WCAG contrast. Normal text needs a contrast ratio of at least 4.5:1 against its background; check with the contrast tool in your browser's DevTools.

> note: Always end `font-family` with a generic family like `sans-serif` or `serif`. If none of the named fonts are installed on a student's phone, the browser still picks something sensible.

?? rem is relative to? | Parent element | Root html font size* | Viewport width | rem scales with the root font size.
?? Which property makes text bold? | font-style | font-weight* | text-align | weight 400 is normal and 700 is bold.
?? `#0bf` is short for? | #000bff | #00bbff* | #0b0b0f | Each digit of a three-digit hex is doubled.

Q: Why not use only px for all font sizes?
A: If a student increases the default font size in browser settings, sizes in rem grow with it, while fixed px sizes stay small. rem respects the user's choice, which helps students with low vision.
T: Typography
