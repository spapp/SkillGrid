---
id: cpp-fstream
title: File streams
level: 3
minutes: 10
module: Part 5: Modern C++
---
Record-keeping lab programs (student records, library books, hostel fees) must save data to a file and read it back after the program restarts. Examiners also check that you handle "file not found" instead of printing garbage.

C++ file streams work like `cin` and `cout`, so you already know the syntax.

| Class | Header | Purpose |
|---|---|---|
| `std::ofstream` | fstream | Write to a file (`<<`) |
| `std::ifstream` | fstream | Read from a file (`>>`, `getline`) |
| `std::fstream` | fstream | Read and write |

| Open mode | Effect |
|---|---|
| default for ofstream | Create or truncate (empty) the file |
| `std::ios::app` | Append at the end |
| `std::ios::binary` | No newline translation |

## Write, then read with checks

The checker runs samples from a working folder it does not control, so the sample writes to the system temp folder.

```cpp
#include <filesystem>
#include <fstream>
#include <iostream>

int main() {
  const auto path = std::filesystem::temp_directory_path() / "score.txt";
  {
    std::ofstream out(path);
    if (!out) {
      std::cout << "Cannot create file\n";
      return 1;
    }
    out << 88;
  }
  std::ifstream in(path);
  if (!in) {
    std::cout << "Cannot open file\n";
    return 1;
  }
  int s = 0;
  if (!(in >> s)) {
    std::cout << "File did not contain a number\n";
    return 1;
  }
  std::cout << "Read " << s << "\n";
  in.close();
  std::filesystem::remove(path);
  return 0;
}
```

```output
Read 88
```

The inner `{ }` block closes `out` before reading, so the data is flushed to disk.

## Lines, append and a missing file

```cpp
#include <filesystem>
#include <fstream>
#include <iostream>
#include <string>

int main() {
  const auto dir = std::filesystem::temp_directory_path();
  const auto path = dir / "hostel_fees.txt";
  {
    std::ofstream out(path);
    out << "Anita 18000\n";
  }
  {
    std::ofstream out(path, std::ios::app);
    out << "Ravi 21500\n";
  }
  std::ifstream in(path);
  std::string name;
  int fee = 0, total = 0;
  while (in >> name >> fee) {
    std::cout << name << " pays " << fee << "\n";
    total += fee;
  }
  std::cout << "Total " << total << "\n";

  std::ifstream missing(dir / "no_such_file_123.txt");
  if (!missing) std::cout << "Missing file detected\n";
  std::filesystem::remove(path);
  return 0;
}
```

```output
Anita pays 18000
Ravi pays 21500
Total 39500
Missing file detected
```

`while (in >> name >> fee)` stops cleanly at end of file, because the stream turns false when a read fails.

> warn: Never assume `open` worked. Check `if (!in)` right after opening and check every read; an unchecked failed read leaves your variable unchanged and the program prints a wrong value silently.

> tip: Do not loop with `while (!in.eof())` — it runs one extra time after the last record. Loop on the read itself, as in the second sample.

?? Printed after read? | 88* | 0 | File | The program wrote 88 and read it back.
?? ofstream << is used to? | Read | Write to the file* | Append only | Same syntax as cout.
?? if (!in) right after opening checks? | File is empty | File opened successfully or not* | End of file | A stream converts to false when it is in a failed state.

Q: What does the ios::app mode do?
A: It opens the file for writing at the end, so existing content is kept — useful for log files and adding new records without truncating old ones.
T: Files
