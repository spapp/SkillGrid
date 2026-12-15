---
id: dn-async
title: async and await
level: 2
minutes: 10
module: Part 3: OOP and web
---
A web server handles hundreds of requests at once. If each request blocks a thread while it waits for the database, the server runs out of threads and slows down. `async` and `await` let a thread do other work while it waits.

**async Task** methods **await** slow work (database, HTTP, files) without blocking threads. In ASP.NET Core, actions that do I/O should use this pattern; an action that only adds two numbers can stay synchronous.

## Return types

| Method returns | Write | Caller gets |
|---|---|---|
| Nothing | `async Task` | Something to `await` |
| A value | `async Task<int>` | The `int` after `await` |
| Event handler only | `async void` | Nothing to await (avoid elsewhere) |

## First example

```csharp
internal static class Program
{
    static async Task<int> DelayDouble(int x)
    {
        await Task.Delay(10);
        return x * 2;
    }

    static async Task Main()
    {
        var n = await DelayDouble(21);
        Console.WriteLine(n);
    }
}
```

```output
42
```

`Task.Delay` stands in for a network wait here; real code awaits `HttpClient`, EF Core or file calls.

## Running work in parallel

```csharp
using System.Diagnostics;

internal static class Program
{
    static async Task<int> FetchMarks(string subject, int ms, int marks)
    {
        await Task.Delay(ms);
        return marks;
    }

    static async Task Main()
    {
        var sw = Stopwatch.StartNew();
        Task<int> maths = FetchMarks("Maths", 300, 82);
        Task<int> physics = FetchMarks("Physics", 300, 74);
        int[] both = await Task.WhenAll(maths, physics);
        sw.Stop();

        Console.WriteLine($"Total: {both.Sum()}");
        Console.WriteLine($"Finished in under 550 ms: {sw.ElapsedMilliseconds < 550}");
    }
}
```

```output
Total: 156
Finished in under 550 ms: True
```

What happens, step by step:

1. Calling `FetchMarks` starts the work and returns a `Task` straight away.
2. Both tasks wait at the same time, not one after the other.
3. `Task.WhenAll` finishes when both are done, so the total time is about 300 ms, not 600 ms.
4. Awaiting the first call before even starting the second would take about 600 ms.

## What await really does

At `await`, if the task is not finished, the method returns to its caller and the thread is free. When the task completes, the rest of the method continues (often on a different thread pool thread in ASP.NET Core).

> warn: Common mistake: calling `.Result` or `.Wait()` on a task. In ASP.NET Core this blocks a thread pool thread and can starve the thread pool under load; in classic ASP.NET and UI apps it can even deadlock. Use `await` all the way up.

> tip: Exam tip: name async methods with an `Async` suffix (`GetFeesAsync`). It is the .NET convention and tells the caller to await.

?? Result after await DelayDouble(21)? | 21 | 42* | 10 | It doubles the value after the delay.
?? An async method that returns a value has type? | void | Task<T>* | int | The caller awaits it to get the value.
?? Two 300 ms tasks awaited with Task.WhenAll take about? | 600 ms | 300 ms* | 0 ms | They wait at the same time.

Q: What is ConfigureAwait(false)?
A: It tells await not to resume on the captured synchronization context. Library code uses it to avoid deadlocks in UI or classic ASP.NET apps. ASP.NET Core has no synchronization context, so it matters much less in app code there.
T: Async
