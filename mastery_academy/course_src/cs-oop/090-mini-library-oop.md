---
id: oop-mini-library
title: Mini case — library classes
level: 3
minutes: 12
module: Part 4: Case and practice
---
"Design the classes for a library management system" is one of the most common OOP case questions in exams and interviews. This mini case turns the library you may have modelled in the DBMS course into classes, relationships and working code.

## Class diagram (table)

| Class | Key fields | Methods |
|---|---|---|
| Member | id, name, maxBooks | borrow(), returnBook() |
| Book | isbn, title | — |
| BookCopy | copyId, available | lend(), giveBack() |
| Loan | copy, member, days | fine() |

## Collaborations

| From | To | Relationship |
|---|---|---|
| BookCopy | Book | Each copy is of one book (association) |
| Loan | BookCopy | Uses one copy |
| Member | Loan | Has many loans |
| Library | BookCopy | Owns its copies (composition) |

## Version 1: the core rule

```cpp
#include <iostream>
#include <string>
#include <utility>
class BookCopy {
  bool available{true};
public:
  bool lend() {
    if (!available) return false;
    available = false;
    return true;
  }
};
class Member {
  std::string name;
public:
  explicit Member(std::string n) : name(std::move(n)) {}
  bool borrow(BookCopy& c) {
    return c.lend();
  }
};
int main() {
  Member m("Anita");
  BookCopy c;
  std::cout << (m.borrow(c) ? "issued" : "busy") << "\n";
  std::cout << (m.borrow(c) ? "issued" : "busy") << "\n";
  return 0;
}
```

```output
issued
busy
```

## Version 2: loans, limits and fines

```cpp
#include <iostream>
#include <string>
#include <utility>
#include <vector>

class BookCopy {
  std::string title;
  bool available{true};
public:
  explicit BookCopy(std::string t) : title(std::move(t)) {}
  bool lend() { if (!available) return false; available = false; return true; }
  void giveBack() { available = true; }
  const std::string& name() const { return title; }
};

class Loan {
  BookCopy* copy;
  int days;
public:
  Loan(BookCopy* c, int d) : copy(c), days(d) {}
  int fine() const { return days > 14 ? (days - 14) * 2 : 0; }
  BookCopy* item() const { return copy; }
};

class Member {
  std::string name;
  std::size_t maxBooks;
  std::vector<Loan> loans;
public:
  Member(std::string n, std::size_t max) : name(std::move(n)), maxBooks(max) {}
  bool borrow(BookCopy& c, int daysKept) {
    if (loans.size() == maxBooks || !c.lend()) return false;
    loans.emplace_back(&c, daysKept);
    return true;
  }
  int returnAll() {
    int total = 0;
    for (const Loan& l : loans) {
      total += l.fine();
      l.item()->giveBack();
    }
    loans.clear();
    return total;
  }
};

int main() {
  BookCopy dbms("DBMS Concepts"), os("Operating Systems"), cn("Computer Networks");
  Member ravi("Ravi", 2);
  std::cout << "DBMS: " << (ravi.borrow(dbms, 10) ? "issued" : "refused") << "\n";
  std::cout << "OS: " << (ravi.borrow(os, 20) ? "issued" : "refused") << "\n";
  std::cout << "CN: " << (ravi.borrow(cn, 5) ? "issued" : "refused") << "\n";
  std::cout << "fine on return: Rs " << ravi.returnAll() << "\n";
  std::cout << "OS: " << (ravi.borrow(os, 3) ? "issued again" : "refused") << "\n";
  return 0;
}
```

```output
DBMS: issued
OS: issued
CN: refused
fine on return: Rs 12
OS: issued again
```

Step by step:

1. Ravi's limit is 2, so the third request (CN) is refused even though the copy is free.
2. OS was kept 20 days: (20 − 14) × Rs 2 = Rs 12. DBMS (10 days) has no fine.
3. `returnAll` gives the copies back, so OS can be issued again.
4. Each rule lives in the class that owns the data: availability in `BookCopy`, fine in `Loan`, limit in `Member`.

> warn: Common mistake: putting every rule inside one `Library` class with arrays of strings. It works for the demo and becomes impossible to change. Give each rule to the class that holds the data it needs.

> note: A full system would store loans in a database and pass dates instead of day counts. The class diagram stays the same; only persistence is added.

?? Second borrow of the same copy fails because? | The member is blocked | The copy is not available* | No SQL | lend() guards the copy's state.
?? Loan as a separate class stores? | Only the ISBN | The issue record: which copy, for how long* | A CPU id | It is a historical fact with its own rule (the fine).
?? Why was CN refused? | The copy was busy | Ravi already had his limit of 2 books* | CN does not exist | Member enforces maxBooks.

Q: How does this case link to the ER diagram from the DBMS course?
A: Entities such as Member, Book, Copy and Loan become classes; their attributes become fields; one-to-many relationships become collections (a Member has many Loans) in code and foreign keys in tables. It is the same model in two notations.
T: Mini case
