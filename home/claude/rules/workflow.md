# Working in any repository

These are defaults; a repository's own CLAUDE.md and conventions win where they differ.

- Read the surrounding code and match its conventions before adding a new pattern.
- For anything larger than a few lines, state the plan first: what changes, in which order, and how it
  will be verified. Each step of the plan should be one commit (see commits.md).
- Keep the change scoped to the task. Note unrelated problems you find instead of fixing them in passing;
  open an issue for them (see the `github-issue` skill).
- Find the project's checks before declaring work done (package.json scripts, Makefile, justfile, CI workflow
  files), run them, and report failures as they are.
- Branches: `<type>/<short-description>`, e.g. `fix/empty-token`, branched from `main`.
- Comments explain why, not what. No TODO without an issue number.
