---
id: html-start-here
title: Start here — what HTML does
level: 1
minutes: 8
module: Part 1: Start here
---
Every college portal you use, from the fee payment page to the results page, is built on HTML. Your first web practical, and most viva questions in a web designing paper, start here. Learn the basics well and CSS, JavaScript and PHP become much easier.

**HTML** (HyperText Markup Language) describes the **structure** of a web page: headings, paragraphs, links, forms and tables. The browser reads HTML and draws the page. CSS adds colour and layout later; JavaScript adds behaviour.

## Three languages, three jobs

| Language | Job | Canteen menu example |
|---|---|---|
| HTML | Structure and meaning | "This is a heading, this is a list of dishes" |
| CSS | Look and layout | Red heading, two columns |
| JavaScript | Behaviour | Total updates when you tick a dish |

## Your first page

```html
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <title>Canteen Menu</title>
  </head>
  <body>
    <h1>Sunrise College Canteen</h1>
    <p>Today's special: Masala dosa for Rs 40.</p>
  </body>
</html>
```

```output
Tab title: Canteen Menu
Big heading: Sunrise College Canteen
Paragraph: Today's special: Masala dosa for Rs 40.
```

## How to run it (all free tools)

1. Open any text editor. VS Code is a good choice; Notepad also works.
2. Type the page above and save it as `menu.html`. Make sure it is not saved as `menu.html.txt`.
3. Double-click the file, or right-click and choose **Open with** a browser.
4. Edit, save, and press refresh in the browser to see changes.

## Tags and elements

A **tag** is a name in angle brackets, like `<p>`. Most tags come in pairs: an opening `<p>` and a closing `</p>`. The opening tag, the content and the closing tag together make an **element**. Extra information goes in **attributes**, written as `name="value"` inside the opening tag, such as `lang="en"`.

> warn: A common first-day mistake is saving the file as `menu.html.txt` because Windows hides extensions. Turn on "File name extensions" in File Explorer so you can see the real name.

> tip: Close every tag you open, in reverse order. `<p><strong>Hi</strong></p>` is right; `<p><strong>Hi</p></strong>` is wrong nesting and loses marks in practicals.

?? HTML is mainly used for? | Styling colours | Describing page structure* | Storing data in SQL | HTML gives structure; CSS paints it.
?? Which file extension is typical for a web page? | .css | .html* | .exe | Browsers expect .html or .htm.
?? In `<html lang="en">`, what is `lang="en"`? | A tag | An attribute* | A comment | Attributes add extra information inside an opening tag.

Q: What is the difference between HTML and HTTP?
A: HTML is the document format that describes a page. HTTP is the protocol a browser uses to request that document from a server and receive it. You can open an HTML file from your disk without HTTP, but a website is delivered over HTTP or HTTPS.
T: Start here

Q: Is HTML a programming language?
A: No. HTML is a markup language: it labels content (heading, list, table) but has no variables, loops or conditions. Logic comes from JavaScript in the browser or PHP on the server.
T: Start here
