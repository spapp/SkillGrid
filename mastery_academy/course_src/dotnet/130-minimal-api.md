---
id: dn-minimal-api
title: Minimal API — route handlers
level: 2
minutes: 11
module: Part 3: OOP and web
---
For a project viva you may be asked to "add an endpoint that returns the fee list and one that adds a student". With **minimal APIs** that is a few lines each: map an HTTP verb and a URL to a C# function.

## Mapping verbs to handlers

| Method | Verb | Typical use | Common success code |
|---|---|---|---|
| `app.MapGet` | GET | Read data | 200 OK |
| `app.MapPost` | POST | Create | 201 Created |
| `app.MapPut` | PUT | Replace / update | 200 or 204 |
| `app.MapDelete` | DELETE | Remove | 204 No Content |

What the handler returns decides the response:

| Handler returns | Response |
|---|---|
| `string` | `text/plain`, 200 |
| Any object or list | JSON, 200 |
| `Results.Created(url, obj)` | 201 + `Location` header + JSON |
| `Results.NotFound()` | 404 |

## A small fee API you can run

This complete app starts a local server, calls its own endpoints with `HttpClient`, prints what came back and stops.

```csharp
using System.Net.Http.Json;

var builder = WebApplication.CreateBuilder(args);
builder.WebHost.UseUrls("http://127.0.0.1:0");
builder.Logging.ClearProviders();
var app = builder.Build();

var students = new List<Student> { new(101, "Anita", 45000) };

app.MapGet("/fee", () => "Rs 45000");
app.MapGet("/students", () => students);
app.MapPost("/students", (Student s) =>
{
    students.Add(s);
    return Results.Created($"/students/{s.Roll}", s);
});

await app.StartAsync();
using var http = new HttpClient { BaseAddress = new Uri(app.Urls.First()) };

Console.WriteLine(await http.GetStringAsync("/fee"));

var created = await http.PostAsJsonAsync("/students", new Student(102, "Ravi", 38000));
Console.WriteLine($"POST -> {(int)created.StatusCode}, Location: {created.Headers.Location}");

Console.WriteLine(await http.GetStringAsync("/students"));

var missing = await http.GetAsync("/hostel");
Console.WriteLine($"GET /hostel -> {(int)missing.StatusCode}");

await app.StopAsync();

record Student(int Roll, string Name, int Fee);
```

```output
Rs 45000
POST -> 201, Location: /students/102
[{"roll":101,"name":"Anita","fee":45000},{"roll":102,"name":"Ravi","fee":38000}]
GET /hostel -> 404
```

## How it works, step by step

1. `MapPost("/students", (Student s) => ...)` tells ASP.NET Core to read the JSON body and **bind** it to a `Student`.
2. `Results.Created` sends 201 with a `Location` header pointing at the new resource.
3. Returning the list from `MapGet` serialises it to JSON. Property names become **camelCase** (`Roll` becomes `roll`) by default.
4. No route matches `/hostel`, so the framework answers 404 without any code from you.

The `record Student` at the bottom must come after the top-level statements; types are allowed there.

> warn: Common mistake: keeping data in a plain `List` in a real app. It vanishes when the server restarts and is not safe when two requests write at the same time. Use a database (EF Core) for real data; the list here is only for learning.

> tip: Exam tip: say the status code with the verb. "POST returns 201 Created with a Location header" earns more marks than "POST adds the student".

?? What does GET /fee return in the sample? | Not found | Rs 45000* | /fee | The handler's string becomes the body.
?? MapGet associates? | A SQL table | A URL and GET verb with a delegate* | An HTML file | It adds an entry to the route table.
?? Status code from Results.Created? | 200 | 201* | 204 | 201 Created, with a Location header.

Q: Minimal APIs vs MVC controllers?
A: Minimal APIs map routes directly to lambdas or methods with little ceremony, good for small services and microservices. Controllers group actions in classes and add conventions, filters and model binding features that help in large APIs. Both run on the same ASP.NET Core pipeline.
T: Web
