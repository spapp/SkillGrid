---
id: dn-efcore
title: EF Core — data in code
level: 2
minutes: 11
module: Part 3: OOP and web
---
Most mini projects need a database: students, marks, fee payments. **Entity Framework Core** (EF Core) lets you work with tables as C# classes and write queries in LINQ, so you do not hand-write SQL strings for every insert and select.

## Key pieces

| Piece | What it is | Student example |
|---|---|---|
| Entity | A plain class mapped to a table | `Student` → `Students` table |
| `DbContext` | A session with the database; tracks changes | `CollegeDb` |
| `DbSet<T>` | A table you can query and add to | `db.Students` |
| Provider | Package that talks to one database engine | SQLite, SQL Server, PostgreSQL |
| Migration | Versioned schema change | "Add Phone column" |

Switching databases is not only a new connection string. You install a **different provider package** and change the call, for example `UseSqlite(...)` to `UseSqlServer(...)`, **plus** that database's connection string. Then you create migrations for the new engine.

## The real EF Core code

This needs the `Microsoft.EntityFrameworkCore.Sqlite` NuGet package (`dotnet add package Microsoft.EntityFrameworkCore.Sqlite --version 8.0.*`; on .NET 10 you can omit `--version`), so it is not run by our offline checker. On your machine with the package installed it prints the two lines shown in the comment at the end.

```csharp
// nocheck — needs the EF Core SQLite NuGet package, not available offline
using Microsoft.EntityFrameworkCore;

using var db = new CollegeDb();
db.Database.EnsureCreated();

db.Students.Add(new Student { Roll = 101, Name = "Anita", Score = 78 });
db.Students.Add(new Student { Roll = 102, Name = "Ravi", Score = 31 });
db.SaveChanges();

var passed = db.Students.Where(s => s.Score >= 35).OrderBy(s => s.Roll).ToList();
foreach (var s in passed)
    Console.WriteLine($"{s.Roll} {s.Name} {s.Score}");
Console.WriteLine($"Rows: {db.Students.Count()}");
// Output on a fresh college.db:
// 101 Anita 78
// Rows: 2

class Student
{
    public int Id { get; set; }
    public int Roll { get; set; }
    public string Name { get; set; } = "";
    public int Score { get; set; }
}

class CollegeDb : DbContext
{
    public DbSet<Student> Students => Set<Student>();
    protected override void OnConfiguring(DbContextOptionsBuilder options)
        => options.UseSqlite("Data Source=college.db");
}
```

What happens, step by step:

1. `Add` only marks the objects as **Added** in the change tracker. No SQL yet.
2. `SaveChanges` sends one `INSERT` per new row inside a transaction.
3. The `Where` and `OrderBy` on `db.Students` are translated to SQL (`WHERE Score >= 35 ORDER BY Roll`) and run in the database.
4. `Id` is the primary key by convention and is filled in automatically.

## The same idea you can run now

LINQ over an in-memory list uses the same query shape, minus the database:

```csharp
var rows = new List<MarkRow>
{
    new() { Roll = 101, Name = "Anita", Score = 78 },
    new() { Roll = 102, Name = "Ravi", Score = 31 },
};
var passed = rows.Where(s => s.Score >= 35).OrderBy(s => s.Roll).ToList();
foreach (var s in passed)
    Console.WriteLine($"{s.Roll} {s.Name} {s.Score}");
Console.WriteLine($"Rows: {rows.Count}");

class MarkRow
{
    public int Roll { get; set; }
    public string Name { get; set; } = "";
    public int Score { get; set; }
}
```

```output
101 Anita 78
Rows: 2
```

In a web app you register the context with `builder.Services.AddDbContext<CollegeDb>(...)`, which makes it **scoped**: one per request.

> warn: Common mistake: changing tables by hand in the production database. Use migrations (`dotnet ef migrations add AddPhone`, then `dotnet ef database update`) so every machine gets the same schema history.

> tip: Exam tip: call `ToList()` (or `Count()`, `First()`) to run the query. Without it you only hold a query, and calling `.ToList()` too early on a whole table pulls every row into memory.

?? Score printed for roll 101? | 101 | 78* | 0 | The lookup returns Anita's score.
?? DbContext role? | CSS styling | A database session that tracks entities* | A router | It tracks changes and runs SQL.
?? Moving from SQLite to SQL Server needs? | Only a new connection string | A different provider (UseSqlServer) plus its connection string* | Nothing at all | Each database engine has its own provider package.

Q: What is LINQ to Entities?
A: LINQ written against a DbSet is translated by EF Core into SQL and executed in the database, so filtering and sorting happen on the server and only matching rows come back. LINQ to Objects, by contrast, runs in memory on lists.
T: Data
