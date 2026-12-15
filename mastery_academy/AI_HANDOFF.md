# AI handoff — Mastery Academy Flutter

For the next AI agent. Shared source of truth: `~/ai-handoff/topics/mastery-academy-app.md` (section "Flutter port") and the INDEX row `mastery-academy-app`. Satyajit says "Continue mastery-academy-app". Human-readable guide: `docs/mastery-academy-flutter.html` (single HTML, not yet published as an artifact: Claude had no artifact tool in the session that wrote it).

## What this is
The SwiftUI Mastery Academy (24 courses, 1,425 lessons) rebuilt in Flutter for iOS, Android and web, also used to learn Flutter from beginner to advanced. Behaviour spec = the Swift app in `../../ios/MasteryAcademy/`; content and API are shared with it (`../../content/build`, `../../spec/api.json`, `../../backend`).

## Read order
1. This file, then `docs/PLAN.md` and `docs/mastery-academy-flutter.html`.
2. `../../AI_HANDOFF.md`, `../../ARCHITECTURE.md`, `../../kb/00-core/04-content-schema.md` (shared content/API).
3. `docs/learning-path/*.md` (one note per phase: what was built, concepts, one exercise).
4. **New or deeper lessons:** `~/ai-handoff/prompts/skillgrid-topic-by-topic-prompt.md` and § **Content engine — topic-by-topic** below.

## Folders
- `../mastery_ui/` own design library (path dependency): tokens foundations → semantics → theme (light, dark, sepia incl. `heroStart/heroEnd`), `MasteryTheme`, `MasteryReading`, `MasteryThemedComponent` base, components: button, card, tag, progress ring, list row, rich text (+`inline_markup` util), callout, code block, table, hero. Only `lib/mastery_ui.dart` is public.
- `lib/app/` app, router (go_router, `StatefulShellRoute`), shell (tabs: bottom bar < 800 px, rail wider).
- `lib/core/` models (catalog, course + sealed `Block` + `Diagram`, progress), data (content repository, progress store, preferences), networking (`api_client`, `api_error`, `account`), reading (settings), search (engine + provider).
- `lib/features/` learn, course, lesson (blocks, `diagram_view`, `diagram_geometry`, `quiz_view`, reading settings sheet), practice (practice, flashcards, questions), search, profile (HIDDEN).
- `lib/shared/widgets/course_tint.dart` course colour + gradient tile.
- `assets/content/` catalog.json + course-*.json + levels.json. **Store/public bundle:** `python3 tool/prepare_content.py --public` (copies filtered courses from `../../content/build`, then `build_course.py --all` merges every `course_src/*` course). **Private/full:** `--full` only from `content/build`. Never hand-edit JSON by hand; edit `course_src/<id>/*.md` and rebuild.

## Decisions (Satyajit, 9 Dec 2026)
Own design library (not Lumen/Harmonix); Riverpod (not Bloc); reader first; bundle id `com.satya.MasteryAcademy` (iOS, Android applicationId/namespace; Swift app keeps `com.dibya.MasteryAcademy`); Profile section skipped for now (tab removed, code kept); app must look vivid, not dull (gradient hero headers, course-coloured tiles).

## State (9 Dec 2026)
| Area | State | Verified how |
| --- | --- | --- |
| Reader (courses, modules, lessons, all block types) | built | Chrome build seen; iOS sim builds + launches |
| Diagrams (CustomPainter edges/lanes/arrows, node boxes, tap detail, step player) | built | Chrome seen (system-design s01, step 2 of 9). Edge labels like HTTPS/session/SQL touch box borders: cosmetic, open |
| Progress, bookmarks, streak, reading settings | built | widget test passes; bookmark/theme/spacing seen surviving reload |
| Practice: lesson quiz, flashcards, interview questions | built | quiz scoring tested; flashcards seen in Chrome |
| Search (5,222 items) | built | engine tested; index loads in Chrome; typing a query on screen NOT seen |
| Restyle: Learn, course, lesson header, Practice, Search, flashcards, questions | built | seen in Chrome (Learn light + dark, others light); iOS sim not re-run since |
| Account + sync (Dio client, single refresh, push dirty / pull cursor, newest wins) | written | analyze clean, tests written, NEVER run, never against real server |
| Tests | 18/18 passed on 10 Dec (after store prep and the generic Flutter course) | `flutter test` |
| Android | APK builds + installs; emulator froze (System UI not responding), app not seen | |

