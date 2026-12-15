---
id: dn-hello
title: Hello World and project layout
level: 1
minutes: 8
module: Part 1: Start here
---
In a lab exam you are often handed an empty folder and asked to "create and run a project". Knowing what each file does saves you from panicking when the build fails.

## What `dotnet new console` creates

| File / folder | Purpose |
|---|---|
| `Program.cs` | Your code |
| `Demo.csproj` | Project file: target framework, packages, settings |
| `obj/` | Temporary build files (do not edit, do not submit) |
| `bin/` | Compiled output after `dotnet build` |

A typical `.csproj` for this course looks like this:

```xml
<Project Sdk="Microsoft.NET.Sdk">
  <PropertyGroup>
    <OutputType>Exe</OutputType>
    <TargetFramework>net8.0</TargetFramework>
    <ImplicitUsings>enable</ImplicitUsings>
    <Nullable>enable</Nullable>
  </PropertyGroup>
</Project>
```

`ImplicitUsings` adds common namespaces (`System`, `System.Linq`, `System.Collections.Generic` and more) to every file, so `Console` works without writing `using System;`.

## Hello World

```csharp
Console.WriteLine("Hello from C#");
Console.Write("Roll: ");
Console.WriteLine(101);
```

```output
Hello from C#
Roll: 101
```

`WriteLine` prints and moves to a new line. `Write` prints and stays on the same line.

## What `dotnet run` does, step by step

1. Restores packages listed in the `.csproj` (none yet).
2. Compiles C# into **IL** (intermediate language) inside a `.dll` in `bin/`.
3. Starts the runtime, which **JIT-compiles** the IL to machine code and runs it.

## The classic form with Main

Older textbooks write the full class. It still works and prints the same thing:

```csharp
namespace Demo;

internal static class Program
{
    static void Main(string[] args)
    {
        string college = args.Length > 0 ? args[0] : "Greenfield";
        Console.WriteLine("Hello from Main");
        Console.WriteLine($"College: {college}");
    }
}
```

```output
Hello from Main
College: Greenfield
```

`args` holds command-line arguments as strings. With no name given, the program uses "Greenfield"; `dotnet run -- Sunrise` prints `College: Sunrise`.

> warn: Common mistake: zipping `bin/` and `obj/` with your assignment. They are huge and rebuilt anyway. Submit `Program.cs` and the `.csproj`.

> note: Viva note: C# compiles to IL, not directly to machine code. The JIT compiler turns IL into native code at run time.

?? WriteLine prints? | To a file | To standard output, then a new line* | To SQL | Console output for the terminal.
?? Which file sets the target framework? | Program.cs | The .csproj file* | bin/Demo.dll | TargetFramework lives in the project file.
?? What does `dotnet run -- 2024` put in args? | Nothing | The string "2024"* | The number 2024 as int | Arguments after -- reach Main as strings.

Q: What is a .csproj file?
A: An MSBuild project file that lists the target framework, NuGet package references and build options. It is similar to package.json in Node or pom.xml in Java.
T: Basics
