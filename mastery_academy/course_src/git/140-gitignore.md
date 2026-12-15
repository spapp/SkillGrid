---
id: gt-gitignore
title: gitignore and secrets
level: 2
minutes: 14
module: Part 5: Team workflow
---
**`.gitignore`** tells Git which paths to never track—build outputs, dependencies, OS junk, and **secrets**. One committed `.env` with Firebase or Razorpay test keys can end a placement conversation before it starts. Bots scan GitHub within minutes; college lectures on ethics cannot un-leak history.

## Writing gitignore

Patterns per line; `#` comments. Globs: `*.log`, `build/`, `.dart_tool/`. Negation `!important.lock` re-includes an exception.

```bash
# nocheck
cat >> .gitignore << 'EOF'
.env
.env.*
*.jks
node_modules/
build/
.dart_tool/
EOF
git status
```

Root `.gitignore` is standard; nested files ignore per subproject in monorepos.

## Secrets discipline

Never rely on “private repo” alone—repos become public, collaborators join, laptops steal. Use **environment variables** locally; document keys in README as “request from mentor”, not values. If leaked: **rotate key**, remove from history (`git filter-repo` or BFG)—advanced; prevention beats surgery.

| Track | Ignore |
|---|---|
| Source code | `build/`, `dist/` |
| `pubspec.yaml`, `pubspec.lock` (apps) | `.dart_tool/`, `build/` |
| README | `.env`, `serviceAccount.json` |

## Templates

GitHub’s gitignore templates for **Node**, **Dart**, **Android** bootstrap sensible lists—customise for your stack. **Global gitignore** (`core.excludesfile`) for `.DS_Store` on personal Mac without per-repo noise.

> warn: **File already committed** stays tracked after adding to gitignore—use `git rm --cached secret.file` then commit removal.

> tip: Teams often add **pre-commit hooks** (e.g. Husky, `pre-commit` framework) to block commits containing `.env` or failing `flutter analyze`—lightweight convention that saves review time; ask mentor before enabling on shared repo, hooks run on every teammate’s machine after clone.

> note: **`.env.example`** with dummy values helps onboarding without real secrets—common pattern in campus full-stack projects.

## Indian student path

Hackathon API keys in WhatsApp screenshot already bad; keys in **public GitHub** worse. Pair programming rule: who adds gitignore **before** first push gets treated as hero, not nerd. Faculty audits sometimes run **`git log --all -- *.env`** on submission zip—empty result is silent marks you never see posted.

## Large files and LFS

Binaries above host size limit need **Git LFS** or external storage—common for ML weights or promo videos in college fest apps. Track pointer in gitignore patterns for local cache dirs LFS creates; read quota before viva demo video in repo.
## How it works

`.gitignore` patterns apply at **add** time—already tracked files stay tracked until `git rm --cached`. Rules use glob semantics; later lines can negate with `!`. Global ignore (`core.excludesfile`) keeps OS junk (`.DS_Store`) out of every repo on your machine.

## When to use / when not

| Situation | Ignore | Don’t ignore (track) |
|---|---|---|
| Build `build/`, `node_modules/` | Yes | Source and lockfiles you need |
| Local `.env` with secrets | Yes | `.env.example` without secrets |
| IDE settings debatable | Team policy | Shared formatter config sometimes yes |

## Interview angle

“If secret pushed?” → rotate, revoke, notify lead, history rewrite if required, post-mortem. Shows security maturity beyond syntax trivia. **`git check-ignore -v path`** explains which gitignore line matched—debugging “why still untracked?” in lab.

?? gitignore affects? | Remote only | Untracked paths Git will not add* | Committed history erase | Future adds only; not retroactive alone.
?? Secret already in last commit? | Only delete local | rm --cached + new commit; maybe history rewrite* | Ignore file enough | Removal + rotation required.
?? .env.example purpose? | Store production keys | Document required vars without secrets* | Replace gitignore | Onboarding template.

Q: Commit `pubspec.lock` for Flutter app team?
A: **Yes** for applications—reproducible builds; libraries differ—follow team policy; mention you know the debate.
T: Team workflow