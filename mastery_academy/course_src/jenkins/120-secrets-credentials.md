---
id: jk-secrets
title: Credentials and secrets in CI
level: 3
minutes: 14
module: Part 5: Ecosystem
---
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