---
id: css-pseudo-classes
title: Pseudo-classes and pseudo-elements
level: 2
minutes: 9
module: Part 3: Layout
---
Hover effects on buttons, a clear focus ring for keyboard users, striped table rows and a red star after required field labels can all be done with no extra HTML. Pseudo-classes and pseudo-elements make this possible. "Difference between `:before` and `::before`" is a common viva question.

## Pseudo-classes vs pseudo-elements

| | Pseudo-class | Pseudo-element |
|---|---|---|
| Syntax | One colon `:hover` | Two colons `::before` |
| Selects | An element in a **state** or position | A **part** of an element |
| Examples | `:hover`, `:focus-visible`, `:checked`, `:nth-child(2n)`, `:first-child`, `:not(.done)` | `::before`, `::after`, `::first-letter`, `::placeholder`, `::marker` |

## Reading nth-child

| Selector | Matches children |
|---|---|
| `:nth-child(2)` | Only the 2nd |
| `:nth-child(even)` or `:nth-child(2n)` | 2, 4, 6 ... |
| `:nth-child(odd)` or `:nth-child(2n+1)` | 1, 3, 5 ... |
| `:nth-child(3n)` | 3, 6, 9 ... |
| `:nth-child(-n+3)` | The first three |

## Links, focus and form hints

```css
a {
  color: #1864ab;
  text-underline-offset: 3px;
}

a:hover {
  color: #0b7285;
}

a:focus-visible,
button:focus-visible {
  outline: 3px solid #fab005;
  outline-offset: 2px;
}

label.required::after {
  content: " *";
  color: #c92a2a;
}

input:invalid:not(:placeholder-shown) {
  border-color: #c92a2a;
}

li.done::before {
  content: "✓ ";
  color: #2b8a3e;
}
```

```output
Links turn teal on hover
Tab focus shows a thick gold outline on links and buttons
Required field labels end with a red star
A field turns red only after the student has typed something invalid
Completed checklist items get a green tick in front
```

## How the invalid-field rule works

1. `:invalid` matches a field that fails its HTML check, such as a bad email.
2. An empty required field is also invalid, so it would be red before typing.
3. `:not(:placeholder-shown)` limits it to fields where the placeholder is hidden, which means the student has typed something. (The input needs a `placeholder` attribute for this to work.)

> warn: Never write `:focus { outline: none; }` without a replacement. Keyboard users then cannot see where they are on the page, which fails WCAG. Style `:focus-visible` instead.

> note: `::before` and `::after` need a `content` property, even an empty `content: ""` for a decorative shape, or they are not drawn at all. The single-colon form `:before` still works for old CSS2 compatibility, but use two colons for pseudo-elements.

?? :focus-visible differs from :focus because it? | Is identical | Mainly shows for keyboard focus, not every mouse click* | Works only on mobile | Browsers use heuristics to show it when a focus ring helps.
?? :nth-child(even) selects? | Only the first child | Every second child: 2, 4, 6* | Only the last | even is the same as 2n.
?? A pseudo-element is written with? | One colon | Two colons* | A hash | Two colons separate pseudo-elements from pseudo-classes.

Q: What does the content property do in ::before?
A: It supplies the generated content that the pseudo-element shows, such as a tick, a star or an empty string for a decorative shape. Without content, ::before and ::after are not rendered. Generated text is decorative, so do not put important information there.
T: Pseudo
