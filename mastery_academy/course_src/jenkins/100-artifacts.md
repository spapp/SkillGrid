---
id: jk-artifacts
title: Artifacts, archives and traceability
level: 2
minutes: 13
module: Part 4: SCM integration
---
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