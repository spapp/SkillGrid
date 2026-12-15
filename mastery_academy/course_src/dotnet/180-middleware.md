---
id: dn-middleware
title: Middleware pipeline
level: 3
minutes: 11
module: Part 4: Production topics
---
"Why does my login check run after my endpoint?" is a classic project bug, and the answer is always **middleware order**. Every request in ASP.NET Core walks through a chain of middleware, and the order you write in `Program.cs` is the order they run.

## How the pipeline works

Each middleware gets the request and a `next` delegate. It can:

- do work **before** calling `next` (log, check a header),
- call `await next()` to pass the request on,
- do work **after** `next` returns (time it, log the status code),
- or **short-circuit**: write a response and not call `next` at all.

A typical order is: exception handling → logging → routing → authentication → authorization → endpoint.

| Middleware | Call | Why here |
|---|---|---|
| Exception handling | `app.UseExceptionHandler("/error")` | First, so it can catch errors from everything after it |
| Request logging | `app.UseHttpLogging()` or custom `Use` | Early, to see every request |
| Routing | `app.UseRouting()` | Picks the endpoint (added automatically by `WebApplication` if you do not call it) |
| Authentication | `app.UseAuthentication()` | Works out who the user is |
| Authorization | `app.UseAuthorization()` | Needs the user and the chosen endpoint |
| Endpoint | `app.MapGet(...)` | Your handler |

## Before, after and a short-circuit

```csharp
using System.Collections.Concurrent;

var builder = WebApplication.CreateBuilder(args);
builder.WebHost.UseUrls("http://127.0.0.1:0");
builder.Logging.ClearProviders();
var app = builder.Build();

var log = new ConcurrentQueue<string>();

app.Use(async (ctx, next) =>
{
    log.Enqueue($"A before {ctx.Request.Path}");
    await next();
    log.Enqueue($"A after {ctx.Response.StatusCode}");
});

app.Use(async (ctx, next) =>
{
    if (ctx.Request.Path.StartsWithSegments("/staff-room"))
    {
        log.Enqueue("B short-circuit");
        ctx.Response.StatusCode = 403;
        await ctx.Response.WriteAsync("Students not allowed");
        return;
    }
    log.Enqueue("B before");
    await next();
    log.Enqueue("B after");
});

app.MapGet("/canteen", () =>
{
    log.Enqueue("endpoint /canteen");
    return "Menu: dosa Rs 60";
});

await app.StartAsync();
using var http = new HttpClient { BaseAddress = new Uri(app.Urls.First()) };
foreach (var url in new[] { "/canteen", "/staff-room" })
{
    var r = await http.GetAsync(url);
    Console.WriteLine($"{url} -> {(int)r.StatusCode} {await r.Content.ReadAsStringAsync()}");
}
await app.StopAsync();

Console.WriteLine("Pipeline log:");
foreach (var line in log) Console.WriteLine("  " + line);
```

```output
/canteen -> 200 Menu: dosa Rs 60
/staff-room -> 403 Students not allowed
Pipeline log:
  A before /canteen
  B before
  endpoint /canteen
  B after
  A after 200
  A before /staff-room
  B short-circuit
  A after 403
```

## Reading the log, step by step

1. For `/canteen` the request goes A → B → endpoint, then unwinds B → A, like nested function calls.
2. For `/staff-room`, B writes a 403 and returns without `next`, so the endpoint never runs.
3. A still sees the request coming back and logs the 403.

We print the log after `StopAsync`, which waits for running requests to finish, so the order is always the same.

> warn: Common mistake: changing headers or the status code **after** `await next()` once the endpoint has started writing the body. The response has already begun, and ASP.NET Core throws. Set headers before calling `next`, or use `ctx.Response.OnStarting(...)`.

> tip: Exam tip: draw the pipeline as nested boxes (A contains B contains endpoint). It explains "before", "after" and short-circuiting in one diagram.

?? What runs first for /canteen? | The endpoint | Middleware A's before step* | Middleware B's after step | Middleware runs in the order it was added.
?? Middleware calls next? | Never | Usually calls the next delegate* | Twice for safety | The chain continues unless it short-circuits.
?? Why does the endpoint not run for /staff-room? | It crashed | Middleware B short-circuited* | Routing failed | B wrote a 403 and returned without calling next.

Q: What does exception handling middleware do?
A: Placed first in the pipeline, it catches unhandled exceptions from later middleware and endpoints, logs them, and returns a safe error response (for example ProblemDetails JSON with status 500) instead of a raw stack trace.
T: Middleware
