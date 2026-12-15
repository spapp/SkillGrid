---
id: dn-classes
title: Classes and properties
level: 1
minutes: 10
module: Part 2: C# language
---
Every project review asks "show me your model classes". In C#, a good class keeps fields private and exposes **properties**, so you can add validation later without changing the code that uses it.

## Building blocks of a class

| Member | Example | Purpose |
|---|---|---|
| Auto-property | `public string Name { get; set; }` | Data with a hidden backing field |
| Read-only property | `public int Roll { get; }` | Set once in the constructor |
| Init-only property | `public string Branch { get; init; }` | Set only during creation |
| Computed property | `public bool Passed => Marks >= 35;` | Calculated on each read |
| Constructor | `public Student(int roll)` | Required values at creation |
| Method | `public string Card()` | Behaviour |

## Object initializer

```csharp
class Student
{
    public string Name { get; set; } = "";
    public int Marks { get; set; }
}

internal static class Program
{
    static void Main()
    {
        var s = new Student { Name = "Ravi", Marks = 78 };
        Console.WriteLine($"{s.Name} {s.Marks}");
    }
}
```

```output
Ravi 78
```

The `{ Name = ..., Marks = ... }` part is an **object initializer**: it runs after the constructor and sets properties.

## Validation, constructor and computed property

```csharp
class HostelStudent
{
    private int _marks;

    public HostelStudent(int roll, string name)
    {
        Roll = roll;
        Name = name;
    }

    public int Roll { get; }
    public string Name { get; }

    public int Marks
    {
        get => _marks;
        set => _marks = value is >= 0 and <= 100
            ? value
            : throw new ArgumentOutOfRangeException(nameof(value));
    }

    public bool Passed => Marks >= 35;
}

internal static class Program
{
    static void Main()
    {
        var h = new HostelStudent(204, "Meera") { Marks = 81 };
        Console.WriteLine($"{h.Roll} {h.Name} passed: {h.Passed}");
        try
        {
            h.Marks = 140;
        }
        catch (ArgumentOutOfRangeException)
        {
            Console.WriteLine("Rejected 140, marks still " + h.Marks);
        }
    }
}
```

```output
204 Meera passed: True
Rejected 140, marks still 81
```

`Roll` has only `get`, so after the constructor nobody can change it. The `Marks` setter guards the 0–100 rule in one place.

## class vs struct vs record

| | `class` | `struct` | `record` |
|---|---|---|---|
| Kind | Reference type | Value type | Reference type (or `record struct`) |
| Copy `b = a` | Both point to one object | Copies all fields | Both point to one object |
| `==` compares | Reference | Fields (if you define `==`) | All property values |
| Typical use | Entities with behaviour | Small data like a point | Immutable data like a DTO |

> warn: Common mistake: making every field `public`. Anyone can then set `Marks = -5`. Use a property and validate in `set`.

> note: Viva note: a struct is a value type copied by value. It is stored inline: on the stack when it is a local variable, and inside the object or array on the heap when it is a field or element.

?? Marks printed? | Ravi | 78* | 0 | The initializer set Marks to 78.
?? `public int Marks { get; set; }` is? | A field | An auto-property* | An event | The compiler generates a hidden backing field.
?? A property with only `get` and set in the constructor is? | Writable anywhere | Read-only after construction* | A static field | No setter means it cannot be reassigned later.

Q: struct vs class?
A: A struct is a value type: assignment copies all its fields and it lives inline wherever it is stored. A class is a reference type: assignment copies only the reference, so two variables share one object. Use class for most entities and struct for small, immutable values.
T: OOP
