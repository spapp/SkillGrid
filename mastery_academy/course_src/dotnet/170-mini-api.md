---
id: dn-mini-api
title: Mini project — fee JSON shape
level: 2
minutes: 12
module: Part 3: OOP and web
---
A mobile team in your project group asks: "what exactly will `/fees/101` send back?" You need to agree on a **JSON shape** and keep private fields (like a parent's phone number) out of it. This mini project builds that endpoint for real.

## Goal

| Requirement | Detail |
|---|---|
| `GET /fees/{roll}` | 200 with a fee summary in JSON |
| Unknown roll | 404 |
| Hide private data | Never send `ParentPhone` |
| Field names | camelCase JSON, `INR` as the currency |

## Step 1: serialisation by hand

`System.Text.Json` is built into .NET. This is what ASP.NET Core uses under the hood.

```csharp
using System.Text.Json;

var fee = new { student = "Anita", amount = 45000, currency = "INR" };
var json = JsonSerializer.Serialize(fee);
Console.WriteLine(json);

var pretty = JsonSerializer.Serialize(new FeeLine("Hostel", 30000),
    new JsonSerializerOptions { PropertyNamingPolicy = JsonNamingPolicy.CamelCase });
Console.WriteLine(pretty);

var back = JsonSerializer.Deserialize<FeeLine>("{\"Head\":\"Library\",\"Amount\":1500}");
Console.WriteLine($"{back!.Head} costs {back.Amount}");

record FeeLine(string Head, int Amount);
```

```output
{"student":"Anita","amount":45000,"currency":"INR"}
{"head":"Hostel","amount":30000}
Library costs 1500
```

On its own, `JsonSerializer` keeps C# names (`Head`). The camelCase policy turns them into `head`, which is what most JavaScript and mobile clients expect.

## Step 2: the endpoint with a DTO

```csharp
var builder = WebApplication.CreateBuilder(args);
builder.WebHost.UseUrls("http://127.0.0.1:0");
builder.Logging.ClearProviders();
var app = builder.Build();

var db = new List<StudentEntity>
{
    new(101, "Anita", "98xxxxxx01", 30000, 15000),
    new(102, "Ravi", "98xxxxxx02", 0, 38000),
};

app.MapGet("/fees/{roll:int}", (int roll) =>
{
    var s = db.FirstOrDefault(x => x.Roll == roll);
    if (s is null) return Results.NotFound();
    var dto = new FeeSummary(s.Name, s.HostelFee + s.TuitionFee, "INR", s.HostelFee > 0);
    return Results.Ok(dto);
});

await app.StartAsync();
using var http = new HttpClient { BaseAddress = new Uri(app.Urls.First()) };
foreach (var roll in new[] { 101, 102, 555 })
{
    var r = await http.GetAsync($"/fees/{roll}");
    var body = await r.Content.ReadAsStringAsync();
    Console.WriteLine($"{roll}: {(int)r.StatusCode} {(body == "" ? "(no body)" : body)}");
}
await app.StopAsync();

record StudentEntity(int Roll, string Name, string ParentPhone, int HostelFee, int TuitionFee);
record FeeSummary(string Student, int Amount, string Currency, bool Hosteller);
```

```output
101: 200 {"student":"Anita","amount":45000,"currency":"INR","hosteller":true}
102: 200 {"student":"Ravi","amount":38000,"currency":"INR","hosteller":false}
555: 404 (no body)
```

How it works:

1. `StudentEntity` is the **entity**: everything stored, including `ParentPhone`.
2. `FeeSummary` is the **DTO** (data transfer object): only what the client may see.
3. ASP.NET Core serialises the DTO with camelCase names automatically.
4. Anita: 30000 + 15000 = 45000.

## Extend it yourself

- Add `GET /fees` that returns every summary as a JSON array.
- Return 400 when `roll` is below 1.

> warn: Common mistake: returning the entity directly from the endpoint. Every column, including private ones added later, leaks to the client. Map to a DTO.

> tip: Viva tip: if asked "how do you version an API response?", say you change the DTO (or add `/v2`) while the entity and database stay free to evolve.

?? JSON amount for Anita? | 4500 | 45000* | 30000 | Hostel 30000 plus tuition 15000.
?? JsonSerializer.Serialize does? | Parses JSON | Turns an object into a JSON string* | Runs SQL | It is in System.Text.Json, built into .NET.
?? Why is ParentPhone missing from the response? | JSON cannot hold text | The endpoint returns a DTO without it* | It is null | Only FeeSummary fields are serialised.

Q: DTO vs entity?
A: An entity mirrors the database table and may hold private or internal fields. A DTO is shaped for one API response or request, so it exposes only what the client needs and lets the database and the API change independently.
T: Projects
