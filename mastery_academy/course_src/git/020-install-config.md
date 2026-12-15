---
id: gt-install
title: Install Git and identity config
level: 1
minutes: 13
module: Part 1: Start here
---
Before your first commit, Git must know **who you are** on this laptop. Installations differ—Windows Git for Windows, macOS Xcode CLT or Homebrew, Linux `apt`/`dnf`—but the **identity config** is universal. Campus lab machines often ship Git without your name set; commits then show `student@lab-pc`, which looks unprofessional on a **placement GitHub profile** reviewers actually open.

## Install check

After install, `git --version` should print **2.x** or newer. Ancient lab builds still work for basics, but update when possible—security fixes and better defaults matter on shared college PCs.

| Platform | Typical install |
|---|---|
| macOS | `xcode-select --install` or Homebrew `git` |
| Windows | Git for Windows (includes Git Bash) |
| Linux | `sudo apt install git` (Debian/Ubuntu family) |

## Global identity

Set **name** and **email** once per machine. Use the **same email** as your GitHub account if you want green contribution squares and correct attribution on PRs.

```bash
# nocheck
git --version
git config --global user.name "Priya Sharma"
git config --global user.email "priya.sharma@example.com"
git config --global init.defaultBranch main
```

`init.defaultBranch main` avoids the `master` default that Git 2.x still uses (it changes to `main` only in Git 3.0)—aligns with modern hosting.

## Useful globals for students

**`core.editor`** — pick VS Code or nano so commit messages do not trap you in vim on day one unless you want vim practice. **`credential.helper`** on macOS (`osxkeychain`) or Windows saves HTTPS login sanely. Set **`git config --global pull.rebase false`** (merge on pull) explicitly: `pull.rebase` is unset by default, and with nothing set a `git pull` on diverged branches stops and asks you to choose (“Need to specify how to reconcile divergent branches”). Merge-on-pull keeps campus tutorials predictable until you explicitly learn rebase in Part 6.

View all settings: `git config --global --list`. Per-repo overrides live in `.git/config` without touching global—handy for **college project** vs **personal** email split.

## SSH vs HTTPS

GitHub accepts both. **HTTPS** plus credential helper is fastest for beginners. **SSH keys** (`ssh-keygen -t ed25519`) remove repeated password prompts once `~/.ssh/id_ed25519.pub` is added to GitHub **Settings → SSH keys**. Lab firewalls sometimes block SSH port 22; HTTPS falls back more often on hostel Wi‑Fi.

> warn: **Never commit passwords or PAT tokens** into any repo while practising config. Store personal access tokens in the credential helper or a password manager—not in `setup.sh` you push to GitHub.

> note: `user.email` on commits is **public metadata** in open-source history. Use a noreply GitHub address if you want privacy: `12345678+username@users.noreply.github.com`.

> tip: On shared lab PCs, consider **`git config --global`** only after confirming you are not overwriting a senior’s identity—run `git config --global user.name` first.
## How it works

`git config` writes key-value pairs to `~/.gitconfig` (global) or `.git/config` (local). Git reads **local first**, then global, then system. Identity fields attach to every new commit object at creation time—they are not retroactive unless you rewrite history (avoid on shared repos).

## When to use / when not

| Situation | Prefer | Avoid |
|---|---|---|
| Personal laptop | `--global` name/email | One global email on all employer repos without review |
| College lab PC | Check existing global | Overwriting senior’s identity |
| HTTPS + 2FA on GitHub | Credential helper + PAT | Embedding PAT in remote URL in a pushed script |

## Interview angle

“If Git is not configured?” → commits may be rejected or attributed wrongly; **`git config --list --show-origin`** debugs which file set a value. Mention **global vs local** scope—shows you understand multi-project laptops common in hostels.

?? First command to verify install? | git push | git --version* | git merge | Version check before config.
?? user.email should match GitHub when? | Never | For correct attribution on hosted repos* | Only on Windows | Same identity on host and commits.
?? init.defaultBranch main avoids? | Slower clones | Old default branch name surprises* | All conflicts | Modern default branch naming.

Q: Global or local config for a one-off college assignment email?
A: Use **`git config user.email`** inside that repo only—local scope overrides global for that project without polluting your internship identity elsewhere.
T: Setup