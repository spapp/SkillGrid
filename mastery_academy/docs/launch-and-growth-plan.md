# SkillGrid: release, earning and growth plan

Written 10 Dec 2026. Budget rule: no spend except the two store fees. Every tool below has a free tier.
Nothing here guarantees a top-chart place; charts follow downloads in a short window, ratings and retention. The plan is built to give those the best chance.

---

## 0. Before anything else (blockers)

| # | Item | Why it matters |
|---|---|---|
| 1 | **Check your employment contract** for side-business and IP clauses (code written on company time or machines, moonlighting rules) | Protects you and the app. Do this before publishing or earning |
| 2 | **Own Apple account**: today the iPhone build signs with your employer's team `P8APB44D6G` | A store app must be under your own developer account |
| 3 | **Trademark check** for "SkillGrid" (India: ipindia.gov.in public search, class 9 and 41) | Other products use the name (skillgrid.training, a Steam game, skillgrid.com) |
| 4 | **Store build switch**: build with `--dart-define=UNLOCK_ALL=false` | Otherwise every lesson ships free |
| 5 | **Children's data (DPDP Act)**: school students are under 18; personal data of under-18s needs verifiable parent consent | Simplest safe design: no sign-in, no personal data, progress stays on the phone. Add accounts later with a consent flow |

## 1. Costs (one-time and yearly)

| Item | Cost | When |
|---|---|---|
| Google Play developer account | 25 USD once | Week 1 (closed testing takes 14+ days, so start early) |
| Apple Developer Program | 99 USD per year | When the Android closed test is running |
| Website, privacy policy, terms | 0 (GitHub Pages) | Week 1 |
| Billing (RevenueCat free tier) | 0, then a small share above its free revenue limit | Before launch |
| Crash reports and analytics (Firebase Crashlytics + Analytics) | 0 | Before closed testing |
| Newsletter (Substack or Buttondown free plan) | 0 | Launch week |
| Design of screenshots (Figma free, or the app itself) | 0 | Week 2 |

