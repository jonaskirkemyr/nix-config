---
name: pull-request
description: Prepare and open a pull request with a reviewer-friendly description. Use when the user wants to open a PR, "send this for review", or asks for a PR description.
---

# Pull request

A PR is one reviewable unit: one purpose, a few small commits, and a description that lets the reviewer
decide without reading the whole diff first.

## Before opening
0. Use the repository's own layout if it has one: `.github/pull_request_template.md`, CONTRIBUTING, or the
   shape of recent merged PRs (`gh pr list --state merged --limit 5`). The structure below is the fallback.
1. `git log --oneline origin/HEAD..HEAD` and `git diff origin/HEAD...HEAD`: review your own diff as a
   reviewer would. Remove debug output, unrelated edits and leftover TODOs without an issue.
2. Run the project's build, lint and tests (find them in package.json, Makefile, justfile or CI workflows).
   Note exactly which you ran.
3. If the branch holds more than one purpose, or reads as one giant commit, split it first.

## Description
```
Fixes #<issue>

## What changed
Behaviour, in a few sentences, and the reason for the approach taken. Mention alternatives you rejected
when a reviewer would otherwise ask.

## Verified
- Commands run and their result (`npm test`: 49 passed).
- Manual checks done, with what you observed.
- Before / after where it applies: the failing test run and the passing one, or output or a screenshot of
  the behaviour changing.

## Not verified / needs a human
What you could not check (UI, external system, production data) and what to look at.

## Merge danger
**Door:** one-way or two-way. Two-way means a revert undoes it cleanly. One-way means it migrates data,
publishes an artefact or image, rotates a secret, or changes something outside the repo.
**Blast radius:** one word for what breaks if it is wrong (nothing, one page, one service, every user, the
boot of the machine).

## Notes for the reviewer
Anything surprising: a deliberate omission, a follow-up issue, a risky area.
```

The merge-danger call and the before/after evidence follow the `pr` skill in mattpocock/skills (MIT), which
in turn credits Dex Horthy's `show-me`.
Omit a section that has nothing in it. Never claim a check you did not run.

## Opening
Opening a PR is visible to others: show the title and body to the user and wait for approval. Open it as a
draft when work is incomplete or unverified.

```bash
gh pr create --draft --title "<type(scope): summary>" --body-file <file>
```

Title follows the commit convention. Report the URL when done.
