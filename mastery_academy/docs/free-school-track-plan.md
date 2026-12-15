# Free school and college track (plan, not built)

Owner's request, 10 Dec 2026: the app targets school and college students. Later, add these courses, totally free:
C, C++, HTML, CSS, Bootstrap, PHP, .NET.

## Suggested track order

| Track | Courses | Why |
|---|---|---|
| 1. Start coding | Programming basics (logic, flowcharts, pseudocode), C | First language in most school and engineering syllabi |
| 2. Core languages | C++ (with STL), Java core (exists inside Android course; split out), Python basics | College labs and placement tests use these |
| 3. Web basics | HTML, CSS, Bootstrap, JavaScript basics | Bootstrap and PHP need JavaScript basics; not in the owner's list yet, recommended |
| 4. Server side | PHP with MySQL, .NET (C#, ASP.NET Core) | Common in college projects and Indian service companies |
| 5. CS subjects (suggested) | DBMS, Operating systems, Computer networks, OOP concepts | Semester exams and every campus interview |
| 6. Placements (suggested) | DSA in C++ / Java / Python, aptitude and reasoning, resume and interview | The DSA course is Swift only today; the source academy already has C++, Java and Python solutions |

## How "totally free" fits the app

- Add `"free": true` to a course entry in `catalog.json` (built by `tool/prepare_content.py`) and make `lessonUnlocked` and the flashcard cap return open for free courses. One flag, no paywall logic per screen.
- Show a "Free" tag on those course cards and a "Free for students" group on the Learn screen.
- Lessons follow the generic Flutter course format (`course_src/<course>/*.md`, built by a builder like `tool/build_flutter_course.py`) so every code sample is compiled or run before it ships: gcc/clang for C and C++, `php -l`, `dotnet build`, an HTML validator for web pages.

## Open questions for the owner

- Indian school boards (CBSE class 11-12 C++/Python) or college first?
- English only, or Hindi and other languages later?
- Should the free courses need sign-in (to count students), or stay fully anonymous?
