---
id: html-practice-problems
title: Practice — 10 page-building drills
level: 3
minutes: 30
module: Part 4: Quality and practice
---
These ten drills match the kind of questions set in HTML practical exams and lab records. Try each one in VS Code first, open it in a browser, and only then read the solution. Every solution is a complete page you can save and run.

## Checklist for every drill

| Check | Look for |
|---|---|
| Skeleton | DOCTYPE, `html lang`, `meta charset`, `title` |
| Headings | Exactly one `h1`, no skipped levels |
| Nesting | Tags closed in reverse order |
| Forms | Every input has a `label` |
| Images | Meaningful `alt` |

## Problems

1. A page titled "My Portfolio" with one `h1` showing your name and a short paragraph about you. Hint: the title goes in `head`, the `h1` in `body`.
2. An ordered list of three skills you are learning, with the third skill having two sub-points. Hint: the inner list goes inside an `li`.
3. A table of two friends with columns Name and City, plus a caption. Hint: use `th scope="col"`.
4. A link that opens the syllabus PDF in a new tab safely. Hint: `target="_blank"` with `rel="noopener"`.
5. An image of the college gate with meaningful `alt` text and fixed width and height. Hint: describe what a visitor would learn from the photo.
6. A contact form with email, message and a submit button (no backend needed). Hint: `textarea` for multiple lines.
7. A quote from your principal marked with `blockquote`, with the speaker's name in a `figcaption`, both wrapped in a `figure`. Hint: `cite` names a work, so use plain text for the person.
8. A page with two `section` elements: About and Projects, each with its own `h2`. Hint: sections need headings.
9. A Hindi page: `lang="hi"`, utf-8, and one Hindi sentence. Hint: `lang` goes on the `html` element.
10. Viva: explain void elements and give three examples in a page. Hint: void elements never have a closing tag.

> warn: The most common mistake in practicals is forgetting `meta charset` and `lang`. The page may still open, but examiners check the skeleton first.

> tip: Before you show the examiner, press Tab through the page and paste the code into the W3C validator if you have internet. Fix every error it lists.

?? Why add rel="noopener" with target="_blank"? | None | Older browsers let the new page access window.opener* | Slower | Modern browsers imply noopener, but adding it protects older ones.
?? textarea vs input type text? | They are the same | textarea is for multiple lines* | textarea is deprecated | Long messages need textarea.
?? Which of these is a void element? | p | br* | li | br has no content and no closing tag.

Q: What is the difference between HTML validation and browser rendering?
A: Validation checks your markup against the HTML rules. Browsers silently repair broken markup (and use quirks mode if the DOCTYPE is missing), so a page can look fine yet be invalid — validate before deploy.
T: Practice

## Solutions

**1. Portfolio page.** The tab text comes from `title`; the visible name comes from the one `h1`.

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>My Portfolio</title>
</head>
<body>
  <h1>Asha Kulkarni</h1>
  <p>First-year BCA student at Riverside College. I enjoy web design and cricket.</p>
</body>
</html>
```

```output
Tab: My Portfolio
Heading: Asha Kulkarni, followed by one paragraph
```

**2. Nested ordered list.** The sub-list sits inside the third `li`, before its closing tag.

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>My Skills</title>
</head>
<body>
  <h1>Skills I am learning</h1>
  <ol>
    <li>HTML</li>
    <li>CSS</li>
    <li>C programming
      <ul>
        <li>Loops</li>
        <li>Arrays</li>
      </ul>
    </li>
  </ol>
</body>
</html>
```

```output
1. HTML  2. CSS  3. C programming, with two bullets under it: Loops, Arrays
```

**3. Friends table.** Caption first, then a header row, then one row per friend.

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Friends</title>
</head>
<body>
  <h1>My friends</h1>
  <table>
    <caption>Friends and their home cities</caption>
    <tr><th scope="col">Name</th><th scope="col">City</th></tr>
    <tr><td>Ravi</td><td>Bhopal</td></tr>
    <tr><td>Meera</td><td>Kochi</td></tr>
  </table>
