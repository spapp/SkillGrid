---
id: html-semantic
title: Semantic HTML5 tags
level: 2
minutes: 9
module: Part 3: Semantics and layout
---
A page built only from `div` tags looks the same to a sighted user, but a blind student's screen reader cannot tell the menu from the main content. HTML5 added tags that say what each region **is**. University papers often ask "list five semantic elements of HTML5 and their use".

## Landmark and content tags

| Tag | Role | College site example |
|---|---|---|
| `header` | Introductory content or banner | Logo and college name |
| `nav` | Main navigation links | Home, Fees, Results |
| `main` | The primary content, once per page | Admissions notice |
| `section` | Thematic group with its own heading | "Courses offered" |
| `article` | Self-contained piece that could stand alone | One news item |
| `aside` | Related but secondary content | Important dates box |
| `footer` | Closing info for the page or section | Address and contact |

## College home page

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Riverside College</title>
</head>
<body>
  <header>
    <h1>Riverside College</h1>
  </header>
  <nav>
    <ul>
      <li><a href="fees.html">Fees</a></li>
      <li><a href="results.html">Results</a></li>
    </ul>
  </nav>
  <main>
    <section>
      <h2>Admissions 2026</h2>
      <p>Forms for BA, BCom and BSc are open till 30 June.</p>
    </section>
    <section>
      <h2>Campus news</h2>
      <article>
        <h3>Cricket team wins zonal trophy</h3>
        <p>The team beat Hillside College by 24 runs.</p>
      </article>
    </section>
    <aside>
      <h2>Important dates</h2>
      <p>Hall tickets released on 2 May.</p>
    </aside>
  </main>
  <footer>
    <p>Contact: office@example.edu</p>
  </footer>
</body>
</html>
```

```output
Banner with the college name, a list of navigation links
Main area: Admissions section, Campus news with one article, Important dates box
Footer with the contact email
Screen readers list these regions as landmarks the user can jump between
```

## How to choose, step by step

1. Is it the main content of this page? Use `main`, only once.
2. Would it still make sense copied onto another site? Use `article`.
3. Is it a themed part of the page with a heading? Use `section`.
4. Is it a side note? Use `aside`.
5. None of these, just a styling box? Use `div`.

> warn: A common mistake is using `section` as a styling wrapper with no heading. If a box has no heading and no meaning, it should be a `div`.

> tip: Exam answer for "why semantic HTML": better accessibility (landmarks), better search engine understanding, and code that is easier for other developers to read.

?? Which tag wraps the primary content of a page? | div | main* | section | main is the primary landmark and appears once.
?? nav typically contains? | Images only | Links to major parts of the site* | CSS rules | nav holds main navigation links.
?? A single news post that could stand alone is best marked as? | section | article* | aside | article is self-contained content.

Q: What is the difference between article and section?
A: An article is self-contained and makes sense on its own, like a blog post or news item. A section is a thematic group inside a document, usually with a heading, that may not make sense on its own.
T: Semantics
