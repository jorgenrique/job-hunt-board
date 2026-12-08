#!/usr/bin/env bash
# Copies the job-hunt-board add-ons into an ai-job-search folder.
# Usage: ./install.sh /path/to/ai-job-search
set -euo pipefail
TARGET="${1:?Usage: ./install.sh /path/to/ai-job-search}"
HERE="$(cd "$(dirname "$0")" && pwd)"
[ -f "$TARGET/CLAUDE.md" ] && [ -d "$TARGET/.claude/skills/job-scraper" ] || {
  echo "That doesn't look like an ai-job-search folder (no CLAUDE.md or .claude/skills/job-scraper)." >&2; exit 1; }

mkdir -p "$TARGET/.claude/skills/board-sync" "$TARGET/.claude/commands"
cp "$HERE/skills/board-setup/board-setup.md" "$TARGET/.claude/commands/board-setup.md"
cp "$HERE/skills/board-sync/SKILL.md" "$TARGET/.claude/skills/board-sync/SKILL.md"

SQ="$TARGET/.claude/skills/job-scraper/search-queries.md"
if [ -f "$SQ" ] && [ ! -f "$SQ.before-job-hunt-board" ]; then cp "$SQ" "$SQ.before-job-hunt-board"; fi
cp "$HERE/skills/job-scraper/search-queries.md" "$SQ"

echo "Installed. Next:"
echo "  Open Claude Code in $TARGET and run /board-setup. It asks your scan filters and location, then publishes the board."
echo "  Your previous search-queries.md is saved as search-queries.md.before-job-hunt-board"
