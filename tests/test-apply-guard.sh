#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

mkdir -p "$tmp/project"
printf 'root = true\n' > "$tmp/project/.editorconfig"

if "$root/scripts/apply-defaults.sh" "$tmp/project" >/dev/null 2>&1; then
  printf 'not ok: guard accepted existing config\n' >&2
  exit 1
fi

"$root/scripts/apply-defaults.sh" --force "$tmp/project" >/dev/null
grep -Fqx 'trim_trailing_whitespace = true' "$tmp/project/.editorconfig" || {
  printf 'not ok: forced install missing base rule\n' >&2
  exit 1
}

printf 'ok: apply guard\n'