Not built: notes/highlights, downloads, mock interview, AI tutor, mixed course quiz, interactive web pages (iframe on web, WebView on mobile), Profile tab in nav, syntax colours in code blocks, tests for mastery_ui.

## Store launch work (9-10 Dec 2026)
Satyajit's goals: sell on Play Store and App Store, three levels, a strong app. His decisions: the public build DROPS lessons that name employer code (not rewrite, not ship as is); revenue = free tier + premium subscription; levels tagged on every lesson and filtered in the app; he has NO Apple or Google developer accounts yet (Apple 99 USD per year, Google 25 USD once).
- **Legal blocker found.** The bundled content quotes employer code and tools (Harmonix, Lumen, Snowplow, MoEngage, bb_flutter, bbInstant). `tool/prepare_content.py --public` drops 58 lessons (swiftui 16, flutter 38 of 81 legacy bundle, claude-mastery 3, ai-tools 1), then merges `course_src` via `build_course.py --all`. **Current public `assets/content` (10 Dec, after free track + cross-verify):** **36** courses, **1541** lessons (includes **12** free gen1 courses, **190** free lessons). `--check` fails if names remain. `--full` is the private-only copy from `content/build`. Never run `--full` and then ship. The test in `test/core/public_content_test.dart` guards employer names. **Generic Flutter course:** `course_src/flutter` → 27 lessons, 54 quiz, 30 Q&A; 34 dart samples checked.
- **Levels.** `assets/content/levels.json` maps `courseId|lessonId` to 1, 2 or 3 (counts 442 / 567 / 358). It uses the existing lesson level where a course has one (9 courses), else position in thirds. It is a starting point; Satyajit must review it. UI: `LevelChips` on the Learn hero and course screen, remembered by `levelFilterProvider`. Files: `core/models/level.dart`, `core/data/level_filter.dart`, `shared/widgets/level_chips.dart`.
- **Free tier and paywall.** `core/premium/premium.dart` (`FreeTier`: 3 free lessons and 10 free flashcards per course; `lessonUnlocked`), `features/premium/paywall_screen.dart`, lock icons on the course screen, direct URLs to locked lessons redirect to `/premium`. The purchase button is INERT: billing (RevenueCat or in_app_purchase) is not connected, and `LocalEntitlements` stores a local flag that is NOT a purchase. Never ship with it. No prices are shown (the stores supply them).
- **Store basics done.** App name "Mastery Academy" (Android label, iOS CFBundleName). Icons generated from the iOS 1024 px icon with flutter_launcher_icons (android, ios, web). Android release signing reads `android/key.properties` (gitignored, file absent, so release falls back to DEBUG signing and is not store-valid until Satyajit creates a keystore; never put the keystore or passwords in chat or the repo).
- **Not done for the stores.** Developer accounts; real billing and products; privacy policy URL and terms; Play data-safety form and App Store privacy answers; screenshots (phone and tablet), feature graphic, description, keywords; age rating; iOS signing team; version numbering; crash reporting; analytics; daily-reminder notifications; in-app account deletion (Apple requires it when accounts exist; Profile is hidden); third-party licence notices; verified sync and backend (Render free database expires about 18 Dec 2026, no CORS); real-device tests on iOS and Android.
- **Top chart.** No code can guarantee it. It needs a good listing (keywords, screenshots), ratings, retention (streaks, reminders), marketing and a free tier that converts. Do not promise rankings.
- The new levels chips, lock icons and paywall were built and analyzed but NOT yet looked at on screen: the preview server for the app (`mastery-flutter-web`, port 5188) was down when the session ended. Start it with preview_start, `flutter build web` output in `build/web` is current. The guide server `mastery-guide` runs on 5189.

