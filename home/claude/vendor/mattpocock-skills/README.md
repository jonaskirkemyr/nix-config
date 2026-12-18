# Vendored: mattpocock/skills

Copied verbatim, unmodified, from https://github.com/mattpocock/skills at commit
`349eb107553f051004ac8fb48323ba4e0e804193` (MIT, see LICENSE next to this file).

| Skill | Upstream path |
|---|---|
| `grilling` | `skills/productivity/grilling` |
| `grill-with-docs` | `skills/engineering/grill-with-docs` |
| `domain-modeling` | `skills/engineering/domain-modeling` |
| `tdd` | `skills/engineering/tdd` |
| `codebase-design` | `skills/engineering/codebase-design` |
| `diagnosing-bugs` | `skills/engineering/diagnosing-bugs` |
| `handoff` | `skills/productivity/handoff` |
| `writing-for-agents` | `skills/productivity/writing-for-agents` |

They call each other by name (`grill-with-docs` needs `grilling` and `domain-modeling`; `tdd` points at
`codebase-design`), so take them as a set. This directory is not linked into `~/.claude`.

To update: clone upstream, diff each directory above against `home/claude/skills/<name>`, read the diff
(it is third-party instructions your agent will follow), then copy and bump the commit here.
