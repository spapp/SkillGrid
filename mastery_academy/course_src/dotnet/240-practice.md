---
id: dn-practice-problems
title: Practice — 10 C# and .NET drills
level: 3
minutes: 25
module: Part 4: Production topics
---
These ten drills mirror the questions asked in lab exams and backend interviews for C# roles. Try each one in a `dotnet new console` project before reading the solution; the grading shows where each drill sits.

## Problems

| # | Grade | Topic |
|---|---|---|
| 1–3 | Easy | Loops, classes, lists |
| 4–7 | Medium | LINQ, interfaces, async, JSON |
| 8–10 | Exam / interview | DI, status codes, routing |

1. **Easy.** Print the multiplication table of 8 for lines 1 to 5 (`8 x 1 = 8` up to `8 x 5 = 40`). Hint: a `for` loop from 1 to 5 inclusive.
2. **Easy.** Write a class `Circle` with a `Radius` property and an `Area()` method; print the area for radius 7 rounded to 2 decimals. Hint: `Math.PI * r * r` and `Math.Round(x, 2)`.
3. **Easy.** Find the largest value in a `List<int>` **without** `Max()`. Hint: start with the first item and compare in a loop.
4. **Medium.** Using LINQ, count students with marks of 40 or more. Hint: `Where` then `Count`, or `Count(predicate)`.
5. **Medium.** Define `interface IExport { string ToCsv(); }` and implement it on a `Student` record. Hint: return the fields joined by commas.
6. **Medium.** Write an `async` method that waits with `Task.Delay(1)` and returns the sum of two numbers. Hint: return type `Task<int>`.
7. **Medium.** Serialise `{ course: "BCA", year: 1 }` to JSON. Hint: an anonymous object and `JsonSerializer`.
8. **Viva.** Explain dependency injection in two sentences and name the three lifetimes.
9. **Viva.** What is the difference between HTTP 401 and 403? Give one example of each.
10. **Interview.** Map the route `/fees/{year}` that returns the year doubled, and 400 for a year below 1. Hint: `MapGet` with an `int year` parameter and `Results.BadRequest`.

> warn: Common mistake: writing `i < 5` for "lines 1 to 5". That stops at 4. Count the lines your loop prints before you submit.

> tip: In the exam, write the expected output next to your code. If the program misbehaves, the examiner can still see you knew the answer.

## Solutions

**1. Table of 8.**

```csharp
for (var i = 1; i <= 5; i++)
    Console.WriteLine($"8 x {i} = {8 * i}");
```

```output
8 x 1 = 8
8 x 2 = 16
8 x 3 = 24
8 x 4 = 32
8 x 5 = 40
```

**2. Circle.** 3.14159... × 49 = 153.938..., rounded to 153.94.

```csharp
var c = new Circle { Radius = 7 };
Console.WriteLine(Math.Round(c.Area(), 2));

class Circle
{
    public double Radius { get; set; }
    public double Area() => Math.PI * Radius * Radius;
}
```

```output
153.94
```

**3. Max without Max().**

```csharp
var marks = new List<int> { 56, 91, 47, 88 };
int best = marks[0];
foreach (int m in marks)
    if (m > best) best = m;
Console.WriteLine(best);
```

```output
91
```

**4. LINQ count.** 72, 40 and 55 qualify; 39 does not.

```csharp
int[] marks = { 72, 39, 40, 55 };
Console.WriteLine(marks.Count(m => m >= 40));
```

```output
3
```

**5. IExport.**

```csharp
IExport e = new Student(101, "Anita", 88);
Console.WriteLine(e.ToCsv());

interface IExport { string ToCsv(); }
record Student(int Roll, string Name, int Marks) : IExport
{
    public string ToCsv() => $"{Roll},{Name},{Marks}";
}
```

```output
101,Anita,88
```

**6. async sum.**

```csharp
static async Task<int> SumAsync(int a, int b)
{
    await Task.Delay(1);
    return a + b;
}

Console.WriteLine(await SumAsync(1200, 450));
```

```output
1650
```

**7. JSON.**

```csharp
using System.Text.Json;

Console.WriteLine(JsonSerializer.Serialize(new { course = "BCA", year = 1 }));
```

```output
{"course":"BCA","year":1}
```

**8. DI in two sentences.** A class declares what it needs in its constructor instead of creating it with `new`, and the framework's container supplies a registered implementation at run time. This keeps classes loosely coupled and lets tests pass fakes; lifetimes are transient (new every time), scoped (one per request) and singleton (one per app).

**9. 401 vs 403.** 401 Unauthorized means the request has no valid identity, for example a missing or expired token; logging in again can fix it. 403 Forbidden means the user is known but not allowed, for example a student calling a staff-only "edit marks" endpoint.

**10. Route with validation.**

```csharp
var builder = WebApplication.CreateBuilder(args);
builder.WebHost.UseUrls("http://127.0.0.1:0");
builder.Logging.ClearProviders();
var app = builder.Build();

app.MapGet("/fees/{year:int}", (int year) =>
    year < 1 ? Results.BadRequest("Year must be 1 or more") : Results.Ok(year * 2));

await app.StartAsync();
using var http = new HttpClient { BaseAddress = new Uri(app.Urls.First()) };
foreach (var url in new[] { "/fees/2", "/fees/0" })
{
    var r = await http.GetAsync(url);
    Console.WriteLine($"{url} -> {(int)r.StatusCode} {await r.Content.ReadAsStringAsync()}");
}
await app.StopAsync();
```

```output
/fees/2 -> 200 4
/fees/0 -> 400 "Year must be 1 or more"
```

`Results.Ok(4)` sends the JSON number `4`; the error string is JSON, so it is in quotes.

?? Last line of solution 1? | 8 x 3 = 24 | 8 x 5 = 40* | 40 alone | The loop runs for i = 1 to 5.
?? 401 means? | Forbidden | Unauthorized, no valid identity* | OK | Not authenticated yet.
?? /fees/0 returns? | 200 | 400* | 404 | Year below 1 is invalid input.

Q: Why is .NET popular for enterprise backends?
A: Strong typing and good tooling catch errors early, ASP.NET Core is fast and cross-platform, LTS releases get three years of support, and built-in DI, configuration, logging and security reduce custom plumbing.
T: Practice