## Next steps, in order
1. DONE 10 Dec: 18/18 tests pass. Re-run after changes only when Satyajit says so (a hook blocks test runs otherwise).
2. Backend CORS: `backend/app/main.py` has no `CORSMiddleware`, so sync from the web build fails. Do not change the backend without asking.
3. Try sync against a running backend (`docker compose up`, or Render; the free DB expires about 18 Dec 2026). Profile is hidden, so re-add the tab or test through a temporary route.
4. Restart the Android emulator (`flutter emulators --launch Pixel_8_Pro`), confirm the app starts.
5. Look at the iOS simulator after the restyle (`flutter build ios --simulator --debug`, then `xcrun simctl install booted build/ios/iphonesimulator/Runner.app` and `launch booted com.satya.MasteryAcademy`).
6. Build the remaining features (see "Not built"), one phase at a time, each with a learning note in `docs/learning-path/`.
7. Publish `docs/mastery-academy-flutter.html` as an artifact (see its `<title>` + style + body format, same as `~/Documents/devops-mastery-academy/scripts/make-artifact.py`) and add its link to the topic file.

## Rules
- Never hand-edit generated content or the bundled JSON; ids are progress keys, never rename.
- Never touch BigBasket, Lumen or Harmonix code or packages.
- No secrets in the repo; the server address is set in the app.
- Verify with `flutter analyze --no-pub` in both packages and a real look; say plainly what was not verified.
- Do not commit or push unless Satyajit asks. Update the topic file, this file and the INDEX row after meaningful work.

## Tips learned
- Flutter web exposes buttons only after clicking `flt-semantics-placeholder`; the tree resets on every reload. The preview cannot type into Flutter text fields.
- Loading real asset JSON inside `testWidgets` hangs; override `courseProvider` with an in-memory `Course`.
- SharedPreferences on web stores values in localStorage under `flutter.<key>`.
- Web preview server entry `mastery-flutter-web` (port 5188, serves `build/web`) and `mastery-guide` (port 5189, serves `docs/`) were added to `~/.claude/launch.json`.
- Never run a Python one-liner that opens a file for writing and reads it in the same expression: it empties the file (this once emptied `search_engine.dart`; restored).
- `prepare_content.py --check` scans catalog.json too (10 Dec), and `--public` clears catalog notes that name the employer.

## Rename, logo, splash, testing unlock (10 Dec 2026)
- **Name SkillGrid** (Satyajit chose it on 10 Dec, replacing the working name VidyaCode; "CodeAcademy" was rejected as too close to the Codecademy trademark). Store title wanted: "SkillGrid: Learn Coding & All Courses" (`AppInfo.storeTitle`), 37 characters, over the 30-character app-name limit on both stores: shorten it there or move the rest into the subtitle / short description. Other products named SkillGrid exist (a Steam game, skillgrid.training free coding site, a PetroEd workforce LMS at skillgrid.com); no trademark search done. One constant: `lib/app/app_info.dart` (name + tagline); also AndroidManifest `android:label`, iOS Info.plist `CFBundleName`/`CFBundleDisplayName`, `web/manifest.json`, `web/index.html`. Bundle id stays `com.satya.MasteryAcademy`.
- **Logo** (grid version, 10 Dec): `tool/make_logo.py` (Pillow; run from a throwaway venv) draws a 3x3 grid of rounded tiles on the indigo-violet gradient, lit as a staircase bottom-left to top-right with the top-right tile amber (the earlier `</>`-over-book logo was replaced), writes `assets/images/{app_icon,icon_background,icon_foreground,splash_logo}.png`. Then `dart run flutter_launcher_icons` (adaptive Android icon) and `dart run flutter_native_splash:create` (config at the end of pubspec.yaml).
- **Splash (v1):** native + Flutter both use **`assets/images/splash_logo.png`** only (`SkillGridSplashLogo`); `FlutterNativeSplash.preserve` / `remove` on first frame; column layout (logo, gap, title — no overlapping rings). Solid `#3B4CCA` matches native color.
- **Everything unlocked for testing**: `FreeTier.unlockAll` = `bool.fromEnvironment('UNLOCK_ALL', defaultValue: true)` makes `PremiumStore` start true. **Store builds MUST pass `--dart-define=UNLOCK_ALL=false`**, or every lesson ships free.
- **Devices**: Android release APK installed and launched on a USB Android 15 phone (720x1600); splash and VidyaCode header seen. That phone refuses `adb shell input` (needs "USB debugging (Security settings)"), so taps could not be automated. iOS signs with team P8APB44D6G = the EMPLOYER's Apple team (same as the Swift app); fine for Satyajit's own testing, a personal Apple account is needed for the store.
- **Later plan**: free school/college courses (C, C++, HTML, CSS, Bootstrap, PHP, .NET) plus suggested tracks: `docs/free-school-track-plan.md`.

