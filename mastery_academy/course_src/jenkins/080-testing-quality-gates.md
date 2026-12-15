---
id: jk-test-gates
title: Tests, coverage and gates in CI
level: 2
minutes: 15
module: Part 3: Pipeline as code
---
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
# Jest has no built-in junit reporter: npm i -D jest-junit
JEST_JUNIT_OUTPUT_FILE=junit.xml npx jest --ci --reporters=default --reporters=jest-junit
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