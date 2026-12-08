---
name: board-sync
description: >
  Push scan results from /scrape (or a browser scan) into your Job hunt board, the
  Claude artifact made from ai-job-search's board/index.html. Use after a scan, or when the user says
  "update the board", "add these jobs to the board", "sync the board".
---

# Board sync

The board is a Claude artifact with its own small database. This skill writes new
jobs into it without touching anything the user has done on the board.

## Setup (once)

1. Run `/board-setup`. It publishes `board/index.html` (in your ai-job-search folder) as an artifact and saves its slug.
2. Copy the artifact's slug (the UUID in its URL) into your `CLAUDE.md`:
   `Job hunt board artifact: <slug>`
3. You need the Claude artifacts connector, which gives the `db_get`, `db_list`,
   `db_query` and `db_write` tools.

## Data model

| Path | Who writes it | What it holds |
|---|---|---|
| `jobs/<id>` | scans and this skill | `rank, score, title, company, location, setup, salary, source, posted, scanned, url, flag, summary, pros[], cons[], description` |
| `jobs/my-<id>` | the user, with "Add a job by link" | same fields plus `mine: true` |
| `work/<id>` | **the user only** | status, dates, ad text, CV and cover-letter drafts, review, interview prep |
| `meta/sources` | this skill | `{intro, updated, groups[{name, note, items[{name, url, yield, note}]}], filters[]}`, shown in the "Where I look" dialog |

## Rules

1. **Never write to `work/`.** It holds the user's drafts and statuses.
2. **Never delete or overwrite `jobs/my-*` docs.** The user added those by hand.
3. **Skip duplicates.** Before writing, `db_list` `jobs/` and compare normalised URLs
   (lowercase host without `www.`, path without trailing slash, no query string;
   LinkedIn by job id). Skip a URL that's already there.
4. **Check the role is still open.** Open the company's own ad (not the aggregator)
   and confirm it hasn't closed. Aggregators keep closed roles for weeks.
5. **Apply the scan filters** in `.claude/skills/job-scraper/search-queries.md`
   (titles, locations, date, excluded companies) before scoring.
6. **Score against the profile** (0-100, see `04-job-evaluation.md`). Set `rank` by
   score across all jobs, highest first. Use `flag` for short warnings such as
   `Stretch`, `Below pay floor`, `US-only`, `date unknown`.
7. **Ids:** a short slug such as `<company>-<title>` in lowercase with dashes.
   `scanned` is today's date (YYYY-MM-DD). `source` is the board name.
8. **Sample jobs** are built into the board and only show while `jobs/` is empty and `setupDone` is false. They are never in the database, so there's nothing to remove. If the user drafted anything on a sample, delete its `work/sample-*` doc the first time you write real jobs.
9. **Sources dialog:** when you add or drop a board in `search-queries.md`, rewrite
   `meta/sources` to match and set `updated` to today.

## Steps

1. Read the board slug from `CLAUDE.md`.
2. `db_list jobs/` to get existing ids and URLs.
3. For each scan result that passes the filters and isn't a duplicate: confirm it's
   open, score it, write `jobs/<id>`.
4. Re-rank: update `rank` on every non-closed job so it follows score.
5. Tell the user how many jobs you added, how many you skipped as duplicates or
   closed, and the top three.
