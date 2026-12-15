---
id: dn-methods
title: Methods and parameters
level: 1
minutes: 9
module: Part 2: C# language
---
When your lab program grows past 40 lines, the examiner wants to see methods: one job per method, a clear name, and parameters instead of copy-pasted code. Viva questions on `ref` and `out` are also very common.

## Parameter kinds

| Kind | Syntax | What happens |
|---|---|---|
| Value (default) | `int price` | Method gets a copy |
| Optional | `int rate = 5` | Caller may skip it |
| Named argument | `Gst(1000, rate: 18)` | Caller names the parameter |
| `ref` | `ref int x` | Method works on the caller's variable; must be assigned before the call |
| `out` | `out int x` | Method must assign it before returning |
| `params` | `params int[] marks` | Caller passes any number of values |

## Default parameters and expression bodies

```csharp
internal static class Program
{
    static int Gst(int price, int rate = 5) => price * rate / 100;

    static void Main()
    {
        Console.WriteLine($"{Gst(1000)} {Gst(1000, 18)} {Gst(rate: 12, price: 500)}");
    }
}
```

```output
50 180 60
```

`=>` makes a one-line **expression-bodied** method. `static` means you call it on the type, not on an object.

## ref, out and params

```csharp
internal static class Program
{
    static void AddBonus(ref int marks) => marks += 5;

    static bool TryParseRoll(string text, out int roll)
    {
        return int.TryParse(text, out roll) && roll > 0;
    }

    static int Total(params int[] marks)
    {
        int sum = 0;
        foreach (int m in marks) sum += m;
        return sum;
    }

    static void Main()
    {
        int maths = 70;
        AddBonus(ref maths);
        Console.WriteLine($"After bonus: {maths}");

        Console.WriteLine(TryParseRoll("101", out int r) ? $"Roll {r}" : "Bad roll");
        Console.WriteLine(TryParseRoll("abc", out _) ? "ok" : "Bad roll");

        Console.WriteLine($"Total: {Total(70, 65, 88)}");
    }
}
```

```output
After bonus: 75
Roll 101
Bad roll
Total: 223
```

How it works:

1. `AddBonus(ref maths)` changes `maths` itself, so 70 becomes 75.
2. `TryParseRoll` returns `bool` for success and hands the number back through `out`. This "Try" pattern is everywhere in .NET (`int.TryParse`, `Dictionary.TryGetValue`).
3. `out _` discards a value you do not need.
4. `params` lets you call `Total(70, 65, 88)` without building an array yourself.

## Overloading

Two methods may share a name if their parameter lists differ: `Area(int side)` and `Area(int l, int w)`. The compiler picks one by the arguments.

> warn: Common mistake: forgetting `ref` at the call site. `AddBonus(maths)` does not compile when the parameter is `ref int`; C# makes you write `ref` on both sides so the change is visible.

> note: Viva note: a return type alone cannot overload methods. `int Fee()` and `double Fee()` together is a compile error.

?? First Gst value? | 180 | 50* | 5 | The default rate is 5 percent of 1000.
?? static method means? | Cannot run | Called on the type, without an object* | Abstract only | It belongs to the type, not an instance.
?? Which parameter must the method assign before returning? | ref | out* | params | out exists to send a value back.

Q: out vs ref parameters?
A: Both pass the caller's variable by reference. ref requires the variable to be assigned before the call and the method may read it; out does not need an initial value but the method must assign it before returning.
T: Methods
