# Mastery Academy Flutter: plan and architecture (draft for decision)

Goal: same app as the SwiftUI one, on iOS, Android and PWA, built as a Flutter learning path (beginner, intermediate, advanced).
Rules: reuse the existing backend and `spec/api.json`; content JSON is generated, never hand-edited; no BigBasket code.

## 1. What carries over unchanged
- Content JSON (`content/build`, schema v1) and the block types. Unknown block types are skipped.
- Backend (FastAPI, 11 + AI operations), contract `contracts/openapi.json`.
- Progress record shape and merge rule (newest `updatedAt` wins per record), ids as progress keys.

## 2. Architecture (layers mirror iOS App / Core / Features)
```
UI (features/*, mastery_ui)  ->  controllers (Riverpod)  ->  repositories (core/data)  ->  sources (assets, files, HTTP)
```
| Concern | Choice | Why |
| --- | --- | --- |
| State | Riverpod (Notifier / AsyncNotifier) | Replaces SwiftUI `@Environment` stores; testable, no BuildContext needed |
| Navigation | go_router, one route table | PWA needs real URLs and deep links; mirrors the iOS `Route` enum |
| Models | Hand-written `fromJson` first, `freezed` later (advanced phase) | Learn what codegen replaces before using it |
| Local storage | Files via path_provider (progress.json, notes); IndexedDB-backed on web (shared_preferences / idb) | Same JSON store as iOS, behind one `KeyValueStore` interface |
| Secrets | flutter_secure_storage (tokens); web falls back to in-memory plus refresh cookie decision | Keychain equivalent |
| HTTP | dio, one `ApiClient` with single-flight refresh | Port of `APIClient` actor |
| Content | Bundled assets on mobile; web fetches per course on demand (23 MB must not load at once) and caches with the service worker | PWA size |
| Interactive pages | webview_flutter on mobile, iframe (`HtmlElementView`) on web | Same bundled HTML pages |
| Diagrams | `CustomPainter` + step player | Port of `DiagramView` |
| Code highlight | Own tokenizer for Swift (port of `SwiftHighlighter`), `re_highlight` for other languages | |
| Search | In-memory index built in an isolate (compute) | Keeps UI smooth |
| Extras | flutter_tts, pdf + printing, share_plus, connectivity_plus | read aloud, lesson PDF, share, Wi-Fi-only downloads |
| Design library | New `../mastery_ui` (tokens: foundations, semantics, theme; light, dark, sepia; reading settings) | Decided 9 Dec |

Layout: tabs on phone, navigation rail plus two-pane reader on tablet and web (`adaptive_nav`).

## 3. Phases (each ships something runnable, each teaches a level)
| Phase | Build | Flutter concepts |
| --- | --- | --- |
| 0 Setup | `flutter create` both packages, path dependency, lints, run on iOS sim, Android emulator, Chrome | project layout, pub, hot reload, three targets |
| 1 Beginner | Theme tokens + 5 components; Learn screen from `catalog.json`; static course list | widgets, layout, Material 3, ListView, theming, assets, JSON |
| 2 Beginner | Course screen and lesson reader with all block types | composition, rich text, tables, scrolling, const, keys |
| 3 Intermediate | Routing, progress store, bookmarks, streak, reading settings | Riverpod, go_router, async, persistence, forms |
| 4 Intermediate | Practice: quiz, flashcards, interview questions, search, notes and highlights | gestures, animations, text selection, isolates |
| 5 Intermediate | Backend: sign-in, sync, downloads, updates, AI tutor and mock interview | dio, interceptors, error handling, offline-first, streams |
| 6 Advanced | Diagram painter, interactive pages, PWA (manifest, service worker, adaptive layout), performance | CustomPainter, platform views, web specifics, DevTools profiling |
| 7 Advanced | Tests (unit, widget, golden, integration), freezed/codegen, CI, store and hosting deploy | testing pyramid, build_runner, flavors, release |

Each phase gets a lesson note in `docs/learning-path/` (what was built, which concept, one exercise).

## 4. Risks
- Web: 23 MB content, WebView and secure storage differ; plan per-course lazy loading and a web storage adapter from phase 1.
- Backend free tier sleeps and the free DB expires about 18 Dec 2026; sync work depends on it.
- iOS app was never fully verified (30 tests unrun); treat its behaviour as the spec, not as proven.
- Rules: do not hand-edit generated content; lesson and question ids must stay stable.

## 5. Decisions needed
1. State management: Riverpod (recommended) or Bloc (matches your BigBasket work)?
2. Start scope: phases 0 to 2 first (reader only), or the full feature set before the first release?
3. Web hosting target for the PWA (Render static, Firebase Hosting, GitHub Pages)?
4. Keep app name and bundle id `com.satya.MasteryAcademy` for Flutter, or new ids?
