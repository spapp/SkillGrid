# mastery_ui

Own design library for Mastery Academy. Structure only; no code yet.

Architecture borrowed from Lumen (idea, not code):
- tokens: foundations (raw values) -> semantics (meaning) -> theme (light, dark, sepia)
- theme: provider + resolver; reading settings (text size, line spacing, margins) feed the type tokens
- components: one folder each, split into enums / tokens / widget; all extend one themed-component base
- only `lib/mastery_ui.dart` is public (to be added); `src/` stays private

No BigBasket code or packages. Used by `../mastery_academy` via a path dependency.
