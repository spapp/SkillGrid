# SkillGrid — Jenkins & CI/CD

> **Artifact source** — paste/upload **this whole file** to Claude; do **not** regenerate lesson text.  
> **Built:** 2026-12-10 from `course_src/` via `tool/build_artifact_md.py`  
> **Path:** `docs/artifacts/artifact-06-jenkins-ci.md`

## Publish steps

1. Attach or paste this file into a Claude **Artifact** request.
2. Ask for **tabs/navigation only** (same structure as module map below).
3. Keep all lesson prose, tables, quiz lines, and Q&A verbatim.

6 tabs — Part 1…6

---

## Jenkins & CI/CD (`jenkins`)

Continuous integration, pipelines, agents and Jenkinsfile — gen2 intern depth after git and Jira

**Tabs:** 6 tabs — Part 1…6

### Part 1: Start here

- Why CI/CD exists — `jk-ci-why`
- Pipeline stages and quality gates — `jk-pipeline-model`
### Part 2: Jenkins core

- Jenkins controller and UI — `jk-jenkins-intro`
- Agents, labels and workspaces — `jk-agents`
- Freestyle jobs vs Pipeline jobs — `jk-jobs`
### Part 3: Pipeline as code

- Jenkinsfile structure — `jk-jenkinsfile`
- Steps, parallel and when — `jk-stages`
- Tests, coverage and gates in CI — `jk-test-gates`
### Part 4: SCM integration

- SCM webhooks and branch policies — `jk-scm`
- Artifacts, archives and traceability — `jk-artifacts`
### Part 5: Ecosystem

- GitHub Actions, GitLab CI and Jenkins — `jk-compare-ci`
- Credentials and secrets in CI — `jk-secrets`
### Part 6: Practice

- Intern week CI scenarios — `jk-intern`
- CI/CD practice lab — `jk-practice`

---

## Lessons


---

## [Part 1: Start here] Why CI/CD exists

You learned **git** to share code and **Jira** to track work. **CI/CD** answers the next question: *does this code still build, test, and deploy safely every time we merge?* Indian product teams in Bengaluru, Pune, and Hyderabad treat green pipelines as table stakes—campus capstones that only run `flutter run` on one laptop lose credibility when the demo machine differs from the mentor’s.

## What CI and CD mean

**Continuous Integration (CI)** runs automated **build + test** on every push or pull request—catching compile errors before stand-up. **Continuous Delivery/Deployment (CD)** extends that to **packaged artifacts** and **promotion** to staging or production with approvals. CD does not mean “push straight to prod without humans”; it means release steps are **repeatable scripts**, not Friday-night checklists.

| Term | One-line meaning |
|---|---|
| CI | Integrate often; verify with automation |
| CD (delivery) | Always deployable; human gate to prod |
| CD (deployment) | Auto ship when gates pass (policy choice) |
| Pipeline | Ordered automation steps |

## Mental model

Think of a pipeline as a **factory line** triggered by git events. Developer merges PR → Jenkins or GitHub Actions checks out commit → installs dependencies → runs `npm test` / `mvn verify` / `flutter test` → stores build output → notifies Slack. Failed step blocks promotion—same idea as Jira **Definition of Done**, but enforced by machines.

## How it works

A CI server watches your repository (webhook or polling). On new commit SHA, it spins a **clean workspace**, clones at that SHA, runs declared commands, publishes **logs and artifacts**, and reports status back to the PR. Cache layers speed dependency install; containers pin OS and tool versions so “works on my Mac” becomes “works on agent image `jdk-21`.”

## When to use / when not

| Situation | Use CI | Skip heavy CI |
|---|---|---|
| Team capstone with weekly demos | Yes — at least build + unit tests | — |
| Solo 50-line assignment | Optional local script | Paid Jenkins cluster |
| Production user data | CI + staging deploy | Manual FTP upload |

> warn: **CI does not replace code review.** It catches regressions reviewers miss; red CI with approved PR means process is broken.

> tip: In placements, say “we ran CI on every PR” even if it was **GitHub Actions free tier**—employers care about habit, not brand of server.

## Indian student path

Wire a **GitHub Actions** workflow on your SIH repo before submission week: `on: pull_request` → checkout → install Flutter → `flutter analyze` → `flutter test`. Mention it in viva alongside Jira ticket keys—end-to-end professional story.

## Interview angle

Define CI in **outcomes**: faster feedback, smaller batches, less integration pain. Contrast **pre-CI** (“integration week”) with **post-CI** (minutes to know if main is broken). Mention one failure you fixed because the pipeline turned red overnight.

?? CI primarily gives teams? | Slower releases | Fast automated feedback on each change* | No need for git | Early defect signal.
?? Continuous Delivery usually means? | No human involvement ever | Always releasable with optional manual prod gate* | Only compile | Deployable artifact + controlled promotion.
?? Pipeline triggered by git push mainly ensures? | Marketing sync | Same verification steps every time* | Cheaper cloud | Repeatable builds.

