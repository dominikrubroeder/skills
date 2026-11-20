#!/usr/bin/env bash
#
# Install the interface-validate skill for Claude Code, Codex, or any agent
# that reads Agent Skills (a folder with a SKILL.md).
#
# Usage:
#   ./install.sh [--agent claude|codex|codex-legacy|all] [--scope user|project]
#                [--path <skills-dir>] [--link] [--uninstall] [--dry-run]
#
# Examples:
#   ./install.sh                         # Claude Code + Codex, user-wide, copied
#   ./install.sh --agent claude          # Claude Code only
#   ./install.sh --scope project         # into the current project
#   ./install.sh --path ~/.myagent/skills
#   ./install.sh --link                  # symlink to this repository instead of copying

set -euo pipefail

SKILL_NAME="interface-validate"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE="$SCRIPT_DIR/$SKILL_NAME"

agent="all"
scope="user"
custom_path=""
mode="copy"
uninstall=0
dry_run=0

usage() {
  sed -n '3,16p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'
}

die() { printf 'error: %s\n' "$1" >&2; exit 1; }

while [ $# -gt 0 ]; do
  case "$1" in
    --agent)     [ $# -ge 2 ] || die "--agent needs a value"; agent="$2"; shift 2 ;;
    --scope)     [ $# -ge 2 ] || die "--scope needs a value"; scope="$2"; shift 2 ;;
    --path)      [ $# -ge 2 ] || die "--path needs a value"; custom_path="$2"; shift 2 ;;
    --link)      mode="link"; shift ;;
    --copy)      mode="copy"; shift ;;   # default
    --uninstall) uninstall=1; shift ;;
    --dry-run)   dry_run=1; shift ;;
    -h|--help)   usage; exit 0 ;;
    *)           die "unknown option: $1 (try --help)" ;;
  esac
done

[ -f "$SOURCE/SKILL.md" ] || die "skill source not found at $SOURCE"

case "$scope" in user|project) ;; *) die "--scope must be user or project" ;; esac
case "$agent" in claude|codex|codex-legacy|all) ;; *) die "--agent must be claude, codex, codex-legacy or all" ;; esac

# Resolve target skills directories.
targets=()
if [ -n "$custom_path" ]; then
  targets+=("${custom_path/#\~/$HOME}")
else
  if [ "$scope" = "user" ]; then base="$HOME"; else base="$PWD"; fi
  case "$agent" in
    claude)       targets+=("$base/.claude/skills") ;;
    codex)        targets+=("$base/.agents/skills") ;;
    codex-legacy) [ "$scope" = "user" ] || die "codex-legacy only supports --scope user"
                  targets+=("$HOME/.codex/skills") ;;
    all)          targets+=("$base/.claude/skills" "$base/.agents/skills") ;;
  esac
fi

run() {
  if [ "$dry_run" -eq 1 ]; then printf '[dry-run] %s\n' "$*"; else "$@"; fi
}

for dir in "${targets[@]}"; do
  dest="$dir/$SKILL_NAME"

  if [ "$uninstall" -eq 1 ]; then
    if [ -e "$dest" ] || [ -L "$dest" ]; then
      run rm -rf "$dest"
      printf '%s %s\n' "$([ "$dry_run" -eq 1 ] && echo "would remove" || echo removed)" "$dest"
    else
      printf 'not installed at %s\n' "$dest"
    fi
    continue
  fi

  run mkdir -p "$dir"
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    run rm -rf "$dest"
  fi

  if [ "$mode" = "link" ]; then
    run ln -s "$SOURCE" "$dest"
    printf '%s %s -> %s\n' "$([ "$dry_run" -eq 1 ] && echo 'would link  ' || echo 'linked      ')" "$dest" "$SOURCE"
  else
    run cp -R "$SOURCE" "$dest"
    [ "$dry_run" -eq 1 ] || find "$dest" -name .DS_Store -delete
    printf '%s %s\n' "$([ "$dry_run" -eq 1 ] && echo 'would install' || echo installed)" "$dest"
  fi
done
