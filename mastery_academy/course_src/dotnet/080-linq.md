---
id: dn-linq
title: LINQ basics
level: 1
minutes: 10
module: Part 2: C# language
---
"Count students who passed", "list toppers in order", "average marks per section": these are one-line answers in C# with **LINQ** (Language Integrated Query). Interviewers love it because it shows you can think in data, not just loops.

## The core operators

| Operator | Does | SQL cousin |
|---|---|---|
| `Where(x => ...)` | Keep matching items | `WHERE` |
| `Select(x => ...)` | Transform each item | `SELECT` columns |
| `OrderBy` / `OrderByDescending` | Sort | `ORDER BY` |
| `Count`, `Sum`, `Average`, `Max` | Aggregate | `COUNT`, `SUM`, `AVG` |
| `First` / `FirstOrDefault` | One item | `LIMIT 1` |
| `GroupBy` | Buckets by key | `GROUP BY` |
| `Take(n)` | First n items | `LIMIT n` |

`m => m >= 35` is a **lambda**: a small unnamed function. Here it takes a mark and returns `true` or `false`.

## Count the passes

```csharp
var marks = new[] { 40, 28, 72 };
var pass = marks.Where(m => m >= 35).Count();
Console.WriteLine(pass);
```

```output
2
```

## A small marks report

```csharp
var students = new[]
{
    new { Name = "Anita", Section = "A", Marks = 88 },
    new { Name = "Ravi", Section = "B", Marks = 31 },
    new { Name = "Meera", Section = "A", Marks = 74 },
    new { Name = "Karan", Section = "B", Marks = 91 },
};

var toppers = students
    .Where(s => s.Marks >= 35)
    .OrderByDescending(s => s.Marks)
    .Take(2)
    .Select(s => s.Name);
Console.WriteLine("Top 2: " + string.Join(", ", toppers));

foreach (var g in students.GroupBy(s => s.Section).OrderBy(g => g.Key))
    Console.WriteLine($"Section {g.Key}: avg {g.Average(s => s.Marks)}");

var query = from s in students
            where s.Marks < 35
            select s.Name;
Console.WriteLine("Needs support: " + string.Join(", ", query));
```

```output
Top 2: Karan, Anita
Section A: avg 81
Section B: avg 61
Needs support: Ravi
```

Section A: (88 + 74) / 2 = 81. Section B: (31 + 91) / 2 = 61. The last query uses **query syntax** (`from ... where ... select`), which compiles to the same `Where`/`Select` calls.

## Deferred execution, step by step

1. `students.Where(...)` builds a recipe; nothing is filtered yet.
2. Enumerating (`foreach`, `string.Join`, `ToList()`, `Count()`) runs the recipe.
3. If you enumerate twice, it runs twice. Call `ToList()` once if you will reuse the result.

> warn: Common mistake: `First()` on an empty result throws `InvalidOperationException`. Use `FirstOrDefault()` and check for `null` (or the default value) when nothing may match.

> note: With EF Core, the same LINQ on a `DbSet` is translated into SQL and runs in the database, so only matching rows come back.

?? Pass count for 40, 28, 72? | 3 | 2* | 1 | 40 and 72 are at least 35.
?? Where does? | Sorts | Filters* | Maps | It keeps the elements that match the lambda.
?? When does a LINQ query on a list actually run? | When it is declared | When it is enumerated* | Never | Building the query is deferred until foreach, ToList or an aggregate.

Q: Deferred execution in LINQ?
A: A query like Where or Select only describes the work. It runs when you enumerate it with foreach, ToList, Count and similar. Re-enumerating runs it again, so materialise with ToList when you need the result more than once.
T: LINQ
