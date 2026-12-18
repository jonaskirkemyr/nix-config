#!/usr/bin/env bash
# Adds optional extras to a project that already has a template's flake.nix.
#
#   install.sh --list          what is available
#   install.sh <extra>...      run from the project directory
#
# An extra is a directory next to this script:
#   <name>/description   one line, shown by --list
#   <name>/extra.nix     optional; copied to the project's extras/<name>.nix, where the
#                        template's extras/default.nix merges it into the dev shell
#   <name>/files/        optional; copied into the project root as-is
#
# Nothing already in the project is overwritten: an extra can be re-run safely, and a
# file you have edited stays yours.
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

list() {
    for d in "$HERE"/*/; do
        printf "  %-12s %s\n" "$(basename "$d")" "$(cat "$d/description" 2>/dev/null)"
    done
}

if [[ $# -eq 0 || "${1:-}" == "--list" ]]; then
    echo "Available extras:"
    list
    [[ $# -eq 0 ]] && exit 1 || exit 0
fi

# Validate every name before touching anything, so a typo in the last one does not
# leave the first half-installed.
for NAME in "$@"; do
    if [[ ! -d "$HERE/$NAME" ]]; then
        echo "No extra called '$NAME'." >&2
        echo >&2
        list >&2
        exit 1
    fi
    if [[ -f "$HERE/$NAME/extra.nix" && ! -f extras/default.nix ]]; then
        echo "'$NAME' adds packages, but this project has no extras/default.nix to load them." >&2
        echo "The flake predates extras; copy extras/default.nix from a current template." >&2
        exit 1
    fi
done

ADDED=()
for NAME in "$@"; do
    SRC="$HERE/$NAME"

    if [[ -f "$SRC/extra.nix" ]]; then
        mkdir -p extras
        if [[ -e "extras/$NAME.nix" ]]; then
            echo "skip   extras/$NAME.nix (exists)"
        else
            cp "$SRC/extra.nix" "extras/$NAME.nix"
            ADDED+=("extras/$NAME.nix")
            echo "add    extras/$NAME.nix"
        fi
    fi

    if [[ -d "$SRC/files" ]]; then
        while IFS= read -r -d '' F; do
            REL="${F#"$SRC/files/"}"
            if [[ -e "$REL" ]]; then
                echo "skip   $REL (exists)"
            else
                mkdir -p "$(dirname "$REL")"
                cp "$F" "$REL"
                ADDED+=("$REL")
                echo "add    $REL"
            fi
        done < <(find "$SRC/files" -type f -print0)
    fi
done

# Nix ignores untracked files in a git repository, so a new extras/*.nix that is not
# staged is silently left out of the shell.
if [[ ${#ADDED[@]} -gt 0 ]] && git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    git add -- "${ADDED[@]}"
    echo "Staged ${#ADDED[@]} file(s) (nix ignores untracked files)."
fi
