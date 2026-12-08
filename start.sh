#!/usr/bin/env bash
# Opens Claude Code in your ai-job-search install, from the job-hunt-board folder.
# Usage: ./start.sh            (any extra arguments go to claude)
set -euo pipefail
DIR="$(cd "$(dirname "$0")" && pwd)/ai-job-search"
[ -d "$DIR" ] || { echo "No ai-job-search folder yet. Run ./install.sh first." >&2; exit 1; }
command -v claude >/dev/null || { echo "Claude Code isn't installed. See https://docs.claude.com/en/docs/claude-code" >&2; exit 1; }
cd "$DIR"
exec claude "$@"
