---
id: dn-auth
title: Authentication overview
level: 3
minutes: 12
module: Part 4: Production topics
---
A marks portal where anyone can call `/marks/edit` is a failed project review. You need two checks: **who is calling** (authentication) and **are they allowed to do this** (authorization). ASP.NET Core does both in middleware, and the status codes 401 and 403 tell the client which check failed.

## Two separate questions

| Step | Question | Fails with | Middleware |
|---|---|---|---|
| Authentication | Who are you? Is your token or cookie valid? | 401 Unauthorized | `UseAuthentication` |
| Authorization | May this user do this action? | 403 Forbidden | `UseAuthorization` |

Authentication always happens first: the token is validated and turned into a user (a `ClaimsPrincipal` with claims such as name and role). Only then can authorization check rules like "role must be Staff".

| Scheme | Used by | How it travels |
|---|---|---|
| Cookie | Browser apps (Razor Pages, MVC) | `Cookie` header set at login |
| JWT bearer | Mobile apps, SPAs, APIs | `Authorization: Bearer <token>` |
| Custom header | Learning, internal tools | Any header you define |

## The authorization rule alone

```csharp
bool IsAllowed(string role) => role == "Student" || role == "Staff";

Console.WriteLine(IsAllowed("Student") ? "Allow" : "Deny");
Console.WriteLine(IsAllowed("Guest") ? "Allow" : "Deny");
```

```output
Allow
Deny
```

`IsAllowed` only decides permission for a role that is already known. Working out the role from a token is the authentication step.

## Both steps in a real app

JWT bearer needs an extra NuGet package, so this runnable sample uses a small custom header scheme built on the framework's own `AuthenticationHandler`. The pipeline, 401/403 behaviour and policies are exactly the same as with JWT.

```csharp
using System.Security.Claims;
using System.Text.Encodings.Web;
using Microsoft.AspNetCore.Authentication;
using Microsoft.Extensions.Options;

var builder = WebApplication.CreateBuilder(args);
builder.WebHost.UseUrls("http://127.0.0.1:0");
builder.Logging.ClearProviders();
builder.Services.AddAuthentication("Campus")
    .AddScheme<AuthenticationSchemeOptions, CampusTokenHandler>("Campus", null);
builder.Services.AddAuthorization(o =>
    o.AddPolicy("StaffOnly", p => p.RequireRole("Staff")));
var app = builder.Build();

app.UseAuthentication();
app.UseAuthorization();

app.MapGet("/marks", (ClaimsPrincipal u) => $"Hello {u.Identity!.Name}, your marks: 78")
   .RequireAuthorization();
app.MapPost("/marks/edit", () => "Marks updated")
   .RequireAuthorization("StaffOnly");

await app.StartAsync();
using var http = new HttpClient { BaseAddress = new Uri(app.Urls.First()) };

async Task Call(HttpMethod method, string url, string? token)
{
    var req = new HttpRequestMessage(method, url);
    if (token is not null) req.Headers.Add("X-Campus-Token", token);
    var r = await http.SendAsync(req);
    var body = await r.Content.ReadAsStringAsync();
    Console.WriteLine($"{method} {url} token={token ?? "none"} -> {(int)r.StatusCode} {(body == "" ? "(no body)" : body)}");
}

await Call(HttpMethod.Get, "/marks", null);
await Call(HttpMethod.Get, "/marks", "tok-anita");
await Call(HttpMethod.Post, "/marks/edit", "tok-anita");
await Call(HttpMethod.Post, "/marks/edit", "tok-rao");
await app.StopAsync();

class CampusTokenHandler : AuthenticationHandler<AuthenticationSchemeOptions>
{
    static readonly Dictionary<string, (string Name, string Role)> Tokens = new()
    {
        ["tok-anita"] = ("Anita", "Student"),
        ["tok-rao"] = ("Prof Rao", "Staff"),
    };

    public CampusTokenHandler(IOptionsMonitor<AuthenticationSchemeOptions> options,
        ILoggerFactory logger, UrlEncoder encoder) : base(options, logger, encoder) { }

    protected override Task<AuthenticateResult> HandleAuthenticateAsync()
    {
        if (!Request.Headers.TryGetValue("X-Campus-Token", out var token))
            return Task.FromResult(AuthenticateResult.NoResult());
        if (!Tokens.TryGetValue(token.ToString(), out var user))
            return Task.FromResult(AuthenticateResult.Fail("Unknown token"));

        var claims = new[] { new Claim(ClaimTypes.Name, user.Name), new Claim(ClaimTypes.Role, user.Role) };
        var principal = new ClaimsPrincipal(new ClaimsIdentity(claims, Scheme.Name));
        return Task.FromResult(AuthenticateResult.Success(new AuthenticationTicket(principal, Scheme.Name)));
    }
}
```

```output
GET /marks token=none -> 401 (no body)
GET /marks token=tok-anita -> 200 Hello Anita, your marks: 78
POST /marks/edit token=tok-anita -> 403 (no body)
POST /marks/edit token=tok-rao -> 200 Marks updated
```

How it works, step by step:

1. No header: the handler returns `NoResult`, the user is anonymous, so `RequireAuthorization` answers **401**.
2. Anita's token is valid: she becomes a user with role Student, and `/marks` returns **200**.
3. Anita is known but not Staff, so the `StaffOnly` policy answers **403**.
4. Prof Rao has role Staff and may edit.

In a real project the tokens are signed JWTs issued by a login endpoint after checking a **hashed** password, not a dictionary.

> warn: Common mistake: returning 403 for a missing or expired token. No valid identity is 401 (the client should log in again); a known user without permission is 403 (logging in again will not help).

> note: Never store plain-text passwords. ASP.NET Core Identity hashes them with PBKDF2 and a per-user salt; use it or an equivalent library.

?? IsAllowed("Student") prints? | Deny | Allow* | Error | Student is in the allowed roles.
?? IsAllowed("Guest") prints? | Allow | Deny* | Error | Guest is not an allowed role.
?? Status when a Student calls the StaffOnly endpoint? | 401 | 403* | 200 | She is authenticated but not authorized.

Q: Difference between authentication and authorization?
A: Authentication proves who you are, for example by validating a token or cookie, and fails with 401. Authorization decides whether that known user may perform the action, using roles, claims or policies, and fails with 403. Authentication always runs first.
T: Security