- Launch, earning and marketing plan: `docs/launch-and-growth-plan.md` (10 Dec 2026).
- Launch plan page: `docs/launch-plan.html`, published privately at https://claude.ai/artifact/PSt7upfng2LrkMKChW4FNq (slug b5c625e7-9f14-4ce4-9452-fc3154fa66f2). Prices: Pro ₹49 a month, ₹299 a year, lifetime ₹699 later.
## Free school/college track (10 Dec 2026, Cursor) — COMPLETE

Build prompt (12 free courses, **complete**): `~/ai-handoff/prompts/skillgrid-free-courses-prompt.md`. **Topic-by-topic / deeper concepts (paid, Mobile, new courses):** `~/ai-handoff/prompts/skillgrid-topic-by-topic-prompt.md`. **Independent verify:** `~/ai-handoff/prompts/skillgrid-free-courses-verify-prompt.md` (add any `course_src` id to the `check_samples` loop). Sources: `course_src/<id>/*.md` + `course.json`. Builder: `python3 tool/build_course.py --course <id>` or `--all`. Samples: `python3 tool/check_samples.py --course <id>`.

### Platform (Step 0)
- Generalised `build_course.py` / `check_samples.py` (wrappers `build_flutter_course.py`, `check_flutter_samples.py` still work).
- Catalog field `free`; `lessonUnlocked` / flashcard cap open when `course.free`; Learn **Free** tag; group **Free for students** first (`Catalog.freeStudentsGroup`).
- Checkers: `c`, `cpp`, `php`, `html`, `css`, `bash`, `dart`, `csharp` (`~/.dotnet`, SDK 8.0.428), `sql` (`sqlite3 :memory:`).
- `prepare_content.py --public` ends with `build_course.py --all` so free courses land in `assets/content`.

### Cross-verification (10 Dec 2026, Satyajit asked)
| Check | Result |
| --- | --- |
| `build_course.py --all` | 13 `course_src` ids built (12 free + flutter) |
| `check_samples.py` on all 13 | **0 errors** (7× `// nocheck` skipped across c/cpp/bootstrap/php/dotnet/flutter) |
| `prepare_content.py --public` | OK — 24 paid courses from `content/build` (58 employer lessons dropped), then all `course_src` merged |
| `prepare_content.py --check` | OK — no flagged employer names |
| `flutter analyze` | clean in `mastery_academy` + `mastery_ui` |
| Catalog integrity | **36** courses, **1541** lessons in JSON; no duplicate ids; `lessonCount` matches files |
| Free lessons in `levels.json` | all **190** free lesson keys present |
| Premium tests (code) | `test/core/premium_test.dart` covers `courseFree` — **not re-run** this session |

**Bundled catalog after `--public`:** 24 converted catalog courses + **12 free** gen1 courses = 36 rows. Free lesson sum **190** (= 1541 − 1351 paid lessons in bundle).

### Twelve free courses (matches prompt table)

| id | Lessons | Levels 1/2/3 | Quiz | Q&A | Sample check notes |
| --- | ---: | --- | ---: | ---: | --- |
| `basics` | 10 | 8/2/0 | 20 | 10 | 11 bash |
| `c` | 24 | 9/9/6 | 48 | 24 | 24 clang; 1 nocheck scanf |
| `html` | 14 | 7/5/2 | 28 | 14 | 13 html parse |
| `css` | 18 | 7/7/4 | 36 | 18 | 18 css |
| `cpp` | 26 | 8/10/8 | 52 | 26 | 26 clang++; 1 nocheck cin |
| `bootstrap` | 10 | 4/4/2 | 20 | 10 | 10 html; 1 nocheck script |
| `php` | 18 | 6/7/5 | 36 | 18 | 17 php; 1 nocheck POST |
| `dotnet` | 24 | 8/9/7 | 48 | 24 | 22 csharp; 1 nocheck minimal API |
| `cs-dbms` | 12 | 4/5/3 | 24 | 12 | 17 sql |
| `cs-os` | 12 | 4/5/3 | 24 | 12 | 6 c + 1 bash |
| `cs-networks` | 12 | 4/5/3 | 24 | 12 | 6 c + 1 bash |
| `cs-oop` | 10 | 4/4/2 | 20 | 10 | 9 cpp |

