---
id: dn-testing
title: Unit tests with xUnit
level: 3
minutes: 10
module: Part 4: Production topics
---
"How did you test your project?" is asked in every final-year review. "I clicked around" loses marks. A few automated unit tests on your fee or grade logic show the examiner the code is correct today and stays correct after the next change.

## Kinds of tests

| Kind | Tests | Speed | .NET tool |
|---|---|---|---|
| Unit | One class or method, no database or network | Milliseconds | xUnit, NUnit, MSTest |
| Integration | Several parts together, e.g. HTTP + routing | Seconds | `WebApplicationFactory` |
| End-to-end | The whole app through a browser | Slowest | Browser automation tools |

## A real xUnit test project

Create it with `dotnet new xunit -o FeeApp.Tests`, then `dotnet add FeeApp.Tests reference FeeApp`, and run `dotnet test`. The template downloads the xUnit NuGet packages, so this code is not run by our offline checker.

```csharp
// nocheck — needs the xUnit NuGet packages from `dotnet new xunit`, not available offline
using Xunit;

public class FeeCalculatorTests
{
    [Fact]
    public void LateFine_IsFiftyPerDay()
    {
        var calc = new FeeCalculator();
        Assert.Equal(45200, calc.WithLateFine(45000, days: 4));
    }

    [Theory]
    [InlineData(92, "A+")]
    [InlineData(75, "A")]
    [InlineData(34, "F")]
    public void Grade_MatchesBand(int marks, string expected)
    {
        Assert.Equal(expected, FeeCalculator.Grade(marks));
    }

    [Fact]
    public void NegativeDays_Throw()
    {
        var calc = new FeeCalculator();
        Assert.Throws<ArgumentOutOfRangeException>(() => calc.WithLateFine(45000, -1));
    }
}
```

`[Fact]` is one test with no inputs. `[Theory]` with `[InlineData]` runs the same test once per data row, so the code above is 5 tests.

## The same checks you can run now

Below, the class under test and a tiny `Check` helper stand in for xUnit's `Assert`. The logic being tested is identical.

```csharp
int failures = 0;
void Check(string name, bool ok)
{
    Console.WriteLine($"{(ok ? "PASS" : "FAIL")} {name}");
    if (!ok) failures++;
}

var calc = new FeeCalculator();
Check("late fine 4 days", calc.WithLateFine(45000, 4) == 45200);
foreach (var (marks, grade) in new[] { (92, "A+"), (75, "A"), (34, "F") })
    Check($"grade {marks}", FeeCalculator.Grade(marks) == grade);

bool threw = false;
try { calc.WithLateFine(45000, -1); }
catch (ArgumentOutOfRangeException) { threw = true; }
Check("negative days throw", threw);

Console.WriteLine(failures == 0 ? "All tests passed" : $"{failures} failed");

public class FeeCalculator
{
    public int WithLateFine(int fee, int days) =>
        days < 0 ? throw new ArgumentOutOfRangeException(nameof(days)) : fee + days * 50;

    public static string Grade(int marks) => marks switch
    {
        >= 90 => "A+",
        >= 75 => "A",
        >= 35 => "B",
        _ => "F",
    };
}
```

```output
PASS late fine 4 days
PASS grade 92
PASS grade 75
PASS grade 34
PASS negative days throw
All tests passed
```

## Writing a good test, step by step

1. **Arrange**: create the object and inputs.
2. **Act**: call the one method you are testing.
3. **Assert**: compare with the expected value you worked out by hand (45000 + 4 × 50 = 45200).
4. Name the test after the rule, so a failure tells you what broke.

> warn: Common mistake: tests that need the real database or today's date. They pass on your laptop and fail elsewhere. Keep logic in plain classes and pass the date or data in as parameters.

> tip: Viva tip: mention one edge case you tested (negative days, marks exactly 35). Examiners look for boundary values, not just the happy path.

?? What does the sample print last? | 1 failed | All tests passed* | 45200 | Every check passed.
?? `dotnet test` runs? | Only the build | The test projects and their tests* | Docker containers | It discovers [Fact] and [Theory] methods.
?? A [Theory] with three [InlineData] rows runs how many times? | Once | Three times* | Never | Once per data row.

Q: How do you write an integration test for an API?
A: Use WebApplicationFactory<Program> from the Microsoft.AspNetCore.Mvc.Testing package. It starts the app in memory and gives an HttpClient, so the test can call endpoints and assert on status codes and JSON. It is slower and broader than a unit test.
T: Testing
