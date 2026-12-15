---
id: dn-start-here
title: Start here — C# and .NET
level: 1
minutes: 8
module: Part 1: Start here
---
Many campus placement tests and internship projects ask for a small backend: a fee API, a marks portal, a hostel booking form. **C#** with **ASP.NET Core** is a common choice for that work, and the free tools run on Windows, Mac and Linux.

**C#** is a typed, object-oriented language. **.NET** is the platform it runs on. This course uses **C# 12** on **.NET 8**. .NET 8 was a long-term support release, but its support ended in November 2026; for new projects install the current LTS, .NET 10, which runs every sample here unchanged.

## What .NET gives you

| Part | What it is | Student example |
|---|---|---|
| SDK | Compiler + `dotnet` command-line tool | `dotnet new`, `dotnet run` |
| Runtime (CLR) | Runs compiled code, manages memory | Garbage collector frees objects |
| Base class library | Ready-made types | `List<T>`, `Console`, `HttpClient` |
| ASP.NET Core | Web framework | A `/fees` API for your college project |

## Install and first run

| Step | Command |
|---|---|
| Check SDK | `dotnet --version` (should print 8.x or later) |
| New console app | `dotnet new console -o Demo` |
| Run it | `dotnet run --project Demo` |
| New web app | `dotnet new web -o FeeApi` |

Download the SDK from the official .NET download page, then use VS Code with the C# extension or any editor you like.

## Your first program

```csharp
string college = "Greenfield College";
int seats = 60;
Console.WriteLine($"Welcome to C# at {college}");
Console.WriteLine($"Lab seats: {seats}");
```

```output
Welcome to C# at Greenfield College
Lab seats: 60
```

Notice there is no `class Program` and no `Main`. These are **top-level statements**: the compiler wraps them in a hidden `Main` for you. Most samples in this course use them.

## How this course runs

1. Part 1–2: C# language (types, loops, methods, classes, collections, LINQ).
2. Part 3: OOP, async and your first web APIs.
3. Part 4: middleware, configuration, security, testing.

Every sample with an output block was compiled and run with the .NET 8 SDK. Web samples start a real server on your machine and call it with `HttpClient`.

> warn: Common mistake: installing only the **runtime** and not the **SDK**. Without the SDK, `dotnet new` and `dotnet build` do not exist. Check with `dotnet --list-sdks`.

> tip: Viva tip: say ".NET is the platform, C# is one language on it". F# and VB.NET also run on .NET.

?? .NET is? | A web browser | A runtime plus libraries and tools for C#* | Only a database | It has the CLR, the base class library and the SDK.
?? What does `dotnet new console -o Demo` create? | A website | A console project in a Demo folder* | A database | It uses the console template.
?? Top-level statements mean? | No code runs | The compiler generates Main for you* | Only one line allowed | Program.cs can start directly with statements.

Q: C# vs Java in one line?
A: Both are typed object-oriented languages that compile to bytecode run by a managed runtime with garbage collection; C# runs on .NET and has extras like properties, LINQ and async/await built into the language.
T: Start here
