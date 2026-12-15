# Phases 3 and 4 (intermediate): state, persistence, navigation, practice

Built: Riverpod `Notifier` stores (progress, reading settings) persisted as JSON in shared_preferences; `StatefulShellRoute` tabs (bottom bar on phones, rail on wide screens); search engine over 5,222 items; quiz, flashcards, interview questions.

Concepts: `Notifier` vs `FutureProvider`, provider overrides in tests, `ref.watch` vs `ref.read`, `StatefulShellRoute.indexedStack`, adaptive layout with `MediaQuery`, `ExpansionTile`, `StatefulWidget` local state (quiz) vs app state (progress), pure-Dart logic tested without widgets (search, streak).

Exercise: make the flashcards use spaced repetition: store the next review date per card in `ProgressRecord.score` (or a new kind), and sort the deck by due date. The progress store already marks records `dirty` for later sync.
