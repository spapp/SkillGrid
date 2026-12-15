---
id: dn-interfaces
title: Interfaces and dependency hints
level: 2
minutes: 9
module: Part 3: OOP and web
---
ASP.NET Core is built around interfaces: you ask for an `ILogger`, an `IConfiguration`, your own `IFeeCalc`, and the framework hands you an object. Understanding interfaces now makes dependency injection (two lessons ahead) easy.

## What an interface is

An **interface** is a contract: a list of members a class promises to provide. Classes **implement** it with `: IName`.

| | Interface | Abstract class |
|---|---|---|
| How many per class | Many | One |
| Instance fields | Not allowed | Allowed |
| Constructors | No | Yes |
| Method bodies | Allowed as default implementations (C# 8+) | Allowed |
| Typical use | Capability or service contract | Shared base with common state |

Since C# 8, an interface method may have a **default implementation**. Classes that do not provide their own version get the default.

## Programming to an interface

```csharp
interface IFeeCalc { int Total(int baseFee); }
class StandardFee : IFeeCalc { public int Total(int b) => b + 500; }

internal static class Program
{
    static void Main()
    {
        IFeeCalc calc = new StandardFee();
        Console.WriteLine(calc.Total(12000));
    }
}
```

```output
12500
```

## Swapping implementations and a default method

```csharp
interface IFeeCalc
{
    int Total(int baseFee);
    string Receipt(int baseFee) => $"Pay Rs {Total(baseFee)}";
}

class StandardFee : IFeeCalc
{
    public int Total(int b) => b + 500;
}

class ScholarshipFee : IFeeCalc
{
    public int Total(int b) => b / 2;
    public string Receipt(int b) => $"Scholarship! Pay Rs {Total(b)}";
}

class FeeDesk
{
    private readonly IFeeCalc _calc;
    public FeeDesk(IFeeCalc calc) => _calc = calc;
    public string Serve(int baseFee) => _calc.Receipt(baseFee);
}

internal static class Program
{
    static void Main()
    {
        Console.WriteLine(new FeeDesk(new StandardFee()).Serve(12000));
        Console.WriteLine(new FeeDesk(new ScholarshipFee()).Serve(12000));
        IFeeCalc[] all = { new StandardFee(), new ScholarshipFee() };
        Console.WriteLine(all.Sum(c => c.Total(10000)));
    }
}
```

```output
Pay Rs 12500
Scholarship! Pay Rs 6000
15500
```

Step by step:

1. `FeeDesk` only knows `IFeeCalc`. It never mentions `StandardFee`.
2. `StandardFee` does not write `Receipt`, so it gets the default body.
3. `ScholarshipFee` provides its own `Receipt`, which is used instead.
4. 10000 + 500 = 10500 and 10000 / 2 = 5000, so the sum is 15500.

Because `FeeDesk` depends on the interface, a test can pass in a fake calculator with fixed numbers.

> warn: Common mistake: calling a default interface method through the class type. `new StandardFee().Receipt(100)` does not compile, because the default body belongs to the interface. Call it through an `IFeeCalc` variable.

> tip: Viva tip: name interfaces with a capital `I` (`IFeeCalc`, `IExport`). It is the .NET convention and examiners notice it.

?? Output of calc.Total(12000)? | 12000 | 12500* | 500 | Base fee plus the 500 lab fee.
?? Since C# 8, an interface can contain? | Instance fields | Default method implementations* | Constructors | Default bodies are allowed; fields and constructors are not.
?? How many interfaces can one class implement? | Only one | Many* | None | Single base class, multiple interfaces.

Q: Why register an interface, not a class, with dependency injection?
A: Consumers depend on the abstraction only, so the container can inject any implementation: the real one in production and a fake one in tests. Changing the implementation then needs only one line in Program.cs.
T: OOP
