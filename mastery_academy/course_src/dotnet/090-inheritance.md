---
id: dn-inheritance
title: Inheritance and override
level: 2
minutes: 10
module: Part 3: OOP and web
---
"Explain runtime polymorphism with an example" is a standard viva question. In C# the answer needs three keywords used correctly: `virtual`, `override` and `abstract`. Getting `new` vs `override` wrong is a classic trap.

## Keywords at a glance

| Keyword | On | Meaning |
|---|---|---|
| `: Person` | class | Inherit from `Person` (one base class only) |
| `virtual` | base method | Subclasses **may** override |
| `abstract` | base method / class | Subclasses **must** override; no objects of the class |
| `override` | derived method | Replace the base version at run time |
| `base.Method()` | derived method | Call the parent's version |
| `sealed` | class / override | Stop further inheritance or overriding |
| `new` | derived method | Hide, not override (no polymorphism) |

## Virtual dispatch

```csharp
class Person { public virtual string Role() => "Guest"; }
class Student : Person { public override string Role() => "Student"; }

internal static class Program
{
    static void Main()
    {
        Person p = new Student();
        Console.WriteLine(p.Role());
    }
}
```

```output
Student
```

The variable type is `Person`, but the object is a `Student`. Because `Role` is `virtual`, the runtime calls the `Student` version.

## Abstract base, constructors and base calls

```csharp
abstract class Ticket
{
    protected Ticket(string from, string to)
    {
        From = from;
        To = to;
    }

    public string From { get; }
    public string To { get; }
    public abstract int Fare();
    public virtual string Describe() => $"{From}-{To} Rs {Fare()}";
}

class SleeperTicket : Ticket
{
    public SleeperTicket(string from, string to) : base(from, to) { }
    public override int Fare() => 450;
}

sealed class AcTicket : Ticket
{
    public AcTicket(string from, string to) : base(from, to) { }
    public override int Fare() => 1150;
    public override string Describe() => base.Describe() + " (AC, bedding included)";
}

internal static class Program
{
    static void Main()
    {
        Ticket[] tickets =
        {
            new SleeperTicket("Pune", "Nagpur"),
            new AcTicket("Pune", "Nagpur"),
        };
        int total = 0;
        foreach (Ticket t in tickets)
        {
            Console.WriteLine(t.Describe());
            total += t.Fare();
        }
        Console.WriteLine($"Total: Rs {total}");
    }
}
```

```output
Pune-Nagpur Rs 450
Pune-Nagpur Rs 1150 (AC, bedding included)
Total: Rs 1600
```

How it works:

1. `new Ticket(...)` is impossible because `Ticket` is `abstract`.
2. `: base(from, to)` passes values up to the parent constructor.
3. `AcTicket.Describe` reuses the parent text with `base.Describe()` and adds to it.
4. `sealed` on `AcTicket` means no class can inherit from it.

> warn: Common mistake: writing `new` (or nothing) instead of `override` in the child. The method then only **hides** the base one, so `Person p = new Student(); p.Role()` still calls the base version. The compiler gives warning CS0114 when you hide a virtual method without `override` or `new` (CS0108 for a non-virtual one).

> tip: Exam tip: C# allows one base class but many interfaces: `class Topper : Student, IRankable, IExportable`.

?? Printed role? | Guest | Student* | Error | Virtual dispatch uses the real object type.
?? override requires? | A virtual or abstract base method* | static | Any method | The base must allow overriding.
?? Can you write `new Ticket("A", "B")` for an abstract Ticket? | Yes | No, it is a compile error* | Only in Main | Abstract classes cannot be instantiated.

Q: What does a sealed class mean?
A: A sealed class cannot be used as a base class. You use it when a subclass would break the design or security of the class; string is a sealed class in .NET.
T: OOP
