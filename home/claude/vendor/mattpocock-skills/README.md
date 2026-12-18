# Vendored: mattpocock/skills

Copied verbatim, unmodified, from https://github.com/mattpocock/skills at commit
`349eb107553f051004ac8fb48323ba4e0e804193` (MIT, see LICENSE next to this file).

The skills and where each lives upstream are listed in `skills.list`.

They call each other by name (`grill-with-docs` needs `grilling` and `domain-modeling`; `tdd` points at
`codebase-design`), so take them as a set. This directory is not linked into `~/.claude`.

To update: `./update.sh` shows the upstream diff, `./update.sh --apply` copies it over and bumps the commit
above. Read the diff first: it is third-party instructions your agent will follow.
