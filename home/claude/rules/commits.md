# Commits

Defaults. If the repository documents its own commit or branch conventions (CLAUDE.md, CONTRIBUTING, a
commit template, or a consistent `git log`), follow those instead.

Conventional Commits 1.0: `<type>[(scope)][!]: <description>`.

## Types
`feat` (new behaviour), `fix` (bug), `docs`, `style` (formatting only), `refactor` (no behaviour change),
`perf`, `test`, `build` (deps, build system), `ci`, `chore` (anything else), `revert`.

## Subject
- Imperative mood, lower case after the colon, no trailing period, 72 characters at most.
- Say what the change achieves, not which files moved: `fix: reject empty tokens`, not `fix: update auth.ts`.
- Scope is optional and names the part of the codebase: `feat(api): ...`.

## Body
- Optional. Explain why and the trade-offs; the diff already shows what.
- Breaking change: `!` after the type/scope and a `BREAKING CHANGE:` footer describing the migration.
- Reference issues in a footer: `Closes #12`, `Refs #12`.

## Small commits
- One concern per commit. If the subject needs "and", it is two commits.
- Never mix a refactor with a behaviour change, or formatting with either. Refactor first, so the behaviour
  change is a small readable diff.
- A commit builds and passes tests on its own, and carries the tests for the code it changes.
- Commit when a step works, not at the end of the day. A reviewer should be able to read each commit in
  a couple of minutes.
- Stage deliberately (`git add -p`) and read `git diff --staged` before committing. Unrelated edits go in
  their own commit or are left out.

## Safety
- Do not push, amend published commits, or force-push unless asked.
- Never commit secrets, `.env` files, or generated artefacts.
