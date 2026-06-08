#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

fail() {
  printf 'not ok: %s\n' "$1" >&2
  exit 1
}

"$root/scripts/check-defaults.sh" "$root/.editorconfig" >/dev/null

mkdir -p "$tmp/project"
"$root/scripts/apply-defaults.sh" "$tmp/project" >/dev/null
[[ -f "$tmp/project/.editorconfig" ]] || fail 'installer did not write config'
cmp -s "$root/.editorconfig" "$tmp/project/.editorconfig" || fail 'installed config differs'

if "$root/scripts/apply-defaults.sh" "$tmp/project" >/dev/null 2>&1; then
  fail 'installer overwrote without force'
fi

"$root/scripts/apply-defaults.sh" --force "$tmp/project" >/dev/null
cmp -s "$root/.editorconfig" "$tmp/project/.editorconfig" || fail 'forced install differs'

printf 'root = true\n' > "$tmp/bad.editorconfig"
if "$root/scripts/check-defaults.sh" "$tmp/bad.editorconfig" >/dev/null 2>&1; then
  fail 'audit accepted incomplete config'
fi

printf 'ok: editor defaults\n'
