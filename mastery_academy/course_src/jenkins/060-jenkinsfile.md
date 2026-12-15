---
id: jk-jenkinsfile
title: Jenkinsfile structure
level: 2
minutes: 15
module: Part 3: Pipeline as code
---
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

> warn: **`sh """` multiline** (a GString) interpolates `$` in Groovy before the shell sees it—prefer **`sh '''…'''`** so the shell expands variables (safer for secrets), or escape as `\$`.

> tip: Mirror a tiny Jenkinsfile snippet in internship take-home README to show CI awareness even if company uses Actions.

## Interview angle

Walk through **agent → stages → post**. Mention **timeout** and **`disableConcurrentBuilds`** as stability tools—not only speed.

?? checkout scm in Multibranch? | Always main | Uses branch/PR that triggered build* | Skips git | SCM context aware.
?? post { failure { } } runs when? | Always success | Build failed* | Never | Failure hook block.
?? environment block sets? | Git remotes | Env vars for steps* | Jira fields | Pipeline-scoped variables.

Q: Where should secrets go in Jenkinsfile?
A: **Credentials binding** (`withCredentials`)—never plaintext. Covered in Part 5 secrets lesson.
T: Pipeline