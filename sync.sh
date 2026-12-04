#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
SKILLS=(darla netle)

# Craft Agents does not list symlinked skill folders (readdirSync isDirectory check) -> copy real folders
CRAFT_DIRS=(
  "$HOME/Documents/_AI/CA/skills"
  "$HOME/Documents/_AI/SS/spa-soul/skills"
  "$HOME/Glaze/Soul Studio/skills"
)

for dir in "${CRAFT_DIRS[@]}"; do
  if [ -d "$dir" ]; then
    for s in "${SKILLS[@]}"; do
      rm -rf "$dir/$s"
      cp -R "$ROOT/$s" "$dir/$s"
    done
    echo "copied -> $dir"
  fi
done

# Desktop archive reference copies
ARCHIVE_DAR="$HOME/Desktop/Archive/Archive 3/dar"
if [ -d "$ARCHIVE_DAR" ]; then
  rm -f "$ARCHIVE_DAR/darla-v1.md"
  cp "$ROOT/darla/SKILL.md" "$ARCHIVE_DAR/darla.md"
  cp "$ROOT/netle/SKILL.md" "$ARCHIVE_DAR/netle.md"
  echo "copied -> $ARCHIVE_DAR"
fi

# Agent global dirs (symlink to master repo or managed by skills-manager)
AGENT_DIRS=(
  "$HOME/.claude/skills"
  "$HOME/.agents/skills"
  "$HOME/.skills-manager/skills"
)

rm -rf "$HOME/.claude/skills/darla-v1"
for dir in "${AGENT_DIRS[@]}"; do
  if [ -d "$dir" ]; then
    for s in "${SKILLS[@]}"; do
      if [ "$dir" = "$HOME/.skills-manager/skills" ]; then
        rm -rf "$dir/$s"
        cp -R "$ROOT/$s" "$dir/$s"
      else
        rm -rf "$dir/$s"
        ln -s "$ROOT/$s" "$dir/$s"
      fi
    done
    echo "synced -> $dir"
  fi
done
