#!/usr/bin/env bash
# Sets up job-hunt-board: clones ai-job-search into ./ai-job-search (if it isn't
# there yet) and installs the board and its skills into it.
# Usage: ./install.sh                     (recommended: everything inside this folder)
#        ./install.sh /path/to/ai-job-search   (use an ai-job-search you already have)
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
TARGET="${1:-$HERE/ai-job-search}"
UPSTREAM="https://github.com/MadsLorentzen/ai-job-search.git"

if [ ! -e "$TARGET" ] && [ -z "${1:-}" ]; then
  echo "Cloning ai-job-search into $TARGET ..."
  git clone "$UPSTREAM" "$TARGET"
fi
[ -f "$TARGET/CLAUDE.md" ] && [ -d "$TARGET/.claude/skills/job-scraper" ] || {
  echo "That doesn't look like an ai-job-search folder (no CLAUDE.md or .claude/skills/job-scraper)." >&2; exit 1; }

mkdir -p "$TARGET/.claude/skills/board-sync" "$TARGET/.claude/commands"
cp "$HERE/skills/board-setup/board-setup.md" "$TARGET/.claude/commands/board-setup.md"
cp "$HERE/skills/board-sync/SKILL.md" "$TARGET/.claude/skills/board-sync/SKILL.md"

SQ="$TARGET/.claude/skills/job-scraper/search-queries.md"
if [ -f "$SQ.before-job-hunt-board" ]; then
  # Installed before: don't overwrite the filters /board-setup filled in.
  cp "$HERE/skills/job-scraper/search-queries.md" "${SQ%.md}.new.md"
  echo "Kept your search-queries.md (new version saved as search-queries.new.md)."
else
  [ -f "$SQ" ] && cp "$SQ" "$SQ.before-job-hunt-board"
  cp "$HERE/skills/job-scraper/search-queries.md" "$SQ"
fi

# The board holds your profile once /board-setup fills it in, so it lives in
# ai-job-search (not in this clone) and is kept out of git.
mkdir -p "$TARGET/board"
if [ -f "$TARGET/board/index.html" ]; then
  echo "Kept your existing board at $TARGET/board/index.html (new version saved as index.new.html)."
  cp "$HERE/board/index.html" "$TARGET/board/index.new.html"
else
  cp "$HERE/board/index.html" "$TARGET/board/index.html"
fi
if [ -d "$TARGET/.git" ]; then
  EX="$TARGET/.git/info/exclude"; mkdir -p "$(dirname "$EX")"; touch "$EX"
  grep -qxF "board/" "$EX" || printf '\n# job-hunt-board: personal board, never commit\nboard/\n' >> "$EX"
fi

echo "Installed into $TARGET:"
echo "  board/index.html                     your board (kept out of git)"
echo "  .claude/commands/board-setup.md      the /board-setup command"
echo "  .claude/skills/board-sync/           pushes scan results to the board"
echo "  .claude/skills/job-scraper/search-queries.md   (old copy saved as .before-job-hunt-board)"
echo ""
echo "Next, from this folder:"
if [ "$TARGET" = "$HERE/ai-job-search" ]; then
  echo "  ./start.sh      (opens Claude Code in the right place)"
else
  echo "  cd \"$TARGET\" && claude"
fi
echo "  /setup          (ai-job-search's profile setup, skip if done)"
echo "  /board-setup    (your location, scan filters and the board)"
