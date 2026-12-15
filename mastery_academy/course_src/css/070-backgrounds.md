---
id: css-backgrounds
title: Backgrounds and borders
level: 1
minutes: 8
module: Part 2: Core styling
---
Fest posters, notice cards and profile photos all rely on backgrounds, borders and shadows. A well-styled card can lift a mini project from "works" to "looks finished", which is where the extra marks are. But colourful backgrounds are also where most contrast mistakes happen.

## Background and border properties

| Property | Example | What it does |
|---|---|---|
| `background-color` | `#fff9db` | Solid fill |
| `background-image` | `url("campus.jpg")` | Picture behind the content |
| `background-size` | `cover` | Scale image to fill the box (may crop) |
| `background-position` | `center` | Which part of the image stays in view |
| `background-repeat` | `no-repeat` | Stop tiling |
| `linear-gradient()` | `linear-gradient(135deg, #5f3dc4, #7950f2)` | Smooth colour blend |
| `border` | `2px dashed #adb5bd` | Width, style, colour |
| `border-radius` | `12px` or `50%` | Round corners; 50% on a square makes a circle |
| `box-shadow` | `0 8px 24px rgb(0 0 0 / 0.15)` | x, y, blur, colour |

## Fest banner and profile photo

```css
.hero {
  background-color: #5f3dc4;
  background-image: linear-gradient(135deg, #5f3dc4, #7950f2);
  color: #fff;
  padding: 2rem;
  border-radius: 12px;
  box-shadow: 0 8px 24px rgb(0 0 0 / 0.15);
}

.campus {
  min-height: 200px;
  background-color: #495057;
  background-image: url("campus.jpg");
  background-size: cover;
  background-position: center;
  background-repeat: no-repeat;
}

.avatar {
  width: 96px;
  height: 96px;
  border-radius: 50%;
  border: 3px solid #fab005;
  object-fit: cover;
}
```

```output
Purple gradient banner with white text, rounded corners and a soft shadow
Campus photo filling a 200px-tall strip, centred, not repeated
Square profile image shown as a circle with a gold ring
```

## Why the fallback colour?

Both `.hero` and `.campus` set `background-color` as well as an image. If the image fails to load on a slow hostel Wi-Fi, the white text still sits on a dark colour and stays readable.

## Reading the box-shadow

`0 8px 24px rgb(0 0 0 / 0.15)` means:

1. 0 horizontal offset.
2. 8px downward offset.
3. 24px blur, so the edge is soft.
4. Black at 15% opacity.

> warn: White text on a light yellow or a busy photo fails accessibility. WCAG AA needs at least 4.5:1 contrast for normal text. Add a dark fallback colour or a dark gradient overlay behind text on images.

> tip: Keep shadows subtle and use one style across the site. Five different heavy shadows make a page look messy, and examiners notice consistency.

?? border-radius: 50% on a square image gives? | Square corners | A circle* | An oval always | Half the width on each corner makes a circle.
?? background-size: cover does what? | Tiles the image | Scales it to fill the box, cropping if needed* | Shows it at original size | contain would fit it without cropping.
?? Why set a background-color along with a background image? | It is required | Fallback if the image fails to load* | It makes the image sharper | Text stays readable on the fallback colour.

Q: What is the difference between opacity and an rgb colour with alpha?
A: opacity fades the whole element, including its text and children. An alpha colour like `rgb(0 0 0 / 0.5)` makes only that background or border colour see-through, while the text stays fully opaque.
T: Backgrounds
