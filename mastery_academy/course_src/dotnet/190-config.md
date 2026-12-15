---
id: dn-config
title: Configuration and appsettings
level: 3
minutes: 10
module: Part 4: Production topics
---
Your project uses SQLite on your laptop, a different database on the college server, and the fee amount changes every year. Hard-coding these values means editing code for each machine. ASP.NET Core **configuration** keeps them outside the code.

## Where settings come from

`WebApplication.CreateBuilder` loads these sources in order. **Later sources override earlier ones** for the same key.

| Order | Source | Typical use |
|---|---|---|
| 1 | `appsettings.json` | Defaults committed to the repo |
| 2 | `appsettings.{Environment}.json` | e.g. `appsettings.Development.json` |
| 3 | User secrets (Development only) | Your local API keys |
| 4 | Environment variables | Server settings, e.g. `Fee__Yearly=47000` |
| 5 | Command-line arguments | `--Fee:Yearly=48000` |

Keys are hierarchical with a colon: `Fee:Yearly` is `"Yearly"` inside the `"Fee"` object in JSON. In environment variables, use a double underscore: `Fee__Yearly`.

```json
{
  "Fee": { "Yearly": 45000, "Currency": "INR", "LateFinePerDay": 50 }
}
```

## IConfiguration and the options pattern

The sample adds settings from memory (standing in for the JSON file above), then a second in-memory source to show overriding. It binds the `Fee` section to a class and reads it in an endpoint.

```csharp
using Microsoft.Extensions.Options;

var builder = WebApplication.CreateBuilder(args);
builder.WebHost.UseUrls("http://127.0.0.1:0");
builder.Logging.ClearProviders();

builder.Configuration.AddInMemoryCollection(new Dictionary<string, string?>
{
    ["Fee:Yearly"] = "45000",
    ["Fee:Currency"] = "INR",
    ["Fee:LateFinePerDay"] = "50",
});
builder.Configuration.AddInMemoryCollection(new Dictionary<string, string?>
{
    ["Fee:Yearly"] = "47000",
});

builder.Services.Configure<FeeOptions>(builder.Configuration.GetSection("Fee"));
var app = builder.Build();

Console.WriteLine($"Raw key: {app.Configuration["Fee:Currency"]} {app.Configuration["Fee:Yearly"]}");
Console.WriteLine($"Missing key is null: {app.Configuration["Fee:Hostel"] is null}");

app.MapGet("/fee/late/{days:int}", (int days, IOptions<FeeOptions> opt) =>
{
    var f = opt.Value;
    return $"{f.Currency} {f.Yearly + days * f.LateFinePerDay} after {days} late days";
});

await app.StartAsync();
using var http = new HttpClient { BaseAddress = new Uri(app.Urls.First()) };
Console.WriteLine(await http.GetStringAsync("/fee/late/4"));
await app.StopAsync();

class FeeOptions
{
    public int Yearly { get; set; }
    public string Currency { get; set; } = "";
    public int LateFinePerDay { get; set; }
}
```

```output
Raw key: INR 47000
Missing key is null: True
INR 47200 after 4 late days
```

## How it works, step by step

1. Both in-memory sources set `Fee:Yearly`; the one added later wins, so it is 47000.
2. `Configure<FeeOptions>` binds the section: text `"50"` becomes the `int` 50.
3. The endpoint asks for `IOptions<FeeOptions>` through DI and gets typed values.
4. 47000 + 4 × 50 = 47200.

Reading `config["Fee:Yearly"]` everywhere gives you strings and typos. The **options pattern** gives one typed class, checked by the compiler.

> warn: Common mistake: committing database passwords or API keys in `appsettings.json`. Anyone with the repo can read them. Use user secrets (`dotnet user-secrets set "Db:Password" "..."`) on your laptop and environment variables or a secret store on the server.

> note: `IOptions<T>` reads values once. If you need changes in `appsettings.json` to apply without restarting, use `IOptionsSnapshot<T>` (per request) or `IOptionsMonitor<T>`.

?? First line printed? | 45000 only | Raw key: INR 47000* | Fee | The later source overrode Yearly.
?? Secrets in the repo? | Good practice | Bad practice* | Required by ASP.NET Core | Use user secrets or environment variables.
?? Environment variable for the key Fee:Yearly? | Fee.Yearly | Fee__Yearly* | FEE-YEARLY | A double underscore stands for the colon.

Q: What is the options pattern?
A: You bind a configuration section to a class with services.Configure<FeeOptions>(config.GetSection("Fee")) and inject IOptions<FeeOptions>. Code then reads typed properties instead of string keys, and the settings for one feature live in one class.
T: Config
