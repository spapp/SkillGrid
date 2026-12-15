# SkillGrid release plan: v1 to v10

Written 11 Dec 2026. Builds on `docs/launch-and-growth-plan.md` (budget rule: no spend except store fees until the app earns).
`lib/core/product/release_config.dart` holds the version switch (`RELEASE_VERSION`); each version below adds its rules there.

## What the app already has (shipped in v1)

| Area | Feature today |
|---|---|
| Catalog | 40 courses / ~1,600 lessons, grouped; 17 free courses (12 school + 2 cloud + 3 tools), 23 paid |
| Learn | Course pages by Part, level filter (beginner / intermediate / advanced), continue card, Free tag and "Free for students" group |
| Lessons | Text, tables, code with output box, step-through diagrams, warn/tip boxes, quiz, mark complete, bookmark, reading settings (text size) |
| Practice | Flashcards and interview questions per course |
| Search | Full-text search across all courses |
| Progress | Lessons done, quiz results, bookmarks, daily streak, all stored on the phone |
| Access | v1–v2: every course fully open (`ReleaseConfig.allCoursesFree`); from v3 paid courses open the first 3 lessons and 10 cards until Pro; paywall says Pro is coming soon (no billing yet) |
| Brand | SkillGrid name, grid icon, native + Flutter splash |
| Built, not for v1 | Email account + progress sync (FastAPI backend), server address setting on Profile |

## The ten versions at a glance

| Version | Theme | Main goal | New cost |
|---|---|---|---|
| v1 | Launch | Get on both stores, collect ratings | Store fees only |
| v2 | Habit | Bring users back every day | 0 |
| v3 | Earn | Real Pro subscription | 0 (store commission) |
| v4 | Practice depth | Make Pro worth paying for | 0 |
| v5 | Proof and sharing | Certificates and referrals drive installs | 0 |
| v6 | News corner | Weekly reason to open the app | 0 |
| v7 | Accounts and sync | Use on two devices, safe for minors | Server hosting (after revenue) |
| v8 | Code in the app | Run small programs without a laptop | 0 |
| v9 | Bharat reach | Hindi + regional languages, tablets | 0 (own translation effort) |
| v10 | AI tutor | Personal help and mock interviews | Paid AI API, Pro-only with a daily cap |

Pace: one version every 4–6 weeks after launch. Each ships only when the previous version's exit numbers are met or understood.

---

## v1 — Launch (free catalog, paid teaser)

**Existing features shipped:** everything in the table above.

**Status 11 Dec 2026:** items 1–3 done in code (`tool/build_store.sh`, `ReleaseConfig.accountsEnabled` / `billingEnabled`, paywall "coming soon", sync calls gated); item 4 has a draft at `docs/privacy-policy.md` (needs contact email + hosting); item 5 decided: zero-data, no Firebase; items 6–7 and the review prompt need Satyajit (Apple account, trademark, keystore, testers, package install).

