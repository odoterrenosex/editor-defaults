#!/usr/bin/env bash
set -euo pipefail

config="${1:-.editorconfig}"

if [[ ! -f "$config" ]]; then
  printf 'missing editorconfig: %s\n' "$config" >&2
  exit 2
fi

required_base=(
  'root = true'
  'charset = utf-8'
  'end_of_line = lf'
  'insert_final_newline = true'
  'trim_trailing_whitespace = true'
)

required_sections=(
  '[*.{py,pyi}]'
  '[*.go]'
  '[*.{rs,toml}]'
  '[*.{ts,tsx,js,jsx,json,yml,yaml}]'
  '[*.{sh,bash}]'
  '[*.md]'
  '[*.sol]'
  '[Makefile]'
)

fail=0
for line in "${required_base[@]}"; do
  if ! grep -Fqx -- "$line" "$config"; then
    printf 'missing base rule: %s\n' "$line" >&2
    fail=1
  fi
done

for section in "${required_sections[@]}"; do
  if ! grep -Fqx -- "$section" "$config"; then
    printf 'missing section: %s\n' "$section" >&2
    fail=1
  fi
done

if [[ "$fail" -ne 0 ]]; then
  exit 1
fi

sections=$(grep -c '^\[' "$config" || true)
printf 'checked %s: %s sections, base keys present\n' "$config" "$sections"
