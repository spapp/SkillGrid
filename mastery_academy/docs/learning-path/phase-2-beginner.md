# Phase 2 (beginner): the reader

Built: course JSON models (`core/models/course.dart`, sealed `Block` class), lazy per-course loading (`courseProvider.family`), go_router routes (`/`, `/course/:id`, `/course/:id/lesson/:lessonId`), course screen (expandable modules), lesson screen (all block types), and four new mastery_ui parts: `MasteryRichText` (inline `code`, **bold**, *italic*), `MasteryCallout` (question callouts reveal the answer), `MasteryCodeBlock` (copy button), `MasteryTable`.

Concepts: sealed classes + `switch` pattern matching, `FutureProvider.family`, declarative routing and deep links (important for the PWA), `ExpansionTile`, horizontal scrolling inside vertical, `Clipboard`.

Exercise: add a `MasteryQuote` component for a new block type. Make the content tolerate it first (the model already maps unknown types to `UnknownBlock`), then add a case to `block_view.dart`.