</body>
</html>
```

```output
Caption, then a two-column table: Ravi Bhopal, Meera Kochi
```

**4. Safe new-tab link.** `noopener` stops the new page from controlling yours through `window.opener`. Telling the user it opens a new tab is good accessibility.

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Syllabus</title>
</head>
<body>
  <h1>BCA syllabus</h1>
  <p><a href="https://example.edu/bca-syllabus.pdf" target="_blank" rel="noopener">Open syllabus PDF (opens in a new tab)</a></p>
</body>
</html>
```

```output
Link text shown; clicking opens the PDF in a new tab
```

**5. Image with alt.** The alt describes what the photo tells a visitor, not "image" or the file name.

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Campus</title>
</head>
<body>
  <h1>Our campus</h1>
  <img src="gate.jpg" alt="Main gate of Riverside College with the college name in blue letters" width="400" height="250" />
</body>
</html>
```

```output
The gate photo, or the alt sentence if gate.jpg is missing
```

**6. Contact form.** Each control has a label; `type="email"` gives a basic format check.

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Contact</title>
</head>
<body>
  <h1>Contact me</h1>
  <form action="#" method="post">
    <p>
      <label for="email">Email</label>
      <input id="email" name="email" type="email" required />
    </p>
    <p>
      <label for="msg">Message</label>
      <textarea id="msg" name="msg" rows="4" required></textarea>
    </p>
    <button type="submit">Send</button>
  </form>
</body>
</html>
```

```output
Email field, a four-line message box and a Send button
Empty fields or a bad email are blocked by the browser
```

**7. Quote.** The `figcaption` outside the `blockquote`, inside a `figure`, holds who said it (the standard keeps attribution outside the quote).

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Principal's Message</title>
</head>
<body>
  <h1>Message from the principal</h1>
  <figure>
    <blockquote>
      <p>Practise a little every day and the exam will feel easy.</p>
    </blockquote>
    <figcaption>Dr. S. Menon, Principal, Riverside College</figcaption>
  </figure>
</body>
</html>
```

```output
Indented quote with the principal's name below it
```

**8. Two sections.** Each section has an `h2`, so the outline is h1, h2, h2.

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Asha Kulkarni</title>
</head>
<body>
  <h1>Asha Kulkarni</h1>
  <section>
    <h2>About</h2>
    <p>BCA student who likes building small websites.</p>
  </section>
  <section>
    <h2>Projects</h2>
    <p>Class timetable page and a canteen menu page.</p>
  </section>
</body>
</html>
```

```output
Main heading, then About and Projects, each with one paragraph
```

**9. Hindi page.** `lang="hi"` sets the language; utf-8 lets the Devanagari text display.

```html
<!DOCTYPE html>
<html lang="hi">
<head>
  <meta charset="utf-8" />
  <title>मेरा परिचय</title>
</head>
<body>
  <h1>मेरा परिचय</h1>
  <p>मैं रिवरसाइड कॉलेज में बीसीए की छात्रा हूँ।</p>
</body>
</html>
```

```output
Hindi heading and sentence shown correctly; screen readers use a Hindi voice
```

**10. Void elements.** A void element has no content, so it has no closing tag. Examples: `br`, `hr`, `img`, `input`, `meta`, `link`. In HTML5 the trailing slash, as in `<br />`, is optional.

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Void Elements</title>
</head>
<body>
  <h1>Void elements</h1>
  <p>Room 12<br />Admin block</p>
  <hr />
  <img src="tick.png" alt="Green tick" width="20" height="20" />
  <label for="roll">Roll number</label>
  <input id="roll" name="roll" type="text" />
</body>
</html>
```

```output
Address on two lines, a horizontal rule, a small image and a labelled text box
```
