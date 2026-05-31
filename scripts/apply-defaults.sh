#!/usr/bin/env bash
set -euo pipefail

usage() {
  printf 'usage: %s [--force] [target-dir]\n' "${0##*/}"
}

force=0
target=""

while (($# > 0)); do
  case "$1" in
    --force)
      force=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    --)
      shift
      break
      ;;
    -*)
      printf 'unknown option: %s\n' "$1" >&2
      usage >&2
      exit 2
      ;;
    *)
      target="$1"
      shift
      ;;
  esac
done

if [[ -z "$target" ]]; then
  target="."
fi

if [[ ! -d "$target" ]]; then
  printf 'target is not a directory: %s\n' "$target" >&2
  exit 2
fi

src="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/.editorconfig"
dest="$target/.editorconfig"

if [[ ! -f "$src" ]]; then
  printf 'source config missing: %s\n' "$src" >&2
  exit 2
fi

if [[ -e "$dest" && "$force" -ne 1 ]]; then
  printf 'refusing to overwrite %s (use --force)\n' "$dest" >&2
  exit 3
fi

cp "$src" "$dest"
printf 'wrote %s\n' "$dest"
