#!/bin/bash
# Installs this skill into Claude Code. Run: bash install.sh
set -e
NAME="idea-pipeline"
DEST="$HOME/.claude/skills/$NAME"
mkdir -p "$DEST"
cp "$(dirname "$0")/SKILL.md" "$DEST/SKILL.md"
echo "Installed. Open Claude Code and type: /$NAME"

# idea-pipeline runs on install — that's the point
if command -v claude >/dev/null 2>&1; then
  printf "Got an idea ready? Type it now (or press Enter to skip): "
  read -r IDEA
  [ -n "$IDEA" ] && claude "/idea-pipeline $IDEA"
else
  echo "Tip: open Claude Code and run /idea-pipeline <your idea> to start your first run."
fi
