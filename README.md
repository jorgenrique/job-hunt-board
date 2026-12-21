# Job hunt board

A ranked job shortlist for designers, built as a Claude artifact. Each job opens to its ad, two fit scores (would you take it, and would they shortlist you) with pros and cons, and three buttons: **draft a tailored CV and cover letter** (with a built-in reviewer pass), **prep the interview**, and **download PDFs**. You track each application from draft to offer, keep the contacts you have at each company, and see your funnel in **Analytics**. **Settings** holds your profile, your scan filters and, if you import them, your LinkedIn connections. On a phone it shows the list or one job at a time. Scans fill it from general job boards such as LinkedIn and Wellfound.

It's built on **[ai-job-search](https://github.com/MadsLorentzen/ai-job-search)** by Mads Lorentzen, which does the scraping, ranking and profile setup in Claude Code. `install.sh` fetches it for you. This repo adds:

| Add-on | What it does |
|---|---|
| `board/index.html` | The board itself, a single-file Claude artifact (template; installed into `ai-job-search/board/`) |
| `skills/job-scraper/search-queries.md` | Search queries and scan filters tuned for design roles (LinkedIn, Wellfound, applicant-tracking sites, your local board). Location is set by placeholders, not hard-coded. |
| `skills/board-setup/` | The `/board-setup` command: Claude asks your location and scan filters, fills in the queries and the board, and publishes it |
| `skills/board-sync/` | Tells Claude how to push scan results into the board without touching your drafts |

> **Requires Claude.** The board uses Claude's artifact runtime for its AI features and its saved data. It won't work as a plain web page or on GitHub Pages.

## 1. Install

```bash
git clone https://github.com/jorgenrique/job-hunt-board.git
cd job-hunt-board
./install.sh
```

`install.sh` clones [ai-job-search](https://github.com/MadsLorentzen/ai-job-search) into `job-hunt-board/ai-job-search/` and installs the board and its skills into it. You end up with one folder:

```
job-hunt-board/                         ← this repo: the public template
├── README.md, install.sh, start.sh, LICENSE
├── board/index.html                    ← template only, don't edit
├── skills/                             ← template copies of the add-ons
└── ai-job-search/                      ← your install (kept out of this repo's git)
    ├── CLAUDE.md                       ← your profile, plus the board's link after setup
    ├── board/index.html                ← YOUR board, filled in by /board-setup
    └── .claude/
        ├── commands/board-setup.md     ← the /board-setup command
        └── skills/
            ├── board-sync/SKILL.md     ← pushes scan results to the board
            └── job-scraper/search-queries.md   ← your filters, filled in by /board-setup
```

Everything personal lives in `ai-job-search/`. This repo's `.gitignore` excludes that whole folder, and `install.sh` also adds `board/` to ai-job-search's own exclude list, so your profile can't be committed from either repo.

Already have ai-job-search somewhere else? Run `./install.sh /path/to/ai-job-search` to install into it instead. Running `install.sh` again to update keeps your board and your filled-in `search-queries.md`, and saves the new versions beside them as `index.new.html` and `search-queries.new.md`.

## 2. Set up your profile

Always start from the `job-hunt-board` folder:

```bash
./start.sh      # opens Claude Code, ready for the job search
/setup          # ai-job-search's own setup: profile, CLAUDE.md, scoring
```

`start.sh` opens Claude Code inside `ai-job-search/`, because ai-job-search's tools, paths and permissions only work from there. You never need to `cd` into it yourself.

Follow ai-job-search's [README](https://github.com/MadsLorentzen/ai-job-search#readme) if you get stuck. Finish `/setup` before going on, because the board and the scans score jobs against that profile.

## 3. Run `/board-setup`

In the same Claude Code session (or `./start.sh` again later), run:

```
/board-setup
```

Claude reads the profile `/setup` made, then asks you what's missing, one group at a time:

- **Location:** home city, where you take remote roles from, countries you can work in, time zones, relocation
- **The work:** disciplines, title words to keep and drop, stretch roles, your best domains
- **Limits:** pay floor, how old a posting can be, companies to exclude, deal-breakers
- **Sources:** your local job board, working languages, any boards to add

It writes your answers into `search-queries.md` and the board's profile (you approve the profile first), publishes the board as a Claude artifact, saves where you live, the work setups you accept and the companies you skip in the board's **Settings › Scan filters**, and saves the board's link in `CLAUDE.md`. Run it again any time to change a filter, or change your profile and filters in the board's Settings.

### Publishing by hand instead

If you'd rather not use `/board-setup`: edit WHO0 and PROFILE at the top of `job-hunt-board/ai-job-search/board/index.html` (the shipped values belong to a made-up "Alex Example"), set `setupDone: true` in CONFIG so the board stops asking you to run `/board-setup` and turns on ranking, drafting and interview prep (they stay off while the board runs on the sample profile), replace the `{PLACEHOLDERS}` in `search-queries.md`, ask Claude to *"publish this file as an artifact"* with the `db` and `downloads` capabilities and `sample` with web search on (`{"db":{},"downloads":{},"sample":{"webSearch":true}}`; without web search, a job added by its link can't be looked up and ranked until you paste its ad), and add `Job hunt board artifact: <slug>` to `CLAUDE.md`. Then open the board's **Settings › Scan filters** and fill in where you live, the work setups you accept and the companies you skip.

## 4. Fill it

From `job-hunt-board/`, run `./start.sh`, then:

```
/scrape
```

then ask *"sync the results to the board"*. The `board-sync` skill applies the filters, skips duplicates, checks each role is still open, scores it, and writes it in. You can also add any job by its link, with **Add jobs › Add manually** on the board: Claude looks up the ad and ranks it.

## Privacy

Your profile, drafts and statuses live in your own artifact's database and in `job-hunt-board/ai-job-search/`, which is excluded from git. If you import your LinkedIn connections in Settings, the board keeps their names, companies, positions and profile links in that database, never their email addresses. Nothing in this repo is personal: the jobs, profile and companies are fake. Edit the board in `ai-job-search/board/`, never the template in `board/`.

## Notes on the sources

Only general boards ship by default. Add your own with ai-job-search's `/add-portal`, or list them in `search-queries.md`. Keep scan volume low and respect each site's terms and `robots.txt`.

## Credits and licence

- [ai-job-search](https://github.com/MadsLorentzen/ai-job-search) © 2026 Mads Lorentzen, MIT.
- PDFs by [jsPDF](https://github.com/parallax/jsPDF) (MIT), loaded from cdnjs.

This repo: MIT, see [LICENSE](LICENSE).
