#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
config="$root/.editorconfig"

fail() {
  printf 'not ok: %s\n' "$1" >&2
  exit 1
}

expect() {
  grep -Fqx -- "$1" "$config" || fail "missing $1"
}

expect '[*.go]'
expect 'indent_style = tab'
expect '[*.{rs,toml}]'
expect '[*.{ts,tsx,js,jsx,json,yml,yaml}]'
expect '[*.sol]'

printf 'ok: language overrides\n'
