#!/usr/bin/env bash
set -euo pipefail

config="${1:-.editorconfig}"

if [[ ! -f "$config" ]]; then
  printf 'missing editorconfig: %s\n' "$config" >&2
  exit 2
fi

grep -Fqx 'root = true' "$config" || {
  printf 'missing root rule\n' >&2
  exit 1
}

printf 'checked %s\n' "$config"
