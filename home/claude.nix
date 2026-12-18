# Personal Claude Code rules and skills, for every repository on every machine.
#
# `recursive = true` links each file individually instead of replacing the whole
# directory, so skills and rules from elsewhere (a plugin, a work setup) can live
# next to these in ~/.claude. CLAUDE.md is deliberately not managed here: it is
# the one file other setups tend to own, and a collision would abort the switch.
#
# These are defaults. Every rule and skill defers to a repository's own
# conventions (its CLAUDE.md, issue forms, PR template, recent history).
{ ... }:

{
  home.file.".claude/rules" = {
    source = ./claude/rules;
    recursive = true;
  };
  home.file.".claude/skills" = {
    source = ./claude/skills;
    recursive = true;
  };
}