Q: Is Jenkins the only CI tool?
A: No. **GitHub Actions, GitLab CI, CircleCI, Azure DevOps** serve the same role. Jenkins is common in enterprises with **on-prem** agents; startups often use hosted CI.
T: Fundamentals

---

## [Part 1: Start here] Pipeline stages and quality gates

A **pipeline** is not one shell script thrown together—it is **stages** with clear inputs, outputs, and **quality gates** (must pass to continue). Placement interviewers sketch this on whiteboards: Checkout → Build → Test → Scan → Publish. Understanding stages helps you read Jenkins logs and GitHub Actions YAML without panic.

## Typical stage chain

| Stage | Purpose | Fail if |
|---|---|---|
| Checkout | Clone exact commit | SCM auth missing |
| Build | Compile / bundle | Compiler error |
| Unit test | Fast automated tests | Assertion fail |
| Static analysis | Lint, security scan | Policy threshold |
| Package | `.apk`, `.jar`, docker image | Packaging script error |
| Deploy staging | Push to test env | Health check fail |

**Gates** stop the line: failed unit tests should not publish a store build. Teams mark stages **parallel** when independent (lint + unit tests) to save minutes—important when hostel bandwidth is slow but CI runs in cloud.

## Mental model

Data flows **forward**; logs flow **backward** to developers. Artifact repository (or workflow storage) holds binaries **immutable by commit SHA**—rollback means redeploy old artifact, not rebuild from memory.

```groovy
// nocheck
// Declarative idea (Jenkins-style), not a full file
pipeline {
  stages {
    stage('Build') { steps { sh 'npm run build' } }
    stage('Test')  { steps { sh 'npm test' } }
  }
}
```

## How it works

Orchestrators schedule **steps** on agents with labels (`linux`, `docker`, `windows`). Each stage runs in a workspace; **post** blocks run `always`/`failure` hooks for Slack or ticket updates. Declarative pipelines enforce structure; scripted Groovy allows loops—campus teams should start declarative for readability.

## When to use / when not

| Situation | Multi-stage pipeline | Single script |
|---|---|---|
| Mobile app + backend monorepo | Yes — matrix or parallel | — |
| One-file static site | `npm run build` in one job | Overkill Jenkins cluster |
| Regulated releases | Manual approval stage | Auto deploy prod on every green |

> warn: **Skipping tests to green the pipeline** teaches the wrong habit—fix flakes instead of `|| true` everywhere.

> tip: Map each stage to a **Jira status** mentally: Build fail → keep ticket In Progress; deploy staging → Ready for QA.

## Interview angle

Describe **fast feedback**: unit tests early, heavy integration later. Mention **artifact immutability** and **environment parity** (staging should mirror prod topology at smaller scale).

?? Quality gate means? | Optional log | Step that must pass before later stages* | Only for managers | Block promotion on failure.
?? Parallel stages help when? | Steps depend on each other | Independent checks can run together* | Never | Wall-clock time reduction.
?? Artifact tied to commit SHA helps? | Marketing | Roll back by redeploying known binary* | Nothing | Traceable releases.

Q: What is a flaky test?
A: Test that **passes and fails without code change**—often timing or shared state. CI culture fixes or quarantines flakes; ignoring them erodes trust in red builds.
T: Fundamentals

---

## [Part 2: Jenkins core] Jenkins controller and UI

**Jenkins** is an open-source **automation server**—often the CI brain in companies that want **on-prem** control. You may meet Jenkins before GitHub Actions in internship orientations. Learning its vocabulary (controller, job, build, console log) transfers to any CI platform.

## Controller role

The **controller** (formerly “master”) schedules work, stores configuration, serves the web UI, and records build history. It should stay **lightly loaded**—heavy compilation runs on **agents** (workers). A single repurposed college lab PC can host a **controller + one agent** for practice; production separates them.

| UI area | What you do |
|---|---|
| Dashboard | See job health red/green |
| Job config | Triggers, SCM URL, steps |
| Build #N console | Read failing command output |
| Manage Jenkins | Plugins, credentials, nodes |

## Plugins and LTS

Jenkins extends via **plugins** (Git, Pipeline, Docker, Slack). Use **LTS** releases for stability; pin plugin updates before exam season demos. Broken plugin upgrades are a common campus outage story—“CI was green until we updated everything Sunday.”

## How it works

Configuration lives in `JENKINS_HOME` on disk—jobs as XML unless **Configuration as Code** (JCasC) is used. Trigger fires → controller allocates agent → agent executes steps → sends logs back → controller updates job badge. **Blue Ocean** (plugin) offers modern pipeline visualization; classic UI still appears in many enterprises.

## When to use / when not

| Situation | Jenkins | Hosted CI |
|---|---|---|
| Company data cannot leave VPC | On-prem Jenkins agents | — |
| Personal GitHub OSS capstone | — | GitHub Actions free minutes |
| Mixed Windows + Mac mobile builds | Labelled agents | Mac cloud minutes costly |

> warn: **Do not run production Jenkins without auth** on public internet—ransomware and crypto miners target open Jenkins.

