# Flutter ↔ iOS parity plan

What the SwiftUI app (`ios/MasteryAcademy`) does that the Flutter app (`flutter/mastery_academy`) does not yet, and in what order to close the gap. Written 16 Dec 2026 from a file-by-file read of both apps. Nothing here has been built yet.

Rules for this work:
- Release order wins. Anything that needs a server, an account or AI waits for the version that ships it in `docs/release-plan-v1-v10.md` (accounts and sync = v7, AI = v10).
- Local-only features first: they work offline and need no backend change.
- Ask Satyajit before adding a package (marked **pkg** below).
- One phase at a time, analyze + simulator check after each, commit only when asked.

## 1. Gaps, by area

Size: S = under a day, M = 1–3 days, L = more.

### Lesson screen (iOS `LessonView` 500 lines, Flutter `lesson_screen.dart` 171)

| # | iOS has | Flutter today | Size | Ships in |
|---|---|---|---|---|
| 1 | Reopens a lesson where you left it (saved scroll position) | Always starts at the top | S | v2 ("resume where you left off") |
| 2 | Reading progress bar under the title | None | S | v1/v2 |
| 3 | Outline menu: jump to any heading | None | S | v1/v2 |
| 4 | Long-press a paragraph: highlight, add note, copy | No long-press menu | M | v2 |
| 5 | Notes shown under the paragraph they belong to | None | with #4 | v2 |
| 6 | Share lesson as PDF | None | M, **pkg** (`pdf`/`printing` or `share_plus`) | v5 (sharing) |
| 7 | Swift code colouring in code blocks (`SwiftHighlighter`) | Plain monospaced text | M | v2; worth doing for more languages than Swift |
| 8 | "Course finished → practise with flashcards" at the end of the last lesson | Next-lesson button only | S | v1/v2 |

### Course page (iOS `CourseView`, Flutter `course_screen.dart`)

| # | iOS has | Flutter today | Size | Ships in |
|---|---|---|---|---|
| 9 | Quick quiz: 10 random questions from the course quizzes | Not offered | S | v1/v2 |
| 10 | Bookmarks section listing the bookmarked lessons | Count only, plus an icon on each row | S | v1/v2 |
| 11 | "Notes and highlights" screen per course, share as Markdown | None | M (needs #4), share = **pkg** | v2 |
| 12 | "Lessons done · time left" summary, modules collapsible with done counts | Done counts only | S | v1/v2 |
| 13 | Simulators and playgrounds: the course web page offline in a web view | None (12 public pages ship in the bundle, unused by Flutter) | M, **pkg** (`webview_flutter`) | v8 (code in the app) |
| 14 | "Open the original course page" link | None | S, **pkg** (`url_launcher`) | v1/v2 |

### Practice tab

| # | iOS has | Flutter today | Size | Ships in |
|---|---|---|---|---|
| 15 | Quick quiz per course from the Practice tab | Flashcards + questions only | with #9 | v1/v2 |

### Profile and library

| # | iOS has | Flutter today | Size | Ships in |
|---|---|---|---|---|
| 16 | Reset all progress (lessons, quizzes, cards, bookmarks, notes) | None | S | v1/v2 |
| 17 | Reading settings link on Profile | Only from inside a lesson | S | v1/v2 |
| 18 | Delete account in the app | Code exists (`account.dart deleteAccount`), no button | S | v7 (store rule) |
| 19 | Downloads: check for course updates from the server, download per course, Wi-Fi only switch, offline check | None; content is bundled only | L | v9 (content packs) |
| 20 | "Check AI" and "Check for course updates" server checks | None | S | v7 / v10 |

### AI (server endpoints already exist: `/v1/ai/ask`, `/ai/quiz`, `/ai/mark`, `/ai/usage`)

| # | iOS has | Size | Ships in |
|---|---|---|---|
| 21 | Ask the tutor about the lesson or one paragraph, answers from the lesson only | M | v10 |
| 22 | Explain this code, beginner or senior | S (reuses #21) | v10 |
| 23 | Quiz me: AI-made questions on the lesson | M | v10 |
| 24 | Mark my answer on lesson tasks and interview questions, with past attempts kept | M | v10 |
| 25 | Mock interview, marked by AI, with an average score | M | v10 |

## 2. Already in Flutter, missing in iOS

Onboarding, level filter, Free tags and the premium gate (`ReleaseConfig`, paywall), Grid/List home with stats, animated splash, release-version flags. If iOS stays a shipped app, these go into a separate iOS plan; this file only covers Flutter catching up.

## 3. Order of work

| Phase | Items | Needs | Why this order |
|---|---|---|---|
| A. Lesson + course polish | 1, 2, 3, 8, 9/15, 10, 12, 16, 17 | Nothing new | All local, small, improve v1 straight away |
| B. Highlights and notes | 4, 5, 11 (share later) | Nothing new for storage | Biggest reading feature iOS has; v7 sync builds on it |
| C. Code colouring | 7 | Nothing new | Many courses are code-heavy; pick languages from the catalog |
| D. Packages | 6, 11 share, 13, 14 | **pkg** approval | Bundle these so one approval covers them |
| E. Accounts | 18, 20 | v7 | Store rule for account deletion |
| F. Downloads | 19 | v9, backend version checks | Only matters once content packs exist |
| G. AI | 21–25 | v10, Pro, AI budget | Endpoints exist; wait for Pro revenue |

Suggested start: phase A, item by item, with a simulator screenshot after each screen.

## 4. Open questions for Satyajit

1. Phase D packages: OK to add `share_plus`, `url_launcher`, `webview_flutter`, and `pdf`/`printing`?
2. Code colouring: which languages first (Swift, Dart, Python, JavaScript, C/C++, Java)?
3. Should notes and highlights sync in v7 (backend `/progress` would need new fields)?
4. Keep the iOS app as a shipped product, or freeze it once Flutter reaches parity?
