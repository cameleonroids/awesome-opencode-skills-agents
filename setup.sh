#!/usr/bin/env bash
set -euo pipefail
IFS=$'\n\t'

if (( $# > 1 )); then
  printf 'Usage: %s [opencode-config-directory]\n' "${0##*/}" >&2
  exit 2
fi

SOURCE_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
TARGET_DIR="${1:-${HOME}/.config/opencode}"

if [[ -z "$TARGET_DIR" ]]; then
  printf 'Error: the OpenCode configuration directory cannot be empty.\n' >&2
  exit 2
fi

for directory in skills agents; do
  if [[ ! -d "$SOURCE_DIR/$directory" ]]; then
    printf 'Error: expected source directory is missing: %s\n' "$SOURCE_DIR/$directory" >&2
    exit 1
  fi
done

mkdir -p -- "$TARGET_DIR/skills" "$TARGET_DIR/agents"

# Copy recursively without overwriting. No exported script is executed.
cp -R -n -- "$SOURCE_DIR/skills/." "$TARGET_DIR/skills/"
cp -R -n -- "$SOURCE_DIR/agents/." "$TARGET_DIR/agents/"

printf 'OpenCode export installed in: %s\n' "$TARGET_DIR"
printf 'New files were copied; existing files were left unchanged.\n'
