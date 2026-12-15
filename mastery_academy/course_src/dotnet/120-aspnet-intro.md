---
id: dn-aspnet-intro
title: What is ASP.NET Core?
level: 2
minutes: 9
module: Part 3: OOP and web
---
A college fee portal, a hostel complaint app, a placement cell API for a mobile app: all of them need a server that answers HTTP requests. **ASP.NET Core** is the .NET framework for that, and it runs on Windows, Mac and Linux.

## Pieces you will meet

| Piece | Role | Lesson |
|---|---|---|
| Kestrel | The built-in web server that listens on a port | This one |
| `WebApplication` | Builds and runs your app | This one |
| Minimal APIs | Map a URL to a C# function | Minimal API, Routing |
| Dependency injection | Hands services to your code | DI |
| Middleware | Steps every request passes through | Middleware |
| Configuration | Settings from JSON, env vars | Config |
| EF Core | ORM for databases | EF Core |

## Project templates

| Command | Gives you |
|---|---|
| `dotnet new web -o FeeApi` | Empty minimal web app |
| `dotnet new webapi -o FeeApi` | API starter with OpenAPI/Swagger |
| `dotnet new razor -o Portal` | Razor Pages (HTML from the server) |
| `dotnet new mvc -o Portal` | Model-View-Controller app |

## A real server in one file

This sample is a complete web app. It starts Kestrel on a free local port, calls itself once with `HttpClient`, prints the answer and shuts down. That way the output is the same every time. In your own project you would call `app.Run()` and open the URL in a browser instead.

```csharp
var builder = WebApplication.CreateBuilder(args);
builder.WebHost.UseUrls("http://127.0.0.1:0");
builder.Logging.ClearProviders();
var app = builder.Build();

app.MapGet("/", () => "Welcome to Greenfield College API");

await app.StartAsync();
using var http = new HttpClient { BaseAddress = new Uri(app.Urls.First()) };
var response = await http.GetAsync("/");
Console.WriteLine($"Status: {(int)response.StatusCode}");
Console.WriteLine(await response.Content.ReadAsStringAsync());
await app.StopAsync();
```

```output
Status: 200
Welcome to Greenfield College API
```

## What happens on each request, step by step

1. Kestrel accepts the TCP connection and parses the HTTP request.
2. The request goes through the **middleware pipeline** (logging, errors, auth, routing).
3. Routing matches `GET /` to your lambda.
4. Your return value (a string here) becomes the response body with status 200.

Port `0` asks the operating system for any free port; `app.Urls` then holds the real address. `ClearProviders()` only stops log lines from mixing into our printed output.

> warn: Common mistake: thinking ASP.NET Core needs Windows and IIS. It runs on Kestrel on any OS. IIS or Nginx can sit in front as a reverse proxy, but they are optional.

> note: Viva note: ASP.NET Core (2016 onwards) replaced the Windows-only ASP.NET on .NET Framework. New projects should target a supported release, currently .NET 10 (LTS).

?? Kestrel is? | A database | The built-in web server* | A CSS library | It listens on a port and handles HTTP.
?? Which template gives an empty minimal web app? | dotnet new console | dotnet new web* | dotnet new classlib | web is the empty ASP.NET Core template.
?? Status code for the successful GET / in the sample? | 404 | 200* | 500 | A string result is returned as 200 OK.

Q: ASP.NET Core vs ASP.NET on .NET Framework?
A: ASP.NET Core is cross-platform, open source, faster and built around middleware and dependency injection. The older ASP.NET runs only on Windows with .NET Framework and gets only maintenance fixes; new work uses ASP.NET Core on a supported .NET release (currently .NET 10 LTS).
T: Web
