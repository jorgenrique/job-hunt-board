# job-hunt-board (template folder)

This folder is the public template. The job search runs in `ai-job-search/`.

If the user runs a command here (such as /setup, /board-setup, /scrape, /apply or /rank),
don't run it from this folder: ai-job-search's tools, paths and permissions only work
from inside `ai-job-search/`. Tell them in one line to exit and run `./start.sh`, which
opens Claude Code in the right place. If `ai-job-search/` doesn't exist, tell them to
run `./install.sh` first.

Never edit `board/index.html` or `skills/` here with personal data: they're the
public template, tracked by git.
