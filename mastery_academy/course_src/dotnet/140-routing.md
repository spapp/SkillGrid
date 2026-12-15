---
id: dn-routing
title: Route parameters
level: 2
minutes: 10
module: Part 3: OOP and web
---
A student portal needs URLs like `/students/101` and `/fees?year=2`. Reading values from the URL correctly, and answering with the right status code when the value is wrong, is exactly what API viva questions test.

## Where values come from

| Source | URL example | Handler parameter |
|---|---|---|
| Route segment | `/students/101` with route `/students/{id}` | `int id` |
| Query string | `/fees?year=2` | `int year` |
| Route constraint | `/students/{id:int}` | Only matches if the segment is an int |
| JSON body | POST body | `Student s` |

## Which status code?

| Situation | Code | Meaning |
|---|---|---|
| Found | 200 OK | Here is the data |
| Bad input, e.g. id 0 or negative | 400 Bad Request | Your request is invalid; do not retry it unchanged |
| Valid id, but no such student | 404 Not Found | The resource does not exist |
| Text where an int is needed, with `{id:int}` | 404 | No route matched |

## Runnable example

```csharp
var builder = WebApplication.CreateBuilder(args);
builder.WebHost.UseUrls("http://127.0.0.1:0");
builder.Logging.ClearProviders();
var app = builder.Build();

var names = new Dictionary<int, string> { [101] = "Anita", [102] = "Ravi" };

app.MapGet("/students/{id:int}", (int id) =>
{
    if (id <= 0) return Results.BadRequest("Roll must be positive");
    return names.TryGetValue(id, out var name)
        ? Results.Ok($"Roll {id}: {name}, fee pending")
        : Results.NotFound();
});

app.MapGet("/fees", (int year) => $"Year {year} fee Rs {40000 + year * 2500}");

await app.StartAsync();
using var http = new HttpClient { BaseAddress = new Uri(app.Urls.First()) };

foreach (var url in new[] { "/students/101", "/students/0", "/students/999", "/students/abc", "/fees?year=2" })
{
    var r = await http.GetAsync(url);
    var body = await r.Content.ReadAsStringAsync();
    Console.WriteLine($"{url} -> {(int)r.StatusCode} {(body == "" ? "(no body)" : body)}");
}

await app.StopAsync();
```

```output
/students/101 -> 200 "Roll 101: Anita, fee pending"
/students/0 -> 400 "Roll must be positive"
/students/999 -> 404 (no body)
/students/abc -> 404 (no body)
/fees?year=2 -> 200 Year 2 fee Rs 45000
```

## Reading the output, step by step

1. `Results.Ok(string)` sends the string as **JSON**, so it appears in quotes. Returning a plain `string` (the `/fees` route) sends `text/plain` without quotes.
2. Roll 0 reaches the handler (it is an int) and our check returns 400.
3. Roll 999 is a valid number that we do not have: 404.
4. `abc` fails the `:int` constraint, so no route matches and the framework returns 404 itself.
5. `year` is not in the route template, so it is read from the query string: 40000 + 2 × 2500 = 45000.

> warn: Common mistake: returning 404 for every problem. If the client sent an impossible value (negative roll, missing field), that is 400 Bad Request. 404 means the input was fine but nothing exists there.

> tip: Exam tip: route constraints like `{id:int}`, `{id:min(1)}` and `{code:alpha}` reject bad URLs before your code runs. Mention them when asked how to validate route values.

?? What does /students/101 return? | 404 | 200 with the student text* | 400 | 101 exists in the dictionary.
?? A valid student id that is not found should return? | 200 OK | 404 Not Found* | 500 | The resource does not exist.
?? Roll id 0 or negative should return? | 404 Not Found | 400 Bad Request* | 201 Created | The input itself is invalid.

Q: HTTP GET vs POST for creating a student?
A: POST creates a new resource and is not idempotent: sending it twice may create two students. GET only reads, must not change data, and is safe to repeat or cache.
T: Web