> note: This course teaches **concepts** portable to Actions/GitLab; install Jenkins locally only if your laptop has RAM headroom (Docker compose is fine).

## Indian student path

If college provides Jenkins URL, **read one failed build log** before asking mentor—copy the last 20 lines and the stage name. Shows maturity in T&P workshops.

## Interview angle

Position Jenkins as **orchestrator + plugin ecosystem + self-hosted option**. Contrast with SaaS CI: you operate upgrades and agents; you gain VPN-friendly builds.

?? Jenkins controller mainly? | Compiles all code itself | Schedules jobs and stores config* | Hosts git | Orchestration hub.
?? Heavy compile should run on? | Controller only | Agents / workers* | Developer laptop only | Distributed load.
?? Build console log used for? | Design mocks | Find which command failed* | Billing | Debug CI failures.

Q: Jenkins vs Maven?
A: **Maven** builds Java projects; **Jenkins** runs Maven (or any command) on events. CI wraps build tools, replaces them.
T: Jenkins

---

## [Part 2: Jenkins core] Agents, labels and workspaces

**Agents** (nodes) are machines Jenkins uses to run builds. **Labels** route jobs: `docker && linux` for containerized backend, `macos && xcode15` for iOS archive jobs. Mislabelled jobs sit **queued forever**—a common internship “CI broken” ticket that is just wrong label expression.

## Permanent vs ephemeral agents

| Type | Behaviour | Good for |
|---|---|---|
| Static VM agent | Always connected | Dedicated build server |
| SSH agent | Controller connects on demand | Lab machines |
| Cloud agent (K8s/EC2) | Spin up per build | Cost control, scale |

Each build gets a **workspace** directory—usually wiped or unique per build to avoid dirty state. **Do not assume files survive** between builds except what you **archive** or push to artifact store.

## Agent mechanics

Agent JVM connects to controller via **JNLP** or SSH inbound. Controller sends steps; agent streams log lines back. Tooling (JDK, Node, Flutter) must be **preinstalled** on agent or brought via Docker agent template—CI fails fast when `flutter: command not found`.

```bash
# nocheck
# Illustrative: agent must have tool on PATH or use container
which java
java -version
```

## How it works

Job declares `agent { label 'linux' }` (Declarative) or `node('linux')` (Scripted). Executor count limits parallel builds per agent—saturating executors queues other jobs. **Flyweight tasks** (some orchestration) run on controller; avoid heavy work there by policy.

## When to use / when not

| Situation | Label strategy | Anti-pattern |
|---|---|---|
| Android + backend monorepo | `android-sdk` vs `node-20` labels | One Windows XP agent for everything |
| Dockerized build | `docker` agent with image pin | Latest `:latest` image changing weekly |
| Secret signing keys | Dedicated locked-down agent | Keys on every shared lab PC |

> warn: **Shared agents with leftover files** cause flaky builds—use clean checkout or ephemeral workers.

> tip: Interview line: “We used labelled agents so mobile and API pipelines did not fight for the same JDK version.”

## Interview angle

Explain **executor queue**, **labels**, and **why clean workspace** matters. Mention **infrastructure as code** for agent images (Dockerfile) aligning with reproducible builds.

?? Agent labels used to? | Decorate UI | Route jobs to capable machines* | Encrypt logs | Match job requirements.
?? Workspace per build should be? | Shared forever | Isolated / cleaned for reproducibility* | Manual USB | Avoid cross-build pollution.
?? Job queued with no agent match? | Runs anyway | Waits until labelled agent free* | Deletes repo | Label mismatch blocks start.

Q: Can one machine be controller and agent?
A: Yes for **learning**; **production** separates roles so compile load does not take down the UI and scheduler.
T: Jenkins

---

## [Part 2: Jenkins core] Freestyle jobs vs Pipeline jobs

Jenkins supports **Freestyle** jobs (UI-defined steps) and **Pipeline** jobs (`Jenkinsfile` in git). New projects should default to **Pipeline as code** so config is reviewed in PRs like application source. You still see Freestyle in legacy campus servers—know how to read both without fear.

## Freestyle snapshot

Configure SCM URL, branch, build triggers, then **Build Steps** (shell, Maven, Gradle). Fast to click together for a demo; hard to **version** and duplicate across repos. Good for one-off maintenance scripts under faculty admin.

## Pipeline snapshot

Pipeline job points at repo + `Jenkinsfile` path. Changes ride with feature branches—`Jenkinsfile` update can add a test stage in same PR as code. **Multibranch Pipeline** auto-discovers branches and PRs—matches GitHub Flow from the git course.

| Style | Pros | Cons |
|---|---|---|
| Freestyle | Quick UI setup | Drift, no PR review |
| Declarative Pipeline | Structured, readable | Groovy learning curve |
| Scripted Pipeline | Flexible loops | Easier to write unmaintainable Groovy |

## How it works

