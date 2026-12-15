---
id: jk-ci-why
title: Why CI/CD exists
level: 1
minutes: 14
module: Part 1: Start here
---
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