---
name: github-issue
description: Draft and file a well-formed GitHub issue (bug, feature or task) with the gh CLI. Use when the user wants to report a bug, propose a feature, record a follow-up or unrelated problem found along the way, or asks to "create an issue".
---

# GitHub issues

An issue must let someone who was not in this conversation understand the problem, reproduce it or judge
the request, and know when it is done. Draft first, show the draft, and only create it once the user
agrees: filing an issue is visible to others and notifies people.

## 1. Check first
- `gh issue list --search "<keywords>" --state all` — link or extend an existing issue instead of
  duplicating it.
- Learn the repository's house style before writing: `.github/ISSUE_TEMPLATE/`, `gh label list` (use only labels
  that exist), and the titles, labels and sections of a few recent issues (`gh issue list --state all --limit 10`,
  `gh issue view <n>`). Match them; the layout below is the fallback.

## 2. Title
Specific and searchable, under 70 characters, no type prefix (labels carry that). Name the symptom or the
outcome: `Login fails with 500 when the email contains a plus sign`, not `Login bug`.

## 3. Body by type

**Bug**
- Summary: one or two sentences.
- Steps to reproduce: numbered, minimal, copy-pasteable commands or inputs.
- Expected vs actual behaviour.
- Environment: version/commit, OS, relevant tool versions.
- Evidence: trimmed log or stack trace in a fenced block. Strip secrets, tokens and personal data.
- Impact: who is affected and whether there is a workaround.

**Feature**
- Problem or motivation: what is hard or impossible today, and for whom.
- Proposal: what it should do from the user's point of view. Leave implementation out unless it is
  the point.
- Alternatives considered, and why not.
- Acceptance criteria: a checklist of observable outcomes.

**Task / chore**
- Goal: why this is worth doing.
- Scope: what is in, and what is explicitly out.
- Done when: a checklist.

## 4. Written for whoever picks it up
The reader may be another person or a coding agent with no memory of this conversation. Name the files and
lines, say what you observed and how, separate confirmed facts from guesses, and make acceptance criteria
something a command or a click-through can check. If the repository has an `agent-ready` label (check
`gh label list`), apply it only when the cause is located, the files are named, the acceptance criteria are
checkable by running something, and no question for a human is still open. Otherwise leave it off and say
what is missing. Never apply labels that mean an agent is already working on it.

## 5. Size
An issue should fit in one pull request made of a few small commits. If the work is larger, make an
umbrella issue with a task list and a separate issue per piece.

## 6. Create
Write the body to a temp file, so quoting and newlines survive:

```bash
gh issue create --title "<title>" --body-file <file> --label <label>
```

Report the URL back. Reference it from commits (`Closes #N`) and the pull request.