Freestyle stores XML in Jenkins home. Pipeline loads `Jenkinsfile` from SCM at run start—**Replay** and **Edit** in UI are escape hatches but bypass git audit if abused. Shared libraries factor common Groovy into `@Library` imports for enterprise DRY.

## When to use / when not

| Situation | Choose | Avoid |
|---|---|---|
| Capstone with team git reviews | Multibranch Pipeline | Secret freestyle on controller only |
| One-time data migration | Freestyle cron | Rewriting entire org in freestyle |
| Polyglot monorepo | Pipeline with parallel stages | 40 separate freestyle jobs manually synced |

> warn: **Editing Pipeline in UI** without committing trains bad habits—commit `Jenkinsfile` changes to git.

> tip: Compare to **Jira workflow**: Freestyle = admin clicks; Pipeline = workflow exported as code.

## Interview angle

Argue for **pipeline as code**: traceability, peer review, rollback. Mention you have read a failing **stage** block in `Jenkinsfile` and matched it to console output.

?? Pipeline as code means? | Jenkinsfile in git reviewed in PRs* | Only UI clicks | No versioning | Config travels with source.
?? Multibranch Pipeline auto? | Deletes git branches | Discovers branches/PRs to run* | Skips tests | SCM-driven job creation.
?? Freestyle best today for? | All greenfield apps | Legacy / one-off maintenance* | Mobile only | Quick non-versioned tasks.

Q: Declarative vs Scripted Pipeline?
A: **Declarative** enforces structure (`pipeline { stages { } }`)—preferred start. **Scripted** is full Groovy for complex control flow—use when declarative cannot express need.
T: Jenkins

---

## [Part 3: Pipeline as code] Jenkinsfile structure

The **Jenkinsfile** lives in your repository root (or path configured in job). It is Groovy **Declarative Pipeline** syntax defining **agent**, **stages**, **steps**, and **post** actions. Treat it like application code: lint mentally, review in PR, keep stages small.

## Minimal declarative example

```groovy
// nocheck
pipeline {
  agent { label 'linux' }
  options { timeout(time: 30, unit: 'MINUTES') }
  environment {
    CI = 'true'
  }
  stages {
    stage('Checkout') {
      steps { checkout scm }
    }
    stage('Build') {
      steps { sh 'npm ci && npm run build' }
    }
  }
  post {
    failure {
      echo 'Notify team — build failed'
    }
  }
}
```

`checkout scm` uses job’s SCM definition—Multibranch supplies correct branch automatically.

## Key directives

| Directive | Role |
|---|---|
| `agent` | Where pipeline runs |
| `environment` | Key/value env vars |
| `parameters` | User inputs at run time |
| `triggers` | cron, poll SCM |
| `tools` | Auto-install JDK/Maven if configured |
| `when` | Conditional stage execution |

## How it works

Jenkins parses Jenkinsfile Groovy into an **execution graph**. Each `sh` step runs in agent shell; failures throw and mark stage red unless `catchError` used intentionally. **Blue/Green** deploy patterns appear as later stages with manual `input` step for approval.

## When to use / when not

| Situation | Pattern | Pitfall |
|---|---|---|
| PR builds only | `when { branch 'PR-*' }` or multibranch | Running full deploy on every feature push |
| Monorepo | `dir('api') { ... }` stages | One giant stage hiding which service failed |
| Long tests | `parallel` stages | Unbounded parallel blowing RAM on agent |

> warn: **`sh '''` multiline** with unescaped `$` interpolates Groovy—use `"""` carefully or escape dollars in shell.

> tip: Mirror a tiny Jenkinsfile snippet in internship take-home README to show CI awareness even if company uses Actions.

## Interview angle

Walk through **agent → stages → post**. Mention **timeout** and **`disableConcurrentBuilds`** as stability tools—not only speed.

?? checkout scm in Multibranch? | Always main | Uses branch/PR that triggered build* | Skips git | SCM context aware.
?? post { failure { } } runs when? | Always success | Build failed* | Never | Failure hook block.
?? environment block sets? | Git remotes | Env vars for steps* | Jira fields | Pipeline-scoped variables.

Q: Where should secrets go in Jenkinsfile?
A: **Credentials binding** (`withCredentials`)—never plaintext. Covered in Part 5 secrets lesson.
T: Pipeline

---

## [Part 3: Pipeline as code] Steps, parallel and when

**Stages** group **steps** for UI and logs. Use **`parallel`** to run independent checks simultaneously; use **`when`** to skip deploy on forked PRs from strangers. Readable pipelines name stages after outcomes (“Unit tests”) not commands (“sh maven”).

## parallel example

```groovy
// nocheck
stage('Verify') {
  parallel {
    stage('Lint') {
      steps { sh 'npm run lint' }
    }
    stage('Unit') {
      steps { sh 'npm test' }
    }
  }
}
```

Failure in one parallel branch fails the parent stage unless isolated with `catchError` (use sparingly).

## when conditions

```groovy
// nocheck
stage('Deploy staging') {
  when {
    branch 'main'
  }
  steps {
    sh './deploy-staging.sh'
  }
}
```

