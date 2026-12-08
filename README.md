# Job hunt board

A ranked job shortlist for designers, built as a Claude artifact. Each job opens to its ad, a fit score with pros and cons, and three buttons: **draft a tailored CV and cover letter** (with a built-in reviewer pass), **prep the interview**, and **download PDFs**. Scans fill it from general job boards such as LinkedIn and Wellfound.

It's an add-on to **[ai-job-search](https://github.com/MadsLorentzen/ai-job-search)** by Mads Lorentzen, which does the scraping, ranking and profile setup in Claude Code. This repo adds:

| Add-on | What it does |
|---|---|
| `board/index.html` | The board itself, a single-file Claude artifact |
| `skills/job-scraper/search-queries.md` | Search queries and scan filters tuned for design roles (LinkedIn, Wellfound, applicant-tracking sites, your local board). Location is set by placeholders, not hard-coded. |
| `skills/board-setup/` | The `/board-setup` command: Claude asks your location and scan filters, fills in the queries and the board, and publishes it |
| `skills/board-sync/` | Tells Claude how to push scan results into the board without touching your drafts |

> **Requires Claude.** The board uses Claude's artifact runtime for its AI features and its saved data. It won't work as a plain web page or on GitHub Pages.

## 1. Install ai-job-search first

Follow its [README](https://github.com/MadsLorentzen/ai-job-search#readme). In short:

```bash
git clone https://github.com/MadsLorentzen/ai-job-search.git
cd ai-job-search
claude          # open Claude Code here
/setup          # builds your profile, CLAUDE.md and scoring
```

Finish `/setup` before going on. The board and the scans score jobs against that profile.

## 2. Add this board and its skills

```bash
git clone https://github.com/jorgenrique/job-hunt-board.git
cd job-hunt-board
./install.sh /path/to/ai-job-search
```

`install.sh` copies `/board-setup` into `.claude/commands/`, `board-sync` into `.claude/skills/`, and replaces `.claude/skills/job-scraper/search-queries.md`. Your old copy is kept as `search-queries.md.before-job-hunt-board`.

## 3. Run `/board-setup`

Open Claude Code in your ai-job-search folder and run:

```
/board-setup
```

Claude reads the profile `/setup` made, then asks you what's missing, one group at a time:

- **Location:** home city, where you take remote roles from, countries you can work in, time zones, relocation
- **The work:** disciplines, title words to keep and drop, stretch roles, your best domains
- **Limits:** pay floor, how old a posting can be, companies to exclude, deal-breakers
- **Sources:** your local job board, working languages, any boards to add

It writes your answers into `search-queries.md` and the board's CONFIG and PROFILE (you approve the profile first), publishes the board as a Claude artifact, and saves the board's link in `CLAUDE.md`. Run it again any time to change a filter.

### Publishing by hand instead

If you'd rather not use `/board-setup`: edit CONFIG and PROFILE at the top of `board/index.html` (the shipped values belong to a made-up "Alex Example"), set `setupDone: true` so the board stops asking you to run `/board-setup`, replace the `{PLACEHOLDERS}` in `search-queries.md`, ask Claude to *"publish this file as an artifact"* with the `sample`, `db` and `downloads` capabilities, and add `Job hunt board artifact: <slug>` to `CLAUDE.md`.

## 4. Fill it

In Claude Code inside ai-job-search:

```
/scrape
```

then ask *"sync the results to the board"*. The `board-sync` skill applies the filters, skips duplicates, checks each role is still open, scores it, and writes it in. You can also paste any job link into **+ Add a job by link** on the board.

## Privacy

Your profile, drafts and statuses live in your own artifact's database and in your local ai-job-search folder. Nothing in this repo is personal: the jobs, profile and companies are fake. Don't commit your filled-in `index.html` back to a public fork.

## Notes on the sources

Only general boards ship by default. Add your own with ai-job-search's `/add-portal`, or list them in `search-queries.md`. Keep scan volume low and respect each site's terms and `robots.txt`.

## Credits and licence

- [ai-job-search](https://github.com/MadsLorentzen/ai-job-search) © 2026 Mads Lorentzen, MIT.
- PDFs by [jsPDF](https://github.com/parallax/jsPDF) (MIT), loaded from cdnjs.

This repo: MIT, see [LICENSE](LICENSE).
