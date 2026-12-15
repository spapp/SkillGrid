---
id: dn-razor
title: Razor Pages and MVC (overview)
level: 3
minutes: 10
module: Part 4: Production topics
---
Not every college project is an API. A hostel complaint form or a library search page often just needs HTML pages made on the server. ASP.NET Core does this with **Razor**, and the viva question that follows is usually about MVC and cross-site scripting (XSS).

## Options for server-side HTML

| Style | Template | Code lives in | Fits |
|---|---|---|---|
| Razor Pages | `dotnet new razor` | `Pages/Index.cshtml` + `Index.cshtml.cs` (PageModel) | Page-focused apps: forms, admin screens |
| MVC | `dotnet new mvc` | Controllers + Views + Models | Larger apps with many actions per area |
| Blazor | `dotnet new blazor` | `.razor` components | Interactive UI written in C# |

**Razor** is the syntax: HTML with C# after `@`. Razor Pages and MVC views use `.cshtml` files. **Blazor** components also use Razor syntax (`.razor` files); Blazor is an alternative to Razor Pages/MVC when you want an interactive app where clicks update the page without full reloads.

## A real Razor Page

The page needs two files next to `Program.cs` (created by `dotnet new razor`). Our checker builds a single `Program.cs`, so these are not run here; they work as-is inside a Razor Pages project.

```cshtml
@* nocheck — needs a Razor Pages project (Pages/Index.cshtml + PageModel), not a single Program.cs *@
@page
@model IndexModel
<h1>Hostel complaints</h1>
<form method="get">
  <input name="name" value="@Model.Name" />
  <button>Greet</button>
</form>
@if (!string.IsNullOrEmpty(Model.Name))
{
    <p>Hello @Model.Name, your complaint count is @Model.Count</p>
}
```

```csharp
// nocheck — PageModel for Pages/Index.cshtml, compiled inside a Razor Pages project
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.RazorPages;

public class IndexModel : PageModel
{
    [BindProperty(SupportsGet = true)]
    public string? Name { get; set; }
    public int Count { get; private set; }

    public void OnGet() => Count = string.IsNullOrEmpty(Name) ? 0 : 2;
}
```

`OnGet` runs for GET requests; `[BindProperty(SupportsGet = true)]` fills `Name` from `?name=...`. `Program.cs` needs `builder.Services.AddRazorPages();` and `app.MapRazorPages();`.

## Why Razor encodes output

`@Model.Name` is **HTML-encoded automatically**. If a user types `<script>`, the browser shows the text instead of running it. When you build HTML yourself in C#, you must encode it the same way:

```csharp
using System.Net;

string RenderGreeting(string name) => $"<p>Hello {WebUtility.HtmlEncode(name)}</p>";

Console.WriteLine(RenderGreeting("BCA"));
Console.WriteLine(RenderGreeting("<script>alert('hacked')</script>"));
Console.WriteLine(RenderGreeting("Tom & Jerry"));
```

```output
<p>Hello BCA</p>
<p>Hello &lt;script&gt;alert(&#39;hacked&#39;)&lt;/script&gt;</p>
<p>Hello Tom &amp; Jerry</p>
```

Step by step: `<` becomes `&lt;`, `>` becomes `&gt;`, `'` becomes `&#39;`, `&` becomes `&amp;`. The browser displays those characters but never treats them as tags.

> warn: Common mistake: `@Html.Raw(userInput)` in a Razor view, or string-building HTML without encoding. Both switch off protection and allow XSS. Use `Html.Raw` only for HTML you generated and trust.

> tip: Exam tip: MVC stands for Model (data and rules), View (HTML template), Controller (handles the request and picks the view). In Razor Pages, the PageModel plays the controller's role for one page.

?? First line of the encoding sample? | Hello BCA | <p>Hello BCA</p>* | @BCA | Plain text is unchanged; the tags come from our template.
?? MVC C stands for? | CSS | Controller* | Core | It handles HTTP input and chooses a view.
?? What does `<script>` become after HtmlEncode? | It is removed | &lt;script&gt;* | It runs | Angle brackets turn into entities.

Q: What is Blazor?
A: A .NET UI framework where you build interactive components in C# using Razor syntax (.razor files). It runs either in the browser on WebAssembly or on the server over a real-time connection, as an alternative to Razor Pages or MVC for interactive apps.
T: UI