Combine `branch`, `tag`, `changelog` predicates for release discipline. **Change request** builds (PRs) often run tests only—no deploy keys on untrusted forks.

## How it works

Jenkins schedules parallel stages on same agent unless each nested stage declares its own agent—resource contention can slow perceived gains. `input` step pauses pipeline for human approval—useful for production deploy in regulated teams; annoying if overused on campus projects.

## When to use / when not

| Situation | parallel | Sequential |
|---|---|---|
| Lint + unit tests | Yes | — |
| Deploy prod after integration test | — | Yes |
| Database migration + app deploy | Ordered with backup stage | parallel risky |

> warn: **Deploy from PR pipelines** on public repos risks secret exfiltration—use `pullRequest` trust policies or run deploy only on `main`.

> tip: Name stages exactly how you will speak in stand-up: “Integration tests red” not “Stage 4 red.”

## Interview angle

Explain **fail-fast** ordering: cheap checks before Docker image push. Describe guarding **production** with branch + approval + credential scope.

?? parallel stages fail behavior? | Ignores failures | One failed branch fails parent* | Auto retries | Standard fail-fast.
?? when { branch 'main' } on deploy? | Runs on all branches | Only main matches* | Skips tests | Branch gate pattern.
?? input step in pipeline? | Deletes build | Waits for human approval* | Speeds CI | Manual gate.

Q: catchError in pipeline?
A: Marks step unstable or continues pipeline—use for **non-blocking** checks (e.g. optional lint). Misuse hides real failures.
T: Pipeline

---

## [Part 3: Pipeline as code] Tests, coverage and gates in CI

CI value collapses if tests are **missing**, **flaky**, or **ignored**. Quality **gates** turn policy into red builds: minimum coverage, zero critical Sonar issues, or “integration suite must pass before Docker push.” Link gates to **Jira Definition of Done** and **PR merge rules** from the git course.

## Test pyramid in pipelines

| Layer | Speed | CI placement |
|---|---|---|
| Unit | Seconds | Every PR |
| Integration | Minutes | PR + nightly |
| E2E UI | Slow | Nightly / pre-release |

Run fast tests first in Jenkinsfile; schedule heavy suites on **cron** triggers (`H 2 * * *`) so noon pushes stay snappy for classmates in different time zones.

## Reporting in Jenkins

Test steps can publish **JUnit XML** (`junit 'target/surefire-reports/*.xml'`) and trends in UI. Coverage plugins (JaCoCo, Istanbul) visualize drift. Even without plugins, **fail build on non-zero test exit code**—`sh 'npm test'` without `|| true`.

```bash
# nocheck
npm test -- --ci --reporters=default --reporters=junit --outputFile=junit.xml
```

## How it works

Test runner returns exit code; Jenkins marks stage failed. **Unstable** builds (yellow) mean tests failed but job configured continue—avoid for student projects. **Quality gate** in SonarQube waits for server webhook—pipeline hits “Quality Gate” stage polling status.

## When to use / when not

| Situation | Gate | Skip |
|---|---|---|
| Capstone with QA friend | PR must pass tests | — |
| Exploratory spike branch | Optional CI workflow | Blocking deploy gate |
| 80% coverage mandate | Measure + fail under threshold | Fake tests hitting only getters |

> warn: **`continue-on-error: true` in Actions** or `catchError` everywhere mirrors “green build, broken product.”

> tip: Store **test report artifacts** even on failure—debugging flaky hostel-only failures needs logs.

## Indian student path

Add **one failing assertion** on purpose in a branch; verify CI blocks merge—then fix. Screenshot red build for viva “process” slide.

## Interview angle

Discuss **flaky test handling** (quarantine, retry policy with limits) and **coverage as guide not goal**. Mention shift-left: catching bug in CI cheaper than production pager.

?? CI should run fast unit tests? | Only yearly | On every meaningful change* | Never | Early feedback loop.
?? junit step in Jenkins? | Sends email only | Publishes test report from XML* | Replaces tests | Surfaces failures in UI.
?? Quality gate failure should? | Auto ignore | Block release until fixed* | Delete repo | Enforce policy.

Q: Difference between build failure and unstable?
A: **Failure** (red) stops promotion per policy; **unstable** (yellow) signals test issues but job may continue—know your team’s meaning before merging.
T: Quality

---

## [Part 4: SCM integration] SCM webhooks and branch policies

Pipelines should run because **git events** happened—not because someone forgot to click Build. **Webhooks** notify Jenkins when you push or open a PR; **branch policies** on GitHub/GitLab require green checks before merge. This closes the loop between git, Jira, and CI.

## Triggers compared

| Trigger | Mechanism | Latency |
|---|---|---|
| Webhook | Host calls Jenkins URL on push | Seconds |
| SCM polling | Jenkins asks git every N minutes | Minutes |
| Manual | User clicks Build Now | On demand |
| cron | `H H * * *` nightly | Scheduled |

Prefer **webhooks**; polling wastes resources and delays feedback during hackathon crunch.

## Multibranch and PRs

