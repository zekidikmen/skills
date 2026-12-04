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

# Central Skills Manager library + agent symlinks
SM_CLI="$HOME/.skills-manager/bin/skills-manager-cli"
SM_DIR="$HOME/.skills-manager/skills"
rm -rf "$HOME/.claude/skills/darla-v1"

if [ -d "$SM_DIR" ]; then
  for s in "${SKILLS[@]}"; do
    rm -rf "$SM_DIR/$s"
    cp -R "$ROOT/$s" "$SM_DIR/$s"
  done
  echo "copied -> $SM_DIR"
  if [ -x "$SM_CLI" ]; then
    "$SM_CLI" skills deploy --agent claude_code --agent warp "${SKILLS[@]}" >/dev/null 2>&1 || true
    echo "deployed via skills-manager-cli -> claude_code, warp (~/.agents/skills)"
  fi
else
  for dir in "$HOME/.claude/skills" "$HOME/.agents/skills"; do
    if [ -d "$dir" ]; then
      for s in "${SKILLS[@]}"; do
        rm -rf "$dir/$s"
        ln -s "$ROOT/$s" "$dir/$s"
      done
      echo "linked -> $dir"
    fi
  done
fi
