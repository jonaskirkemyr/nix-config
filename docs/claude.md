# Claude Code rules and skills

Personal defaults for every repository, on every machine, kept in [`home/claude/`](../home/claude) and
linked into `~/.claude/` by Home Manager ([`home/claude.nix`](../home/claude.nix)). The list of what is
installed is in the [README](../README.md#claude-code-rules-and-skills); this page is about using and
maintaining it.

## How it works

- `home/claude/rules/*.md` become `~/.claude/rules/*.md`. **Rules are always loaded**, so they stay short.
- `home/claude/skills/<name>/` becomes `~/.claude/skills/<name>/`. **Skills load on demand**: only the
  one-line `description` is in context until a skill is used.
- Files are linked one by one, so other rules and skills (a work setup, a plugin) can sit alongside.
  `~/.claude/CLAUDE.md` is deliberately not managed.
- Everything here is a default. A repository's own `CLAUDE.md`, issue forms and PR template win.

## Using them day to day

Two ways to start a skill: type `/<name>`, or just say what you want and Claude picks the skill whose
description matches. Two skills (`grill-with-docs`, `handoff`) are manual only: they never start on their own.

| You are about to... | Say or type | What happens |
|---|---|---|
| start something non-trivial or ambiguous | "grill me on this" (`grilling`) | Rounds of numbered questions, each with a recommended answer. Say yes to accept. It looks facts up itself and ends when no open decision is left. |
| start in a domain-heavy repo | `/grill-with-docs` | The same interview, plus it writes `GLOSSARY.md` and ADRs (in `docs/adr/`) as terms and decisions settle. Files appear only when there is something to write. |
| build a feature | "do this with tdd" | It agrees the test seams with you first, then one red test, one minimal implementation, repeat. |
| chase a bug | describe the symptom, or "diagnose this" (`diagnosing-bugs`) | It builds a fast, deterministic command that fails on exactly this bug *before* theorising, then minimises, ranks hypotheses, fixes and adds the regression test. |
| save your work | `/commit` | Groups changes into small conventional commits, shows the plan, stages by hunk if needed. Never pushes. |
| open a PR | `/pull-request` | Reviews its own diff, runs the checks, writes Summary / Verified / Merge danger. Shows it to you before creating anything; draft by default when unverified. |
| record a problem or idea | "create an issue for ..." (`github-issue`) | Checks for duplicates, learns the repo's issue style and labels, drafts, waits for your OK. Applies `agent-ready` only when the issue meets the bar. |
| stop and continue in a new session | `/handoff what the next session is for` | Writes a dated handoff note to `/tmp` for a fresh agent, pointing at issues and commits instead of repeating them. |
| edit a `CLAUDE.md` or write a skill | "use writing-for-agents" | Keeps steering files to pointers, not essays. |
| design a module boundary | `codebase-design` is pulled in by `tdd`; ask for it by name when the interface shape is the question | Shared vocabulary: deep modules, seams, adapters. |

A typical change: **grill** → agree seams and **tdd** → **commit** small as you go → **pull-request**. A bug
skips the grill: **diagnosing-bugs** → regression test → **commit** → **pull-request**.

### Always-on rules

| Rule | Gist |
|---|---|
| `commits` | Conventional Commits, one concern per commit, refactor before behaviour change, never push unasked |
| `workflow` | grill when ambiguous, plan first, stay scoped, run the project's checks, report honestly |
| `testing` | a regression test for every bug fix (seen failing first), never weaken a test to go green |
| `security` | no secrets in commits, validate at the boundary, authorise next to the data |

## Changing them

1. Edit or add a file under `home/claude/rules/` or `home/claude/skills/<name>/SKILL.md`.
2. `git add` it. Nix ignores untracked files in a git repo, so an unstaged file silently does not exist.
3. Apply: `ujust update-home-manager` (or `home-manager switch --flake ".#$USER"`).
4. Type `/` in Claude Code to confirm the skill is listed. If a change does not show up, start a new session.

Skill frontmatter is YAML. A bare `: ` inside `description:` breaks it; reword or quote the value. Keep
descriptions to one or two sentences saying *when* to use the skill: that line is all that stays in context.

Removing a file from `home/claude/` removes its link at the next switch.

## Updating the vendored skills

`grilling`, `grill-with-docs`, `domain-modeling`, `tdd`, `codebase-design`, `diagnosing-bugs`, `handoff`
and `writing-for-agents` are unmodified copies of [mattpocock/skills](https://github.com/mattpocock/skills)
(MIT). They are pinned to a commit, not auto-updated, because they are instructions your agent will follow.

```bash
cd ~/nix-config/home/claude/vendor/mattpocock-skills
./update.sh            # dry run: prints the upstream diff, changes nothing
./update.sh --apply    # copies upstream over the vendored copies, bumps the commit in README.md
git diff               # read it again
```

Then commit (`chore: update vendored mattpocock/skills to <sha>`), `git add`, and apply as above. Upstream
may rename or remove a skill; the script reports that instead of guessing. To adopt another upstream skill,
copy its directory into `home/claude/skills/`, add a line to `skills.list`, and check what other skills it
calls by name (`grep -r "Skill tool" <dir>`). Anything you change in a vendored copy is overwritten by
`--apply`, so put your changes in your own skill instead.

## Troubleshooting

| Symptom | Likely cause |
|---|---|
| a skill is missing after the switch | the file is not `git add`ed, the session is old, or the frontmatter does not parse |
| the switch aborts with "would be clobbered" | a file of that name already exists in `~/.claude/`. `ujust update-home-manager` backs it up with `-b bak`; otherwise move it aside |
| a rule or skill fights a repo's conventions | by design the repo should win. If a skill does not defer, fix the skill |
| two skills share a name (plugin vs. here) | rename the local one; the name is its directory |
| on the work machine, the commit rule disagrees with the work `CLAUDE.md` | these are personal defaults (English conventional commits, no ticket prefix). Do not apply this module on a machine where another setup owns the conventions |
