#!/usr/bin/env bash
#
# Install skills (ui-validate, cr-validate, ux-audit, ux-explore) for Claude Code, Codex, or any
# agent that reads Agent Skills (a folder with a SKILL.md).
#
# Usage:
#   ./install.sh [--skill <name>] [--agent claude|codex|codex-legacy|all]
#                [--scope user|project] [--path <skills-dir>] [--link]
#                [--uninstall] [--dry-run]
#
# Examples:
#   ./install.sh                         # all skills, shared Claude Code + Codex source, user-wide
#   ./install.sh --skill cr-validate     # one skill (repeat the flag for several)
#   ./install.sh --agent claude          # Claude Code only
#   ./install.sh --scope project         # into the current project
#   ./install.sh --path ~/.myagent/skills
#   ./install.sh --link                  # symlink to this repository instead of copying

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

skills=()
agent="all"
scope="user"
custom_path=""
mode="copy"
uninstall=0
dry_run=0

usage() {
  sed -n '3,19p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'
}

die() { printf 'error: %s\n' "$1" >&2; exit 1; }

while [ $# -gt 0 ]; do
  case "$1" in
    --skill)     [ $# -ge 2 ] || die "--skill needs a value"; skills+=("$2"); shift 2 ;;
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

# Default: every folder in this repository that holds a SKILL.md.
if [ ${#skills[@]} -eq 0 ]; then
  for f in "$SCRIPT_DIR"/*/SKILL.md; do
    [ -f "$f" ] && skills+=("$(basename "$(dirname "$f")")")
  done
fi
[ ${#skills[@]} -gt 0 ] || die "no skills found in $SCRIPT_DIR"
for name in "${skills[@]}"; do
  [ -f "$SCRIPT_DIR/$name/SKILL.md" ] || die "skill source not found at $SCRIPT_DIR/$name"
done

case "$scope" in user|project) ;; *) die "--scope must be user or project" ;; esac
case "$agent" in claude|codex|codex-legacy|all) ;; *) die "--agent must be claude, codex, codex-legacy or all" ;; esac

# Resolve target skills directories.
targets=()
shared_claude_target=""
if [ -n "$custom_path" ]; then
  targets+=("${custom_path/#\~/$HOME}")
else
  if [ "$scope" = "user" ]; then base="$HOME"; else base="$PWD"; fi
  case "$agent" in
    claude)       targets+=("$base/.claude/skills") ;;
    codex)        targets+=("$base/.agents/skills") ;;
    codex-legacy) [ "$scope" = "user" ] || die "codex-legacy only supports --scope user"
                  targets+=("$HOME/.codex/skills") ;;
    all)
      if [ "$scope" = "user" ]; then
        # Codex's global agent directory is the canonical source; Claude links to
        # the same skill directory so updates do not create divergent copies.
        targets+=("$base/.agents/skills")
        shared_claude_target="$base/.claude/skills"
      else
        targets+=("$base/.claude/skills" "$base/.agents/skills")
      fi
      ;;
  esac
fi

run() {
  if [ "$dry_run" -eq 1 ]; then printf '[dry-run] %s\n' "$*"; else "$@"; fi
}

for dir in "${targets[@]}"; do
  for SKILL_NAME in "${skills[@]}"; do
    SOURCE="$SCRIPT_DIR/$SKILL_NAME"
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
done

# For the default user-wide "all" install, expose each canonical skill to
# Claude Code through a symlink. Both agents then read the same installed copy.
if [ -n "$shared_claude_target" ]; then
  for SKILL_NAME in "${skills[@]}"; do
    canonical="$HOME/.agents/skills/$SKILL_NAME"
    claude_dest="$shared_claude_target/$SKILL_NAME"
    if [ "$uninstall" -eq 1 ]; then
      if [ -e "$claude_dest" ] || [ -L "$claude_dest" ]; then
        run rm -rf "$claude_dest"
        printf '%s %s\n' "$([ "$dry_run" -eq 1 ] && echo "would remove" || echo removed)" "$claude_dest"
      fi
      continue
    fi
    run mkdir -p "$shared_claude_target"
    if [ -e "$claude_dest" ] || [ -L "$claude_dest" ]; then
      run rm -rf "$claude_dest"
    fi
    run ln -s "$canonical" "$claude_dest"
    printf '%s %s -> %s\n' "$([ "$dry_run" -eq 1 ] && echo 'would link  ' || echo 'linked      ')" "$claude_dest" "$canonical"
  done
fi
