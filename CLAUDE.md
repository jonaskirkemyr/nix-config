# nix-config

Standalone Home Manager configuration — user environment (shell, prompt, git, terminal config, CLI tools) as code. Full details, the four-layer table, and the "what lives here vs. the image" rule are in the README — read that first.

## Relationship to bluebuild

This repo is **layer 2** of a four-layer setup. **Layer 1 is [`bluebuild`](https://github.com/jonaskirkemyr/bluebuild)**, a sibling repo (BlueBuild → Fedora Kinoite image), which provides Nix itself, the `zsh`/`kitty` binaries, fonts, and anything else that needs to be system-wide or touches hardware. This repo deliberately does not manage the OS.

**Coupling point to watch:** `bluebuild/files/justfiles/nix.just` hardcodes a `hm_release` variable (the Home Manager branch used for first-run bootstrap, before `home-manager` is on `PATH`). It must always match the `home-manager.url` ref in this repo's `flake.nix`. **Any nixpkgs/home-manager version bump here needs a matching edit in that file over in `bluebuild`**, plus the bootstrap command shown in this README's "Usage" section — both currently spell out the branch name directly.

## Working here

- `flake.nix` pins `nixpkgs` (`nixos-XX.XX` branch) and `home-manager` (`release-XX.XX` branch) together — home-manager follows nixpkgs, so there's one version to track, not two.
- `home.stateVersion` in `home/home.nix` is pinned on purpose and is *not* tied to the nixpkgs release — it records which Home Manager defaults/migrations this config was written against. Don't bump it as part of a routine nixpkgs update; only touch it deliberately, after reading what changes at that stateVersion.
- Layer 3 templates (`templates/*/flake.nix`) pin their own nixpkgs branch independently and are untouched by a nixpkgs bump here — see the README's rationale ("one input, no flake-utils", "url is a branch, not a revision").
- After bumping `nixpkgs`/`home-manager` refs, run `nix flake update` to refresh `flake.lock`, then `home-manager switch --flake ".#$USER"` (or build with `nix build .#homeConfigurations.$USER.activationPackage` if testing off-machine) to confirm it still evaluates and activates.

- `home/claude/` holds the user-level Claude rules and skills that `home/claude.nix` links into `~/.claude/`. It does not manage `~/.claude/CLAUDE.md`. Edits are plain markdown; see the README section for the list.

## Automation (`.github/workflows/`)

- `update-flake-lock.yml` — weekly, bumps every input within its current branch and opens a PR. Routine, fully automatic; just review and merge.
- `check-nixos-release.yml` — monthly, opens a GitHub issue when a newer `nixos-XX.XX` branch exists upstream than the one pinned in `flake.nix`. Deliberately does *not* open a PR itself — the bump is a branch rename across two repos (see "Coupling point to watch" above) and deserves a deliberate pass, the same way `bluebuild`'s Fedora major isn't auto-bumped either. The issue body has the checklist.