Store commission: 15% on subscriptions for small developers (Apple Small Business Program, enrol once; Google Play's subscription rate).

## 2. How SkillGrid earns

| Layer | What | Price idea (India first) |
|---|---|---|
| Free for everyone | First 3 lessons of every course, 10 cards, all quizzes in free lessons | 0 |
| Free school and college track | C, C++, HTML, CSS, Bootstrap, PHP, .NET, basics, CS subjects (see `free-school-track-plan.md`) | 0: this is the growth engine, not the earner |
| SkillGrid Pro (subscription) | Every lesson in the 24 career courses, all flashcards and interview Q&A, offline packs, certificates | Monthly ₹49, yearly ₹299 (about ₹25 a month, shown as the best value); test prices after launch |
| Lifetime (later) | One payment | ₹699, only after 3 months of data |
| Student offer | 7-day free trial on yearly | Lifts conversion; both stores support trials |

No ads: ads in an app used by minors bring extra policy rules and look cheap next to a paid plan.
Targets to watch: 2 to 5% of active users on Pro is normal for learning apps.

## 3. Release plan, week by week

### Weeks 1-2: get store-ready
- Create the Google Play account. Personal accounts must run a **closed test with at least 12 testers for 14 days in a row** before production. Recruit 15-20 friends and college juniors now.
- Website on GitHub Pages: landing page, privacy policy, terms, support email, account-deletion text.
- Connect real billing (RevenueCat + store products), remove the inert paywall button, keep `UNLOCK_ALL=false` for store builds.
- Firebase Crashlytics + Analytics (no personal data; events like lesson_opened, quiz_done, paywall_shown).
- Daily reminder (local notification, free), in-app review prompt after a good quiz score.
- Release signing: create the Android upload keystore (keep it and its passwords offline, backed up twice).

### Weeks 3-4: closed testing
- Android closed test running (14 days minimum). iOS TestFlight with the same testers once the Apple account exists.
- Fix crashes, watch where people stop. Ask testers for a store review on launch day.
- Prepare the store listing (section 5).

### Week 5: launch
- Submit to both stores the same week; launch on a **Tuesday or Wednesday** so the first 72 hours land on working days.
- Launch-day push: all testers, college groups, LinkedIn post, Reels/Shorts, newsletter issue #1.
- Goal for the first 7 days: as many installs as possible in a short burst plus ratings 4.5+, which is what moves category charts (Education, India).

### Weeks 6-12: grow
- One new free course every 2 weeks (start with C, then HTML+CSS, then C++).
- Weekly newsletter, 3 short videos a week, 1 article a week (section 6).
- Ship one engagement feature every 2 weeks (section 7).

## 4. Store requirements checklist

| Item | Google Play | App Store |
|---|---|---|
| Privacy policy URL | Required | Required |
| Data safety / privacy labels | Data safety form | App Privacy answers |
| Content rating | IARC questionnaire | Age rating questionnaire |
| Account deletion | Required if accounts exist (in app + web link) | Required if accounts exist (in app) |
| Screenshots | Phone (at least 2), 7" and 10" tablet recommended | 6.9" iPhone required, iPad if iPad is supported |
| Feature graphic | 1024 x 500 | Not used |
| Subscriptions | Play Billing | In-App Purchase (auto-renewable), with "Restore purchases" button and terms + privacy links on the paywall |
| Testing before release | Closed test, 12 testers, 14 days (new personal accounts) | TestFlight optional but recommended |

## 5. Store listing (ASO, free and most important)

- **Name (30 characters max)**: "SkillGrid: Learn Coding" (23). The full "SkillGrid: Learn Coding & All Courses" is 37 and will not fit.
- **iOS subtitle (30)**: "Coding, DSA, AI & Interviews".
- **iOS keyword field (100 characters, comma separated, no spaces, no words already in the name)**: e.g. `python,java,c++,dsa,flutter,sql,interview,placement,html,css,ai,programming,college,swift,android`.
- **Play short description (80)**: "Learn coding step by step: DSA, Python, Java, Flutter, AI and interview prep."
- **Play full description (4,000)**: problem → what you get → courses list → free track → Pro. Repeat key words naturally 3-5 times (Play reads the description for search; Apple does not).
- **Screenshots**: 6-8, each with one big caption: "27 lessons, beginner to advanced", "Step-through diagrams", "Interview Q&A", "Learn offline", "Free C, C++, HTML for students", "Track your streak".
- **Icon**: the grid logo; test that it stands out next to other education apps.
- Update screenshots and keywords every 4-6 weeks and compare installs.

## 6. Free marketing engine

One piece of content → five places. Each lesson already has diagrams, code and Q&A, so content is never the bottleneck.

| Channel | What to post | Frequency |
|---|---|---|
| Instagram Reels + YouTube Shorts | 30-45 s: "One interview question in 30 seconds", "Spot the bug", diagram walk-throughs | 3 a week |
| LinkedIn (your strongest: you are a working engineer) | Lessons learned, interview tips, building SkillGrid in public | 2 a week |
| News corner articles, cross-posted to Medium, Dev.to and Hashnode | Long-form: "How Flutter draws a frame", "System design for a food app" with a link to the app | 1 a week |
| Newsletter (Substack free) | "SkillGrid Weekly": 1 concept, 1 question, 1 tip, what's new | Weekly |
| WhatsApp channel + Telegram group | Daily question of the day | Daily (scheduled) |
| Reddit (r/developersIndia, r/learnprogramming), Quora | Answer questions honestly; link only when it helps; read each sub's rules | When relevant |
| Colleges | Campus ambassadors: free Pro for a year for each ambassador who brings 50 installs; talk to coding clubs and placement cells | Ongoing |
| Product Hunt, Indie Hackers | One launch post each | Launch week |

Free in-app growth loops:
- **Share card**: after finishing a course or a 7-day streak, share an image with the grid logo and a store link.
- **Referral**: invite a friend → both get 7 days of Pro (handled through store offer codes / promo codes, no cost).
- **Certificates**: a PDF made on the phone after a course, shareable on LinkedIn.

## 7. Features that make it attractive (no running cost)

| Feature | Cost | Notes |
|---|---|---|
| Daily streak + reminder notification | 0 | Local notifications, no server |
| Question of the day | 0 | Picked from the bundled Q&A |
| Certificates | 0 | PDF generated on device |
| News corner (Medium-style articles) | 0 | Markdown articles in a GitHub repo, served as JSON from GitHub Pages; the app fetches and caches them. Same articles cross-post to Medium |
| Newsletter sign-up | 0 | Link to the Substack page from the app (avoid collecting emails inside the app from minors) |
| Mock interview, AI tutor | Paid API | Later, Pro only, with a daily cap |
| Leaderboards, friends | Needs a server | Later; the Render free database expires about 18 Dec 2026 |

## 8. Numbers to watch (Firebase, free)

| Metric | Healthy target |
|---|---|
| Day-1 / Day-7 / Day-30 retention | 35% / 15% / 7% or better |
| Lessons per active user per week | 5+ |
| Paywall view → trial start | 5-10% |
| Trial → paid | 30-50% |
| Store rating | 4.5+ (ask only happy users, after a quiz success) |
| Crash-free users | 99.5%+ |

## 9. Owner decisions still needed

1. Price points (₹49 a month / ₹299 a year / ₹699 lifetime are starting points, lowered on 10 Dec for students).
2. School first or college first for the free track.
3. Whether to add sign-in at all in version 1 (recommended: no).
4. Final name after the trademark check.
