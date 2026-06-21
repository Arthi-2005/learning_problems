# Module 11: Version Control - GIT

## Exercises

Run each PowerShell script to execute the Git exercise:

| # | Exercise | Script | What it does |
|---|----------|--------|-------------|
| 1 | **Git Setup & First Commit** | [`setup-and-commit.ps1`](setup-and-commit.ps1) | Configures user.name/email, inits repo, adds files, commits, adds remote |
| 2 | **Git Ignore** | [`gitignore-exercise.ps1`](gitignore-exercise.ps1) | Creates .log files + logs/ folder, adds .gitignore, verifies they're excluded |
| 3 | **Branching & Merging** | [`branching-merging.ps1`](branching-merging.ps1) | Creates feature branch, adds files, merges to main, deletes branch |
| 4 | **Merge Conflict** | [`merge-conflict.ps1`](merge-conflict.ps1) | Modifies same file on two branches, triggers conflict, resolves it |
| 5 | **Clean Up & Push** | [`cleanup-push.ps1`](cleanup-push.ps1) | Checks state, lists branches, pulls, pushes, deletes stale branches |

## How to Run

Open **PowerShell** in this directory and run:

```powershell
.\setup-and-commit.ps1
```

Or run all exercises in sequence:

```powershell
& ".\setup-and-commit.ps1"
& ".\gitignore-exercise.ps1"
& ".\branching-merging.ps1"
& ".\merge-conflict.ps1"
& ".\cleanup-push.ps1"
```

> ⚠️ `merge-conflict.ps1` is designed to intentionally fail partway through (on the `git merge`) so you can see the conflict. The script then resolves it and continues.

## Git Commands Covered

- `git config` — set identity
- `git init` — create repository
- `git add`, `git commit` — stage and save changes
- `git status`, `git log` — inspect state
- `git branch`, `git checkout -b`, `git branch -d` — branch management
- `git merge` — combine branches
- `git remote add`, `git push`, `git pull` — remote sync
- `.gitignore` — exclude files from tracking

## Sample Output

Each script prints every command before running it:

```
=== Exercise 1: Git Setup & First Commit ===
[Step 1] Setting up Git identity...
Command: git config --global user.name "Jane Doe"
...
```
