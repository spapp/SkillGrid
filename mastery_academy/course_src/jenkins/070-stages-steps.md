---
id: jk-stages
title: Steps, parallel and when
level: 2
minutes: 14
module: Part 3: Pipeline as code
---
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

?? parallel stages fail behavior? | Ignores failures | One failed branch fails parent* | Auto retries | Parent fails; other branches keep running unless failFast true or parallelsAlwaysFailFast().
?? when { branch 'main' } on deploy? | Runs on all branches | Only main matches* | Skips tests | Branch gate pattern.
?? input step in pipeline? | Deletes build | Waits for human approval* | Speeds CI | Manual gate.

Q: catchError in pipeline?
A: Catches the error and continues the pipeline; by default the build result is still **FAILURE**. Pass `buildResult: 'UNSTABLE', stageResult: 'UNSTABLE'` or use `warnError` / `unstable` for **non-blocking** checks (e.g. optional lint). Misuse hides real failures.
T: Pipeline