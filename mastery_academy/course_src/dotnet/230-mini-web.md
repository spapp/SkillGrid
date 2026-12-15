---
id: dn-mini-web
title: Mini project — health check endpoint logic
level: 3
minutes: 11
module: Part 4: Production topics
---
When your project is deployed behind a load balancer or a container platform, something has to ask "is this app alive and able to work?" every few seconds. The answer comes from a **/health** endpoint. ASP.NET Core has health checks built in, and this mini project wires them up for real.

## What a health endpoint reports

| Status | HTTP code | Meaning for the load balancer |
|---|---|---|
| Healthy | 200 | Send traffic here |
| Degraded | 200 | Still working, but something is slow; alert the team |
| Unhealthy | 503 | Stop sending traffic, try another copy of the app |

| Endpoint | Checks | Used for |
|---|---|---|
| `/health/live` | Process is running (no checks) | Restart the app if this fails |
| `/health/ready` | Database, disk, other dependencies | Send traffic only when ready |

## Step 1: the JSON shape

```csharp
using System.Text.Json;

var health = new { status = "Healthy", checks = new[] { "db", "api" } };
Console.WriteLine(JsonSerializer.Serialize(health));
```

```output
{"status":"Healthy","checks":["db","api"]}
```

## Step 2: built-in health checks

`AddHealthChecks()` registers checks; `MapHealthChecks` exposes them. Here the "fee database" check reads a flag so we can make it fail on purpose.

```csharp
using Microsoft.AspNetCore.Diagnostics.HealthChecks;
using Microsoft.Extensions.Diagnostics.HealthChecks;

var builder = WebApplication.CreateBuilder(args);
builder.WebHost.UseUrls("http://127.0.0.1:0");
builder.Logging.ClearProviders();

var feeDb = new FeeDbState();
builder.Services.AddSingleton(feeDb);
builder.Services.AddHealthChecks()
    .AddCheck("self", () => HealthCheckResult.Healthy())
    .AddCheck<FeeDbCheck>("fee-db", tags: new[] { "ready" });

var app = builder.Build();
app.MapHealthChecks("/health/live", new HealthCheckOptions { Predicate = _ => false });
app.MapHealthChecks("/health/ready", new HealthCheckOptions { Predicate = c => c.Tags.Contains("ready") });
app.MapHealthChecks("/health");

await app.StartAsync();
using var http = new HttpClient { BaseAddress = new Uri(app.Urls.First()) };

async Task Probe(string url)
{
    var r = await http.GetAsync(url);
    Console.WriteLine($"{url} -> {(int)r.StatusCode} {await r.Content.ReadAsStringAsync()}");
}

await Probe("/health");
feeDb.Online = false;
Console.WriteLine("-- fee database goes down --");
await Probe("/health/live");
await Probe("/health/ready");
await Probe("/health");
await app.StopAsync();

class FeeDbState { public bool Online { get; set; } = true; }

class FeeDbCheck : IHealthCheck
{
    private readonly FeeDbState _db;
    public FeeDbCheck(FeeDbState db) => _db = db;

    public Task<HealthCheckResult> CheckHealthAsync(HealthCheckContext context, CancellationToken ct = default)
        => Task.FromResult(_db.Online
            ? HealthCheckResult.Healthy("fee db reachable")
            : HealthCheckResult.Unhealthy("fee db not reachable"));
}
```

```output
/health -> 200 Healthy
-- fee database goes down --
/health/live -> 200 Healthy
/health/ready -> 503 Unhealthy
/health -> 503 Unhealthy
```

## How it works, step by step

1. `AddCheck<FeeDbCheck>` lets DI build the check, so it receives `FeeDbState`.
2. `Predicate = _ => false` runs no checks: `/health/live` only proves the process answers.
3. `/health/ready` runs checks tagged `ready`, so it fails when the database is down.
4. The overall status is the worst result, and Unhealthy maps to 503.

`HealthCheckOptions` lives in `Microsoft.AspNetCore.Diagnostics.HealthChecks` and `IHealthCheck` in `Microsoft.Extensions.Diagnostics.HealthChecks`; both ship with ASP.NET Core, so no package is needed. Publishing for a server is `dotnet publish -c Release`.

> warn: Common mistake: putting database checks on the liveness endpoint. When the database has a short outage, the platform restarts every healthy app copy, which makes the outage worse. Keep dependency checks on readiness.

> tip: Extend it: write a `ResponseWriter` in `HealthCheckOptions` to return JSON with each check's name and description, like the Step 1 shape.

?? status field in the Step 1 JSON? | db | Healthy* | api | It is the top-level property.
?? HTTP code when a health check is Unhealthy? | 200 | 503* | 404 | 503 Service Unavailable tells the balancer to stop sending traffic.
?? Why does /health/live stay 200 when the database is down? | It is cached | It runs no checks* | It ignores errors by luck | Its predicate excludes every check.

Q: What does dotnet publish do?
A: dotnet publish -c Release compiles in Release mode and copies the app with everything it needs into a publish folder, ready for a Linux service, IIS, or a container image.
T: Projects