### Self-review vs generic Flutter course (`course_src/flutter`)
| Quality bar | Flutter reference | Free track |
| --- | --- | --- |
| Markdown + front matter (`id`, `level`, `module`, `minutes`) | yes | yes |
| 2 quiz lines (`??`) per lesson | 27/27 have ≥2; one lesson has 3 | **190/190** have ≥2 |
| Q&A (`Q:`/`A:`/`T:`) per lesson | yes | yes |
| `Part N:` module titles | yes | yes |
| Runnable code + `` ```output `` where checked | 34 dart | language-appropriate; CS courses use more tables + fewer runners (by design) |
| Start here + mini project + final practice | yes | yes (per course) |
| ``> tip:`` / ``> warn:`` / ``> note:`` callout | most lessons | **24 files** mostly practice/mini/advanced code-only lessons lack a callout — optional polish |
| Indian student examples, no employer names | yes | yes (`--check` passes) |

### Not verified (unchanged)
- Web UI: Free tag, locks with `--dart-define=UNLOCK_ALL=false`, screenshots (prompt step 5).
- `flutter test` after free track (run only when Satyajit asks).
- Optional **JavaScript basics** course — ask before adding.

### Correction pass (10 Dec 2026, Claude) — supersedes the counts above
- Independent review found **63 factual errors** across all 12 courses; all fixed (e.g. 2NF needs a composite key, FIFO trace, /26 block in 4th octet, printf `%f`, deque iterator invalidation, ASP.NET middleware order, 400 vs 404, Bootstrap 5.3 `text-body-secondary` / `data-bs-theme`, PHP `"40"+2`, `PASSWORD_DEFAULT` = bcrypt, upload MIME via `finfo`, company names removed).
- **All 190 lessons rewritten to the quality bar**: why it matters, table/list, `> warn:` + `> tip:`/`> note:`, complete samples with output, 2-3 quiz lines, Q&A, practice lessons with full `## Solutions`. Prose median per course 374-554 words (Flutter reference 341). Ids, titles, levels, modules unchanged.
- .NET web lessons (120-200, 230) now start a real ASP.NET Core server in-process and print real status codes. EF Core, xUnit and Razor Pages code is complete but `nocheck` (needs NuGet; offline cache empty) with a runnable companion sample.
- `tool/check_samples.py`: `dotnet new web` when a sample uses ASP.NET/Extensions; build then `run --no-build` (no "Building..." in output, no `--nologo` reaching `args`); C/C++/PHP/bash run inside their temp dir (no stray files in the project).
- Sample checks now: basics 24, c 56 (+1 nocheck), html 24, css 39, cpp 58 (+1), bootstrap 25, php 46, dotnet 44 (+3 nocheck, 3 config fences), cs-dbms 26, cs-os 15, cs-networks 16, cs-oop 21, flutter 34 — **0 errors**. Most courses now have 3 quiz lines per lesson.
- Second independent fact-review (10 Dec): 27 more defects fixed; every numerical recomputed and correct.
- Unit tests: 20/20 pass. `test/widget_test.dart` now checks the Free group shows and scrolls to Flutter (the Free group is first, so Flutter starts off-screen).
- Web UI checked with `UNLOCK_ALL=false`: free lessons open past lesson 3 (C 16/24, OS 9/12), Free tags and group first; paid Flutter locks from lesson 4 and shows the paywall.
- Free courses are listed in learning order: `order` (1-12) in each `course_src/<id>/course.json`; `build_course.py` sorts free courses by it (paid order unchanged).

### CS / free content — do not rework (10 Dec, Claude)
The four **core CS** free courses (`cs-dbms`, `cs-os`, `cs-networks`, `cs-oop`) and the full **190-lesson** free track were **fact-checked and rewritten** by Claude after Cursor’s first draft: 63 + 27 factual fixes, full quality bar (warn/tip, tables, `## Solutions` on practice lessons, ASP.NET samples run via `check_samples` web template, `order` in `course.json` for Learn sorting). **`flutter test` 20/20** and web UI with `UNLOCK_ALL=false` were run. **Do not bulk-rewrite CS or free lessons** unless Satyajit reports a new bug — patch single lessons only.