**Multibranch Pipeline** scans repo, creates job per branch, discovers PRs via org credentials. `Jenkinsfile` on PR branch controls CI for that PR—policy: PR must update pipeline when adding new test folder.

```bash
# nocheck
# GitHub webhook delivery: push event payload includes commit SHA and ref
# Jenkins maps ref heads/feature/x to corresponding branch job
```

## How it works

Git host signs webhook (secret token); Jenkins plugin validates and enqueues build with parameters (`GIT_COMMIT`). **Lightweight checkout** fetches only needed commit depth for speed. **Merge commit** builds for PRs simulate integration result—GitHub Actions `pull_request` similar.

## When to use / when not

| Situation | Webhook + required check | Polling only |
|---|---|---|
| Active team repo | Yes | — |
| Air-gapped lab | Scheduled poll if no inbound URL | — |
| Fork PR from internet | Restrict secrets; workflow-only tests | Full deploy keys |

> warn: **Expose Jenkins without authentication** to receive webhooks on public internet—use reverse proxy, auth, and IP allowlists where possible.

> tip: Put issue key in branch name `feature/PROJ-55-otp`—ties Jira, git, and CI build display name.

## Interview angle

Describe **required status checks** protecting `main`. Explain difference between **build on branch tip** vs **merge preview** for PRs.

?? Webhook vs polling? | Polling is always faster | Webhook pushes event to CI* | Same thing | Event-driven lower latency.
?? Multibranch Pipeline creates? | One job total | Jobs per branch/PR discovered* | No SCM | Dynamic job matrix.
?? Required GitHub check means? | Optional decoration | Merge blocked until CI success* | Deletes branch | Policy enforcement.

Q: Build every commit or squash merge only?
A: **CI on each push** to PR branch catches mistakes early; **main** builds after merge validate integrated line—teams often do both.
T: Integration

---

## [Part 4: SCM integration] Artifacts, archives and traceability

**Artifacts** are outputs CI keeps after the workspace is wiped—APKs, JARs, HTML coverage reports, Docker image digests. **Traceability** means artifact **#42** maps to **git SHA** and **Jira release**—audit and rollback depend on this chain.

## archiveArtifacts pattern

```groovy
// nocheck
stage('Package') {
  steps {
    sh 'flutter build apk --release'
    archiveArtifacts artifacts: 'build/app/outputs/**/*.apk', fingerprint: true
  }
}
```

**Fingerprinting** tracks which downstream jobs consumed which file—advanced campus teams mirror enterprise vocabulary in reports.

## Retention and storage

Jenkins keeps artifacts per **discard policy**—disk fills on small college servers if you archive `node_modules`. Store large binaries in **Nexus**, **Artifactory**, or cloud storage; Jenkins stores pointer + metadata.

| Artifact | Typical retention |
|---|---|
| PR debug APK | Days |
| Release bundle | Months/years |
| Test reports | Weeks |

## How it works

`archiveArtifacts` copies from workspace to `JENKINS_HOME` job builds directory; URL serves via Jenkins with permission checks. **Immutable tags** in git (`v1.2.0`) align with promoted artifact—CD pipeline promotes same bits, not rebuild from memory.

## When to use / when not

| Situation | Archive | Skip |
|---|---|---|
| QA installs build from CI link | Yes | — |
| Every intermediate `.o` file | — | Bloat |
| Public fork PR | Test logs only | Signing keys or prod bundles |

> warn: **Artifacts may contain secrets** if build packed `.env`—use `.gitignore` and scan steps.

> tip: Release notes from Jira fixVersion + git log between tags impresses mentors.

## Interview angle

Explain **promotion model**: same artifact from staging to prod with approval—no rebuild between environments when possible (parity).

?? archiveArtifacts purpose? | Delete workspace | Keep build outputs after run* | Replace git | Persist binaries/reports.
?? Fingerprinting helps? | Color UI | Track artifact usage downstream* | Nothing | Provenance chain.
?? Map artifact to git SHA for? | Marketing | Rollback and audit* | SEO | Traceable releases.

Q: Jenkins artifact vs Docker registry image?
A: Registry stores **container images** with tags; Jenkins may **build and push** there—artifact store vs registry are complementary, not identical.
T: Integration

---

## [Part 5: Ecosystem] GitHub Actions, GitLab CI and Jenkins

You will not use Jenkins everywhere—**GitHub Actions** and **GitLab CI** share the same mental model: **trigger → job → steps → artifacts**. Comparing them helps you read employer docs on day one and choose wisely for campus repos on github.com.

## Side-by-side

| Concept | Jenkins | GitHub Actions | GitLab CI |
|---|---|---|---|
| Config | Jenkinsfile (Groovy) | `.github/workflows/*.yml` | `.gitlab-ci.yml` |
| Runners | Agents | `runs-on` hosted/self-hosted | GitLab runners |
| Secrets | Credentials plugin | Repo/org secrets | CI variables masked |
| UI | Jenkins dashboard | Checks tab on PR | Pipelines in GitLab |
| Hosting | Self-hosted typical | GitHub SaaS | GitLab.com or self |

