#!/usr/bin/env bash
# Local CI for this repo. Runs on this machine, not on a GitHub runner.
# Run it with `make ci` or scripts/ci.sh; the pre-push hook (if enabled) runs it too.
set -euo pipefail
cd "$(dirname "$0")/.."
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
step() { printf '\n== %s\n' "$*"; }
need() { command -v "$1" >/dev/null 2>&1 || { echo "missing tool: $1 ($2)" >&2; exit 1; }; }

step "required files"
for f in index.html 404.html robots.txt sitemap.xml; do [ -s "$f" ] || { echo "missing or empty: $f" >&2; exit 1; }; done
step "local links in HTML resolve"
fail=0
while IFS= read -r f; do
  d="$(dirname "$f")"
  { grep -oE '(href|src)="[^"#?:]+"' "$f" || true; } | sed -E 's/^(href|src)="//; s/"$//' | while IFS= read -r l; do
    case "$l" in /*) t=".$l";; *) t="$d/$l";; esac
    [ -e "$t" ] || [ -e "${t%/}/index.html" ] || { echo "$f: broken link $l"; echo x >> "$TMP/broken"; }
  done
done < <(find . -name '*.html' -not -path './.git/*' -not -path './node_modules/*')
[ ! -e "$TMP/broken" ] || exit 1
printf "\nlocal CI passed\n"
