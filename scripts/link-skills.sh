#!/usr/bin/env bash
set -euo pipefail

# Symlinks every skill in this repo into the local skill directories used by
# each harness, and symlinks the global AGENTS.md into each harness's global
# instructions path:
#   - ~/.zcode/skills (+ ~/.zcode/AGENTS.md): ZCode
#   - ~/.agents/skills (+ ~/.agents/AGENTS.md): Agent Skills-compatible harnesses
#   - ~/.claude/skills (+ ~/.claude/CLAUDE.md): Claude Code (official CLI)
# Each entry is a symlink into this repo, so a `git pull` is all that's needed
# to keep installed skills and instructions up to date. Re-run after adding/renaming.

REPO="$(cd "$(dirname "$0")/.." && pwd)"
DESTS=("$HOME/.zcode/skills" "$HOME/.agents/skills" "$HOME/.claude/skills")

names=()
srcs=()
while IFS= read -r -d '' skill_md; do
  src="$(dirname "$skill_md")"
  names+=("$(basename "$src")")
  srcs+=("$src")
done < <(find "$REPO/skills" -name SKILL.md -print0)

for DEST in "${DESTS[@]}"; do
  mkdir -p "$DEST"

  for i in "${!names[@]}"; do
    name="${names[$i]}"
    src="${srcs[$i]}"
    target="$DEST/$name"

    if [ -e "$target" ] && [ ! -L "$target" ]; then
      echo "warning: $target exists and is not a symlink into this repo; skipping (remove it and re-run to link)" >&2
      continue
    fi

    ln -sfn "$src" "$target"
    echo "linked $name -> $src ($DEST)"
  done
done

GLOBAL_AGENTS="$REPO/agents/AGENTS.md"
if [ -f "$GLOBAL_AGENTS" ]; then
  AGENT_TARGETS=("$HOME/.agents/AGENTS.md" "$HOME/.claude/CLAUDE.md" "$HOME/.zcode/AGENTS.md")
  for target in "${AGENT_TARGETS[@]}"; do
    mkdir -p "$(dirname "$target")"
    if [ -e "$target" ] && [ ! -L "$target" ]; then
      echo "warning: $target exists and is not a symlink into this repo; skipping (remove or merge it and re-run to link)" >&2
      continue
    fi
    ln -sfn "$GLOBAL_AGENTS" "$target"
    echo "linked AGENTS.md -> $GLOBAL_AGENTS ($target)"
  done
fi

if [ -d "$REPO/subagents" ]; then
  SUBAGENT_DESTS=("$HOME/.claude/agents" "$HOME/.agents/agents")
  while IFS= read -r -d '' agent_md; do
    name="$(basename "$agent_md")"
    for DEST in "${SUBAGENT_DESTS[@]}"; do
      mkdir -p "$DEST"
      target="$DEST/$name"
      if [ -e "$target" ] && [ ! -L "$target" ]; then
        echo "warning: $target exists and is not a symlink into this repo; skipping (remove it and re-run to link)" >&2
        continue
      fi
      ln -sfn "$agent_md" "$target"
      echo "linked subagent $name -> $agent_md ($DEST)"
    done
  done < <(find "$REPO/subagents" -maxdepth 1 -name '*.md' -print0)
fi