### React Native course (10 Dec) — Mobile group
- **`course_src/react-native/`** → paid **Mobile** (not free): **27** lessons, **7 parts**, levels **7/13/7**, **77** quiz, **54** Q&A (`course.json` **gen3**). Parity scope with Flutter (+ images/Pressable, Context, architecture, theming, a11y, performance, errors/security, offline, practice). **Claude depth pass (10 Dec):** all 27 lessons at the **Depth** bar (~619 words median prose vs Flutter ~341); fact fixes (New Arch/JSI, navigation, a11y, storage, etc.).
- Catalog **Mobile** order: swiftui → flutter → **react-native** → android → kmp → mobile-design (`after: flutter` in `course.json`).
- **Verified:** `build_course --all`, `check_samples` on **14** `course_src` ids (**0 errors**; RN **46** run + **29** `// nocheck`, JSX fences skip by design), `prepare_content --check`, `analyze`. Bundle **37** courses / **1568** lessons. Optional gap: no dedicated **animation** lesson (Flutter has one advanced polish topic).

### Generic Flutter course (`course_src/flutter`) — Mobile group
- **27** lessons, **7 parts**, levels **8/10/9**, **54** quiz, **30** Q&A, **gen1** (structure bar). **Depth pass not done** — deepen **one lesson at a time** via `skillgrid-topic-by-topic-prompt.md` when Satyajit asks. Known nit: `fl-navigation-basic` has only **1** `??` quiz line in source.

### Legacy Mobile (not in `course_src` yet)
- **swiftui**, **android**, **mobile-design**, **kmp** still ship from `content/build`. Upgrade path: new `course_src/<id>/` built **Part by Part** using the topic-by-topic prompt; do not edit bundled JSON by hand.

## Content engine — topic-by-topic (deeper concepts)

Use this when Satyajit says **"next topic"**, **"go deeper"**, or **"add a course like Flutter/RN"**. Copy-paste prompt: **`~/ai-handoff/prompts/skillgrid-topic-by-topic-prompt.md`**.

| Step | What to do |
| --- | --- |
| 1 | Pick **one lesson** (or one **Part** if he asked for a whole module). |
| 2 | Write or expand `course_src/<id>/<nnn>-<slug>.md` to **Full** or **Depth** bar (see prompt). |
| 3 | Bump `course.json` `version` on scope or course-wide depth (`gen2` prose, `gen3` parity/new lessons). |
| 4 | `build_course.py --course <id>` → `check_samples.py --course <id>` (**0 errors**) → `prepare_content.py --check` → `analyze`. |
| 5 | Check-in report; **stop** until **"go next"**. Update this file + `~/ai-handoff/topics/mastery-academy-app.md`. |

**Quality tiers (same rules everywhere):**

1. **Structure** — Flutter gen1 shape (parts, 2× `??`, Q&A, tables, runnable samples).
2. **Full** — Claude free-track bar (`warn`/`tip`, `output` fences, `## Solutions` on practice, no employer names).
3. **Depth** — RN post-pass bar (mental model, under the hood, when/when-not table, compare to peer stack, ~450–700 words prose, 2–3 quiz, interview Q&A, fact-check APIs).

**Protected:** 190 free lessons — **no bulk rewrite**; single-lesson patches only. **References:** depth = `course_src/react-native/`; structure = `course_src/flutter/`; CS/school tone = `course_src/c/` or `cs-dbms/`.

**Checkers:** `javascript`/`js` via `node`; `dart`; `csharp` via `~/.dotnet`; `sql` via `sqlite3`; `// nocheck` on Expo/npx/native multi-file snippets. Each runnable JS/SQL block must be **self-contained**.

### Next (content)
- Store launch; `prepare_content.py --public` before ship.
- Optional: **`cloud-computing` gen2** depth; Flutter **depth**; RN **animation**; **JavaScript basics** free course (ask first).
- Migrate legacy Mobile courses to `course_src` **one Part at a time** when Satyajit names the course.

### Cloud & SaaS literacy — `course_src/cloud-models` (built)

**Shipped (10 Dec):** **`cloud-models`** — **13** lessons, **6** parts, group **Cloud & product**, **`free: true`**, **`gen2` depth pass** (~502–781 prose words/lesson, median ~545; RN-class). IaaS/PaaS/SaaS + practice **Solutions**; correct product labeling. Sources: `course_src/cloud-models/*.md`; artifact: concat `010`–`130` per `README.md`. **Verified:** `build_course`, `check_samples` (0 errors), **`prepare_content.py --public`**, `--check`, `flutter analyze`, web build `UNLOCK_ALL=false`. ### Cloud platforms — `course_src/cloud-computing` (built)