**Must fix before submitting**
1. Store build with `--dart-define=UNLOCK_ALL=false` (testing builds unlock everything).
2. Hide the Profile **Account** and **Server** sections in store builds (developer features; sign-up for under-18s needs parent consent under the DPDP Act).
3. Paywall: replace the inert Continue button with "Pro is coming soon" (and an optional notify-me that stores nothing personal). No price shown.
4. Privacy policy, terms and support page on GitHub Pages; store data-safety / privacy answers ("no data collected" if no analytics, otherwise declare it).
5. ~~Crash reporting and analytics~~ — **decided 11 Dec 2026: none in v1 (zero-data).** Use the crash and ANR reports Google Play Console and App Store Connect give without any SDK; revisit with v3 (paywall numbers) or v7 (accounts).
6. Own Apple developer account (today's iPhone builds sign with the employer team), trademark check for "SkillGrid", store title within 30 characters ("SkillGrid: Learn Coding").
7. Android upload keystore created and backed up offline twice; Google Play closed test with 12+ testers for 14 days.

**New in v1:** in-app review prompt after a quiz score of 80% or more (free, both stores).

**Content:** current 40 courses. Optional before launch: JavaScript Basics as a free course (needed by Bootstrap/PHP learners).

**Exit numbers:** rating 4.5+, crash-free users 99.5%+ and Day-7 retention 15%+ (both read from the store consoles' own reports, since the app has no analytics).

## v2 — Habit

**Builds on:** streak, progress, flashcards.

**New**
- Daily reminder at a time the learner picks (local notifications, no server).
- Streak screen: calendar of active days, "streak freeze" once a week.
- Question of the day from the bundled Q&A, on the Learn header.
- Home-screen widget (Android first): today's question or streak.
- "Resume where you left off" per course, not just the last lesson overall.

**Content:** 1 new free course (e.g. Python Basics) and 1 paid course refresh.

**Exit numbers:** Day-30 retention 7%+, lessons per active user per week 5+.

## v3 — Earn (Pro subscription)

**Builds on:** paywall screen, `FreeTier` rules, `Entitlements` interface (`LocalEntitlements` is a placeholder).

**New**
- Real billing through RevenueCat (free tier) or `in_app_purchase`: monthly ₹49, yearly ₹299 (prices to test), 7-day trial on yearly.
- Restore purchases, manage-subscription link, terms and privacy links on the paywall (store rules).
- Paid courses unlock fully for Pro; free courses stay free forever.
- Decide the level rule: keep "first 3 lessons free" or switch to level-gated (`levelGatedSubscriptionEnabled`: beginner free, intermediate/advanced Pro). Test one rule at a time.
- Student offer: discount code via store promo codes for campus ambassadors.

**Exit numbers:** paywall view → trial 5–10%, trial → paid 30–50%, 2–5% of active users on Pro.

## v4 — Practice depth (what makes Pro worth it)

**Builds on:** flashcards, quizzes, interview questions.

**New**
- Spaced repetition for flashcards (cards you miss come back sooner).
- Mock test per course: timed, 20 mixed questions, score and weak topics.
- Weak-topic list per course from quiz history ("revise Pointers").
- Progress dashboard: per-course completion, quiz accuracy, time spent.
- Notes on a lesson (stored on the phone).

**Exit numbers:** Pro retention month-2 70%+; mock tests started per Pro user per week 1+.

## v5 — Proof and sharing

**New**
- Course certificate as a PDF made on the phone (name typed by the learner, no account needed), with a share button for LinkedIn.
- Share card after a 7-day streak or finished course (image with the grid logo and a store link).
- Referral: invite a friend, both get 7 days of Pro (store offer codes).
- Placement checklist per track (which courses to finish before campus interviews).

**Exit numbers:** 10%+ of installs from shares and referrals.

## v6 — News corner

**New**
- Articles tab (Medium-style): Markdown articles in a GitHub repo, published as JSON on GitHub Pages, cached for offline reading.
- Weekly "SkillGrid Weekly" issue inside the app; link to the free newsletter page (no email collected in the app from minors).
- Exam and placement calendar articles (semester tips, interview season).

**Exit numbers:** 30%+ of weekly active users open an article.

## v7 — Accounts and sync

**Builds on:** existing FastAPI backend, email account and sync code.

**New**
- Optional sign-in (email or Sign in with Apple / Google); the app keeps working fully without it.
- Progress, bookmarks and notes sync across devices.
- Under-18 flow: age question, parent consent step, data minimisation (DPDP Act); account deletion in the app and on the web (both stores require it).
- Pro entitlement shared across Android and iPhone.

**Cost:** server hosting and database (only after v3 revenue covers it; the old free Render database expired Dec 2026).

**Exit numbers:** 20%+ of active users signed in; zero privacy complaints.

## v8 — Code in the app

**New**
- Run small programs inside the app, no laptop: JavaScript and Python in a sandboxed web view (Brython or Pyodide), offline.
- "Try it" button on lesson samples that can run; edit and run again.
- C/C++/Java via links to free online compilers with the code pre-filled (no server of our own).
- Daily coding challenge (one small problem, checked on the phone).

**Exit numbers:** 25%+ of lesson views press "Try it" where available.

## v9 — Bharat reach

**New**
- App UI in Hindi, then Tamil, Telugu, Bengali, Marathi (Flutter localisation).
- Lessons: Hindi versions of the free school courses first (biggest audience), written by people, reviewed for accuracy.
- Tablet and iPad layouts (two-pane course + lesson); better accessibility (screen reader labels, larger text checks).
- Smaller download: content packs downloaded per course instead of all in the app.

**Exit numbers:** 25%+ of new installs choosing a non-English language; tablet rating 4.5+.

## v10 — AI tutor and mock interviews

**New (Pro only)**
- "Explain this" on any paragraph or code sample, grounded in the lesson text.
- Mock interview: voice or text, questions from the course Q&A, feedback on the answer.
- Personal study plan from progress and weak topics.
- Daily usage cap per user so the API bill stays below Pro revenue.

**Cost:** paid AI API; launch only when Pro revenue per user is above the per-user AI cost with margin.

**Exit numbers:** Pro conversion up 1+ point after launch; AI cost below 30% of Pro revenue.

---

## Rules for every version

1. Free courses stay free in every version.
2. No ads (minors, and it looks cheap next to Pro).
3. Every release: `build_course.py --all`, `check_samples.py` 0 errors, `prepare_content.py --public` and `--check`, `flutter analyze`, unit tests, a check on a real Android phone and iPhone, store build with `UNLOCK_ALL=false`.
4. Content facts are reviewed by someone other than the writer before shipping.
5. One pricing change at a time, measured for 4 weeks.

## Decisions needed from Satyajit

| # | Decision | Needed by |
|---|---|---|
| 1 | Prices and trial length | v3 |
| 2 | Level-gated Pro vs "first 3 lessons" teaser | v3 |
| 3 | ~~Analytics in v1~~ — decided: none, zero-data (11 Dec 2026) | v1 |
| 4 | JavaScript Basics as the 13th free course before launch | v1 |
| 5 | Which language after Hindi | v9 |
| 6 | AI provider and monthly cost ceiling | v10 |
