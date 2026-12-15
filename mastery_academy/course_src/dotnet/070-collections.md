---
id: dn-collections
title: List, Dictionary and foreach
level: 1
minutes: 9
module: Part 2: C# language
---
A class of 60 students, the canteen menu with prices, a set of roll numbers who paid the fee: real programs work with groups of values. Choosing the right collection decides whether a lookup is instant or slow.

## Collections you will use most

| Type | Shape | Lookup by | Example |
|---|---|---|---|
| `T[]` (array) | Fixed size | Index | `int[] marks = new int[5];` |
| `List<T>` | Growable array | Index | Fees added one by one |
| `Dictionary<K,V>` | Key → value | Key (fast) | Item name → price |
| `HashSet<T>` | Unique items | Contains (fast) | Roll numbers who paid |
| `Queue<T>` | First in, first out | Front | Canteen token line |
| `Stack<T>` | Last in, first out | Top | Undo history |

`T` is a **type parameter**: `List<int>` holds ints, `List<string>` holds strings. These are **generics**, checked at compile time.

## List and foreach

```csharp
var fees = new List<int> { 12000, 1500 };
fees.Add(500);
var sum = 0;
foreach (var f in fees) sum += f;
Console.WriteLine(sum);
```

```output
14000
```

## Dictionary, TryGetValue and HashSet

```csharp
var menu = new Dictionary<string, int>
{
    ["Masala Dosa"] = 60,
    ["Tea"] = 15,
};
menu["Samosa"] = 20;

string[] order = { "Tea", "Samosa", "Tea", "Pizza" };
int bill = 0;
foreach (var item in order)
{
    if (menu.TryGetValue(item, out int price))
        bill += price;
    else
        Console.WriteLine($"{item} not on menu");
}
Console.WriteLine($"Bill: Rs {bill}");

var paid = new HashSet<int> { 101, 102 };
Console.WriteLine(paid.Add(101) ? "added" : "101 already paid");
Console.WriteLine($"Items on menu: {menu.Count}");
```

```output
Pizza not on menu
Bill: Rs 50
101 already paid
Items on menu: 3
```

Step by step:

1. `menu["Samosa"] = 20` adds a new key (or replaces the value if the key exists).
2. `TryGetValue` returns `false` for "Pizza" instead of crashing.
3. Tea + Samosa + Tea = 15 + 20 + 15 = 50.
4. `HashSet.Add` returns `false` when the value is already there.

## Why the choice matters

Finding a roll number in a `List` of 10,000 items checks items one by one. A `Dictionary` or `HashSet` uses hashing and usually finds it in one step.

> warn: Common mistake: `menu["Pizza"]` when the key is missing throws `KeyNotFoundException`. Use `TryGetValue` (or `ContainsKey`) when the key may not exist.

> tip: Exam tip: you cannot `Add` or `Remove` items of a `List` inside a `foreach` over that same list; it throws `InvalidOperationException`. Loop over a copy (`ToList()`) or use a `for` loop going backwards.

?? Sum of the fees list? | 12000 | 14000* | 500 | 12000 + 1500 + 500.
?? In `List<T>`, T is? | A type parameter* | Text | A thread | It is the generic element type.
?? Best collection for "item name to price"? | List<int> | Dictionary<string, int>* | Stack<int> | A dictionary maps a key to a value.

Q: What is IEnumerable<T> for?
A: It is the common interface for anything you can loop over with foreach. Arrays, List, Dictionary and HashSet all implement it, which is why LINQ methods like Where and Select work on all of them.
T: Collections