**Shipped:** **`cloud-computing`** — **18** lessons, **6** parts, group **Cloud & product**, **`free: true`**, **`gen1`**, after **`cloud-models`**. AWS / GCP / Azure parallel depth (IAM, VPC, EC2/GCE/VM, S3/GCS/Blob, RDS/Lambda/Cloud Run/App Service, compare + practice). Plan: `docs/cloud-computing-course-plan.md`. Prose ~439–801 words (median ~498). **Verified:** build, check_samples (0 errors), `--public`, `--check`.

**Cloud & product track (2 courses):** `cloud-models` (13, service models) → `cloud-computing` (18, hyperscalers).

### Tools & workflow — `git`, `jira-atlassian`, `jenkins` (gen2)

**Shipped (10 Dec):** After cloud-computing: **`git`** (16 lessons, gen2, median ~492 prose words), **`jira-atlassian`** (14, gen2, ~485), **`jenkins`** (14 CI/CD, gen2, replaces legacy mobile-only bundled Jenkins when `build_course --all` runs). Plans: `docs/git-course-plan.md`, `docs/jira-atlassian-course-plan.md`, `docs/jenkins-ci-course-plan.md`. Artifacts `artifact-04` … `artifact-06`. Depth pass helper: `tool/gen2_depth_git_jira.py` (already applied). **Verified:** build, check_samples 0 errors, `--public`, `--check`, analyze. **Catalog:** 40 courses, 17 free / 265 free lessons (includes tools 44).

### Cloud taxonomy rules (do not regress)

**Verified (10 Dec):** SkillGrid does **not** treat every product as SaaS. The Learn catalog has **no** course titled SaaS and **no** group for it. The word **SaaS** appears **once** in bundled content: a **case study line** in paid **Forward Deployed Engineer** (`fde`) — "transport system is SaaS with a REST API", not a definitional lesson. **DevOps** / **system-design** mention cloud in subtitles only. SkillGrid's own **subscription** model is business terminology; it is **not** taught as a "SaaS course" on Learn.

**Pedagogy rule (for any future lessons):** Teach **SaaS as a delivery + billing model** (provider hosts, multi-tenant or single-tenant, subscription, browser/app access). Do **not** label every online app "SaaS" in quizzes.

| Kind | Examples | Teach as SaaS? |
| --- | --- | --- |
| B2B software over the internet | Salesforce, Slack (workspace), Zoom, GitHub, Notion | **Yes** — classic SaaS |
| Personal productivity / free tier | Gmail, Google Docs, Dropbox | **Often** — usually freemium SaaS |
| Consumer media / streaming | Netflix, Spotify | **Debate** — subscription streaming, not "software you run a business on"; use as **contrast**, not definition |
| SkillGrid (this app) | Learning app with Pro subscription | **Ed-tech product**; optional sidebar "we use a SaaS-like subscription" in a **building/pricing** lesson only |
| Mobile frameworks | Flutter, React Native | **No** — these are dev skills, not SaaS |

**If Satyajit wants SaaS as a learnable topic:** add a **new catalog group** (do not stuff into Mobile or Free for students):

| Proposed group | Example courses | Notes |
| --- | --- | --- |
| **Cloud & product** (or **Tech literacy**) | `cloud-models` (IaaS / PaaS / SaaS, 8–12 lessons), optional `saas-basics` (multi-tenancy, pricing, security overview) | Build in `course_src/` via `skillgrid-topic-by-topic-prompt.md`; link forward to **devops** and **system-design**, don't duplicate their depth |
| Stay separate | CRM / PM tool tours | **Not** one giant "all SaaS products" course — one **concept** course + optional short "category" lessons |

**App wiring when added:** new `group` string in `course.json` → add icon in `learn_screen.dart` `_groupIcon` (e.g. `Icons.cloud_outlined`). Register in `spec/courses.json` if the Swift app is updated too.

**Ask Satyajit before building:** free vs paid, audience (school vs placement), and whether track 1 is **cloud-models only** or includes **building/pricing a SaaS**.