## Actions workflow sketch

```yaml
# nocheck
# .github/workflows/ci.yml
name: CI
on: [pull_request, push]
jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: npm ci && npm test
```

**Reusable workflows** and **caches** mirror Jenkins shared libraries and layer caching—syntax differs, idea same.

## How it works

Actions runners pull your repo, execute container or shell steps, report **check run** to PR. GitLab CI jobs map to stages with `needs:` DAG. Jenkins shines when **many plugins + on-prem agents + custom VPC** integrate; Actions shines for **OSS on GitHub** with zero server ops.

## When to use / when not

| Situation | Prefer | Reason |
|---|---|---|
| College project on github.com | Actions | Free tier, PR checks native |
| Company Jenkins already paid | Jenkins | Sunk ops knowledge |
| Self-hosted git on campus LAN | Jenkins or GitLab self-hosted | Network boundaries |

> warn: **Copy-paste workflow YAML** without pinning action SHAs (`@v4`) risks supply-chain surprises—pin versions in serious projects.

> tip: Learn **one** CI deeply (Actions) plus **Jenkins vocabulary**—interviews often ask Jenkins even if team migrates away.

## Interview angle

Say: “Same pipeline stages; different config language and runner hosting.” Mention migrating freestyle Jenkins to Actions YAML as industry trend—not Jenkins bashing.

?? GitHub Actions config lives in? | Jenkins home XML | .github/workflows YAML* | Jira | Version-controlled workflows.
?? Jenkins typical strength? | Only mobile builds | On-prem agents + plugin ecosystem* | No UI | Enterprise self-hosted CI.
?? Concept shared by all CI? | Replace git | Automated stages on repo events* | Only Jenkins | Event-driven verification.

Q: Can Jenkins run GitHub Actions?
A: Different engines—some orgs **mirror** logic both places during migration; pick one source of truth per repo.
T: Ecosystem

---

## [Part 5: Ecosystem] Credentials and secrets in CI

CI needs **secrets**—API keys, store signing certs, database passwords for staging deploy. **Leaked secrets in logs** end internships and trigger campus incidents. Jenkins **Credentials** binding and GitHub **encrypted secrets** exist so values never appear in `Jenkinsfile` plaintext or fork PR logs.

## Jenkins credentials binding

```groovy
// nocheck
withCredentials([string(credentialsId: 'staging-api-key', variable: 'API_KEY')]) {
  sh 'curl -H "Authorization: Bearer $API_KEY" https://staging.example/health'
}
```

Masking plugins redact known patterns in console—but **prevent** echoing secrets via `set +x` discipline and avoid `printenv` in shared pipelines.

## Scope and forks

| Risk | Mitigation |
|---|---|
| Fork PR exfiltrates secret | Do not pass secrets to untrusted PR workflows |
| Secret in git history | Rotate key; git filter—prevention beats cleanup |
| Shared lab Jenkins | Per-team credential domains |

GitHub Actions: `secrets.CI_TOKEN` unavailable to workflows from forks unless `pull_request_target` (dangerous if misused)—default **safe: no secrets on external PRs**.

## How it works

Jenkins stores secrets encrypted with server master key—backup `JENKINS_HOME` protects key material. Rotation means update credential + redeploy pipelines. **OIDC to cloud** (AWS/GCP) avoids long-lived keys—advanced topic for cloud-computing graduates.

## When to use / when not

| Situation | Secret store | Anti-pattern |
|---|---|---|
| Deploy to staging | CI credential | `export KEY=...` in Jenkinsfile |
| Public class demo | Mock service | Real prod DB password |
| Signing mobile release | HSM or locked agent | Commit keystore to git |

> warn: **Employer names in public SkillGrid courses** already scrubbed—treat PAT tokens same: never commit.

> tip: Interview story: “Secrets rotated when teammate left”—shows ops maturity.

## Interview angle

Explain **least privilege** tokens (read-only CI vs deploy role). Mention **never logging env** and **separate staging/prod** credentials.

?? withCredentials purpose? | Speed builds | Inject secrets without plaintext in file* | Delete jobs | Safe secret access in steps.
?? Fork PR + secrets default safe pattern? | Give all secrets | Run tests without deploy secrets* | Skip CI | Untrusted code isolation.
?? Secret committed to git fix? | Ignore | Rotate credential and purge history* | Rename file | Assume compromise.

Q: Environment variables in Jenkinsfile safe?
A: Safe if values come from **credentials/parameter** store—not literals in git.
T: Security

---

## [Part 6: Practice] Intern week CI scenarios

First internship month repeats patterns: **red build on main**, **queued forever**, **passes locally fails CI**, **deploy without ticket**. These scenarios tie **Jira status**, **git branch**, and **Jenkins stage** together—the story employers expect when you say you “know DevOps basics.”

## Scenario A — main is red

