---
name: commit
description: Turn the current working-tree changes into small, logically separate conventional commits. Use when the user asks to commit, "commit this", or has a mixed set of uncommitted changes that should be split.
---

# Commit

Follow the repository's own commit conventions if it has them (CLAUDE.md, CONTRIBUTING, consistent `git log`),
otherwise the commits rule. Do not push.

1. `git status` and `git diff` (staged and unstaged). Read all of it; do not commit what you have not read.
2. Group the changes by concern: a behaviour change, a refactor that enables it, tests, docs, config,
   formatting. Each group is a commit. Refactors go before the behaviour change they enable.
3. Show the user the planned commits (subject line and files for each) before creating more than one, and
   adjust if they disagree.
4. For each group: stage only its files, or hunks with `git add -p` when a file mixes concerns, then
   `git diff --staged` to confirm exactly what goes in.
5. Run the project's fast checks (build, lint, unit tests; find them in package.json, Makefile, justfile or CI
   workflows) if they are cheap. A commit should not leave the tree broken. If a pre-commit hook blocks the
   commit, fix the cause; do not bypass it.
6. Commit with a conventional message: `type(scope): imperative summary`, why in the body, `Closes #N` in
   the footer of the commit that completes an issue.
7. Finish with `git log --oneline` for the new commits and `git status` to show nothing was left behind.

Stop and ask if the diff contains something that looks like a secret, a generated file, or an unrelated
change that does not belong in any commit.
