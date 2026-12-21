---
description: Set up the Job hunt board. Asks your scan filters and location, fills search-queries.md and the board's profile, publishes the board, then saves your scan filters to it.
---

# /board-setup

Set up the job-hunt-board add-on for this user. Run it after ai-job-search's `/setup`.

## Before asking anything

1. Read `CLAUDE.md`, `.claude/skills/job-application-assistant/01-candidate-profile.md` and `04-job-evaluation.md`. Note what they already say about location, languages, salary, target roles, domains and deal-breakers.
2. Read `.claude/skills/job-scraper/search-queries.md` and list every `{PLACEHOLDER}` still in it.
3. The board file is `./board/index.html` in this ai-job-search folder (usually `job-hunt-board/ai-job-search/board/index.html`; install.sh put it there). If it's missing, tell the user to run `install.sh` in job-hunt-board again. Never edit `job-hunt-board/board/index.html` in the parent folder: that's the public template, tracked by git.

## Ask the user

Ask in this order, **one group at a time**, and wait for each answer. For anything the profile already answers, show what you found and ask them to confirm or change it instead of asking from scratch. Offer the example in brackets as a starting point, never as the answer.

**1. Location**
- Where do you live, and which city would you work in on-site? (`{HOME_CITY}`, `{HOME_COUNTRY}`)
- Where do you accept remote roles from? (`{REGION}`, e.g. Europe, EMEA, worldwide)
- Which countries can you legally work in? (`{REGION_COUNTRIES}`, e.g. EU/EEA, UK)
- Which time zones can you overlap with? (`{TIMEZONE_RANGE}`, e.g. CET ±2h)
- Would you relocate? If yes, where, and on what condition?

**2. The work**
- Which kinds of work do you want? (`{DISCIPLINES}`, e.g. product/UX design, design leadership, design engineering)
- Which title words should keep a role in? (`{TITLES_KEPT}`, e.g. senior, lead, staff, principal, head, plus plain "Product Designer")
- Which title words should drop a role? (`{TITLES_DROPPED}`, e.g. junior, intern, graphic, brand, motion, marketing, recruiter)
- Any roles to keep but flag as a stretch? (`{STRETCH_RULE}`, e.g. Design Engineer roles that need production React)
- Which 3-5 domains fit you best? (`{YOUR_DOMAIN_1..4}`)

**3. Limits**
- Lowest pay you'd take where you live? (`{SALARY_FLOOR}`)
- How old can a posting be? (`{MAX_AGE_WEEKS}`, e.g. 6 weeks)
- Any companies you never want to see? (`{EXCLUDED_COMPANIES}`, can be none)
- Deal-breakers not covered above?

**4. Sources**
- Your country's main general job board? (`{LOCAL_BOARD}`)
- Which working languages? Ask for the local-language versions of "Head of Design" and "Senior Product Designer" (`{HEAD_OF_DESIGN_IN_YOUR_LANGUAGE}`, `{SENIOR_PRODUCT_DESIGNER_IN_YOUR_LANGUAGE}`), or drop those two queries if they only work in English.
- Any boards to add? Add each one to Search Sites in `search-queries.md`.

## Write the answers

1. **search-queries.md:** replace every placeholder. Rewrite the Priority categories from their target roles and domains. Delete query lines that no longer fit. Afterwards, `grep -n '{[A-Z_0-9]*}'` must print nothing.
2. **Board setup block** (top of the script in `./board/index.html`): set `setupDone: true` in `CONFIG` (this also turns on ranking, drafting and interview prep, which stay off on the sample profile), and fill `WHO0` with their name, location, a one-line summary, languages, email, portfolio site and LinkedIn (leave a field empty rather than guess). The name also names their PDFs.
3. **Board PROFILE:** replace the sample "Alex Example" profile with the facts from `01-candidate-profile.md` and their CV. Facts only, no invented metrics. Put target roles, domains, pay floor and deal-breakers on the one `Target:` line, and keep the lines that start with `Experience`, `Skills` and `Rules`: the board's Settings splits the profile at them. Show it to the user and get a yes before saving.
4. Show the user a short summary of the filters and ask them to confirm.

## Publish

1. Publish `./board/index.html` as a Claude artifact, then declare its capabilities as `{"db":{},"downloads":{},"sample":{"webSearch":true}}`. Web search lets the board find and rank the ad when the user adds a job by its link.
2. Write `meta/sources` to its database: the boards from Search Sites as `groups`, the scan filters as plain sentences in `filters`, today's date in `updated` (written like `21 Dec 2026`), and the location and company rules in `rules`:
   `{city, country, remoteFrom[], offices[], relocate, skip[]}`. `remoteFrom` lists where remote jobs may hire from, as country names in English or `EU`, `Europe`, `EMEA`, `Anywhere`. `offices` lists the main city of each area they'd commute to. `relocate` is true only if they'd move for a job. `skip` lists company names they never want to see. The board flags jobs that break these rules and deletes scanned jobs that fail them, so get them right; the user can change them later in Settings › Scan filters.
3. Add `Job hunt board artifact: <slug>` to `CLAUDE.md`.
4. Tell the user the board's link and that `/scrape`, followed by "sync the results to the board", fills it.

To change filters later, the user runs `/board-setup` again, or edits them in the board's Settings. On a re-run, ask only about the parts they want to change, then update both files and `meta/sources`, keeping any of its fields you didn't change. If `meta/profile` exists, the user edited their profile in Settings and the board uses that instead of PROFILE. Don't overwrite it: tell them to make the change in Settings.