Symptom: Slack says `main #184 failed`. Steps: open build → read **first error in console** (not last)—often compile, not deploy. Identify commit author via git blame; pair if needed. **Revert** bad merge or forward-fix with PR; do not silence tests.

## Scenario B — stuck in queue

Symptom: job pending 40 minutes. Check **agent offline**, **label mismatch**, **executor count**. Ping admin only after verifying label in Jenkinsfile matches available node. Campus parallel builds saturate one agent quickly.

## Scenario C — flaky test

Symptom: same commit passes on retry. Capture log; open ticket with **flakes** label; quarantine test or fix timing; avoid disabling entire stage. Mention in retro—Agile lesson from Jira course.

## Scenario D — release with Jira

Symptom: release `v2.3` tonight. Verify **fixVersion** issues closed, **changelog** from git tag range, **artifact** promoted from staging pipeline, **manual approval** stage signed. Update Confluence release page if team uses it.

## How it works

Each scenario exercises **feedback loop**: detect → localize stage → fix in git → CI green → Jira transition. Automation shortens detect/localize; humans still decide product risk.

## When to use / when not

| Situation | Follow runbook | Improvise |
|---|---|---|
| Production incident | Escalate + revert | Experiment on prod |
| Class project | Document in README | Hide red builds |
| Security alert in dependency scan | Patch + new build | Ignore CVE |

> warn: **Never disable branch protection** because CI is “annoying”—fix pipeline or tests.

> tip: Keep a personal **three-line template** Slack update: what failed, stage, next action.

## Interview angle

Tell **STAR** story: red build before demo, you read console, fixed dependency lockfile, PR merged, build green in 25 minutes—without blaming individuals.

?? First step on red main build? | Delete job | Read console for failing stage/command* | Reinstall OS | Localize failure.
?? Label mismatch symptom? | Instant fail | Job queued with no agent* | Green build | Waiting for matching worker.
?? Flaky test culture fix? | Retry forever | Fix or quarantine test* | Disable all tests | Restore trust in CI.

Q: Who owns CI failures?
A: **Entire team**—author fixes by default; on-call rotation in mature teams; faculty mentor in campus analogy.
T: Workplace

---

## [Part 6: Practice] CI/CD practice lab

Apply the toolchain end-to-end: **Jira ticket → branch → CI config → green check → Done**. Use a small Node, Python, or Flutter repo you already have from SkillGrid courses. Timed 90-minute drill builds interview confidence.

## Lab A — GitHub Actions baseline (recommended)

1. Create issue `SKILL-CI-1` on paper (or campus Jira sandbox): “Add CI workflow.”
2. Branch `feature/SKILL-CI-1-ci`.
3. Add `.github/workflows/ci.yml` running install + test + lint.
4. Open PR; verify check appears; fix intentional failure.
5. Squash merge; confirm `main` workflow runs.

## Lab B — Read a Jenkinsfile

Given a declarative file with Build/Test/Archive stages, answer: which stage fails if `npm test` exits 1? What does `post { always { cleanWs() } }` imply? No Jenkins install required—reading skill matters.

## Lab C — Traceability table

Fill for your repo:

| Jira key | Branch | Commit SHA | CI run URL | Artifact (if any) |
|---|---|---|---|---|
| SKILL-CI-1 | feature/... | abc1234 | (link) | — |

## Solutions

**Lab A sample workflow** (Node example):

```yaml
# nocheck
name: CI
on:
  pull_request:
  push:
    branches: [main]
jobs:
  verify:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
        with:
          node-version: "20"
      - run: npm ci
      - run: npm test
      - run: npm run lint --if-present
```

**Lab B answers:** Test stage fails; `always` post runs even on failure—workspace cleanup for next build.

**Lab C:** Any row linking ticket → merge commit → green check satisfies the exercise; mentor may ask verbally in viva.

> warn: Do not store **signing keys** in workflow files during lab—use mock build only.

> tip: Screenshot PR checks page for placement portfolio (redact repo name if private).

## How it works

Practice encodes **habit loops** recruiters probe: automation definition in git, failing forward, traceability. Repeated drills reduce “CI magic” anxiety in onboarding week.

## When to use / when not

| Situation | Complete lab | Defer |
|---|---|---|
| Before DevOps interview | A + C | — |
| No github account | Lab B on sample Jenkinsfile in repo | Actions-specific A |
| Team already has CI | Extend with one new stage | Rebuild from zero |

?? PR checks should run on? | Only main | Pull request and often main after merge* | Never | Catch bugs pre-merge.
?? Traceability table links? | Only git | Ticket, branch, SHA, CI run* | Only Jira | End-to-end story.
?? Test failure in CI should? | Merge anyway | Block merge until fixed* | Delete workflow | Quality gate.

Q: Jenkins required for this lab?
A: No—**Lab A uses Actions**; Jenkins lessons supply vocabulary for enterprises. Optional: import same stages into Jenkinsfile on local Docker Jenkins.
T: Practice

Q: Minimum viable CI for capstone?
A: **Install deps + static analysis + unit tests** on every PR—deploy staging optional second milestone.
T: Practice
