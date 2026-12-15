---
id: cpp-string
title: std::string in depth
level: 2
minutes: 10
module: Part 4: STL containers
---
Names, roll numbers like "21BCA045" and email IDs are all text. In C you fought with `strcpy`, buffer sizes and missing `'\0'`. `std::string` manages its own memory, so string questions in coding rounds become short and safe.

**string** supports `+`, `size()`, `substr`, `find` and comparison with `==` and `<`.

| Operation | Example | Result |
|---|---|---|
| Join | `a + " " + b` | New string |
| Length | `s.size()` | Number of chars |
| Part | `s.substr(pos, len)` | Copy of a slice |
| Search | `s.find("BCA")` | Index, or `std::string::npos` |
| Compare | `a == b`, `a < b` | Dictionary order |
| Character | `s[i]` | One `char` |

## Joining and length

```cpp
#include <iostream>
#include <string>

int main() {
  std::string college = "Riverside";
  std::string dept = "BCA";
  std::string tag = college + " " + dept;
  std::cout << tag << " len=" << tag.size() << "\n";
  return 0;
}
```

```output
Riverside BCA len=13
```

9 letters + 1 space + 3 letters = 13.

## Decoding a roll number

```cpp
#include <cctype>
#include <iostream>
#include <string>

int main() {
  std::string roll = "21BCA045";
  std::string year = roll.substr(0, 2);
  std::string course = roll.substr(2, 3);
  int serial = std::stoi(roll.substr(5));
  std::cout << "Year 20" << year << ", course " << course
            << ", serial " << serial << "\n";

  std::size_t pos = roll.find("BCA");
  if (pos != std::string::npos) std::cout << "BCA found at " << pos << "\n";

  std::string name = "anita rao";
  name[0] = static_cast<char>(std::toupper(name[0]));
  std::cout << name << "\n";
  std::cout << (std::string("Arjun") < "Anita" ? "Arjun first" : "Anita first") << "\n";
  return 0;
}
```

```output
Year 2021, course BCA, serial 45
BCA found at 2
Anita rao
Anita first
```

- `substr(5)` with no length takes everything to the end: `"045"`, and `stoi` turns it into the number 45.
- Comparison is letter by letter: `'n'` comes before `'r'`, so "Anita" is smaller.

> warn: `find` returns `std::string::npos` (a huge unsigned value), not -1, when nothing is found. Always compare with `npos` before using the position.

> tip: `getline(std::cin, s)` reads a full line including spaces, which you need for full names like "Anita Rao".

?? Printed length? | 9 | 13* | 15 | Includes the space between the words.
?? string + is used for? | Bitwise | Concatenation* | Compare | The operator is overloaded to join strings.
?? roll.substr(2, 3) on "21BCA045" gives? | 21B | BCA* | 045 | Start at index 2, take 3 characters.

Q: When do you use c_str()?
A: It returns a const char pointer for C APIs like printf or fopen. The pointer becomes invalid if the string is modified or destroyed, so use it immediately and prefer C++ APIs where possible.
T: STL
