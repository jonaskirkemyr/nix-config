#!/usr/bin/env bash
# Compares the vendored copies in home/claude/skills with upstream mattpocock/skills.
#
#   update.sh           show what changed upstream. Read it: these are instructions
#                       your agent will follow.
#   update.sh --apply   overwrite the vendored copies with upstream and record the
#                       new commit in README.md. Review `git diff` afterwards.
#
# Upstream is only ever read as text and copied; nothing from it is executed.
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS="$HERE/../../skills"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

git clone -q --depth 1 https://github.com/mattpocock/skills "$TMP/upstream"
NEW="$(git -C "$TMP/upstream" rev-parse HEAD)"
OLD="$(grep -oE '[0-9a-f]{40}' "$HERE/README.md" | head -1)"
echo "vendored: $OLD"
echo "upstream: $NEW"

CHANGED=0
while read -r NAME UP; do
    [[ -z "$NAME" || "$NAME" == \#* ]] && continue
    SRC="$TMP/upstream/skills/$UP"
    if [[ ! -d "$SRC" ]]; then
        echo "!! $NAME: $UP no longer exists upstream (renamed or removed); decide by hand"
        CHANGED=1
        continue
    fi
    if ! diff -rq "$SKILLS/$NAME" "$SRC" >/dev/null; then
        CHANGED=1
        echo
        echo "=== $NAME ($UP)"
        diff -ru "$SKILLS/$NAME" "$SRC" || true
        if [[ "${1:-}" == "--apply" ]]; then
            rm -rf "${SKILLS:?}/$NAME"
            cp -r "$SRC" "$SKILLS/$NAME"
        fi
    fi
done <"$HERE/skills.list"

if [[ $CHANGED -eq 0 ]]; then
    echo "Nothing changed in the vendored skills."
    exit 0
fi

if [[ "${1:-}" == "--apply" ]]; then
    cp "$TMP/upstream/LICENSE" "$HERE/LICENSE"
    sed -i "s/$OLD/$NEW/" "$HERE/README.md"
    echo
    echo "Applied. Review 'git diff', then commit."
else
    echo
    echo "Dry run. Re-run with --apply to copy these over."
fi
