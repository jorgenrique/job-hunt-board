# Search Queries for Job Scraper

<!-- From job-hunt-board. Replace every {PLACEHOLDER} with your own values (see "Your settings"). -->

## Your settings

Fill these in once. Every query, filter and the board's CONFIG block use the same values.

| Placeholder | What it means | Example |
|---|---|---|
| `{HOME_CITY}` | Where you live or want to work on-site | Lisbon |
| `{HOME_COUNTRY}` | Your country | Portugal |
| `{REGION}` | The wider area you accept remote roles from | Europe |
| `{REGION_COUNTRIES}` | Countries you can legally work in | EU/EEA, UK, Switzerland |
| `{TIMEZONE_RANGE}` | Time zones you can overlap with | CET ±2h |
| `{LOCAL_BOARD}` | Your country's biggest general job board | infojobs.net, stepstone.de, welcometothejungle.com |
| `{SALARY_FLOOR}` | Minimum pay you'd accept where you live | EUR 70K |
| `{EXCLUDED_COMPANIES}` | Companies you never want to see | (empty) |
| `{MAX_AGE_WEEKS}` | Oldest posting to keep | 6 |

## Installed portal CLIs (primary for `/scrape`)

`/scrape` discovers every portal skill under `.agents/skills/*/SKILL.md` and runs its CLI first. Shipped country-agnostic CLIs include `linkedin-search` and `freehire-search`; Danish demos and any skill you add with `/add-portal` are included the same way. You do **not** need a matching `site:` line below for those CLIs to run.

The `site:` query templates in this file are the **WebSearch fallback** — for portals without a CLI, company career pages, or when a CLI fails.

**Language scope:** write every query category in every language listed in your CLAUDE.md Languages table (typically 1-2, sometimes more). A posting requiring a language you have *not* declared, as a job condition, is excluded before scoring; a posting requiring a *higher level* than you declared in a language you *do* work in is flagged for your own judgment, not excluded — see `04-job-evaluation.md`'s Language Gate, the single source of truth for this rule. Translate each category's keywords rather than machine-translating word-for-word (e.g. "Frontend Developer" -> "Desarrollador Frontend", not a literal word-for-word translation) if you work in more than one language.

## Search Sites

Primary (general job boards; scaffold more with `/add-portal`):
- **linkedin.com/jobs** - LinkedIn job listings (filter: {HOME_COUNTRY} / {HOME_CITY}, and Remote in {REGION}); also covered by the `linkedin-search` CLI
- **freehire** - `freehire-search` CLI
- **Wellfound** - startup jobs (see below)
- **{LOCAL_BOARD}** - your country's largest general board (WebSearch fallback)

Secondary (company career pages via Google):
- Direct Google searches with `site:` filters on the common applicant-tracking systems (Ashby, Greenhouse, Lever) and on known target companies

**Wellfound** (https://wellfound.com/, formerly AngelList Talent). Startup jobs with salary and equity shown. Public role pages work without login in a browser: remote product design at https://wellfound.com/role/r/product-designer (~355 results in December 2026, mostly US) and by country at https://wellfound.com/role/l/product-designer/<your-country>. Read each card's location line and keep only "Remote only • Everywhere", "{REGION}" or one of `{REGION_COUNTRIES}`; drop "United States" ones. Applying needs a Wellfound login, so you apply yourself. Also try /role/r/design-lead, /role/r/head-of-design and /role/r/principal-designer.

## Scan filters

Used by every scan, CLI or browser, before scoring against the profile:
- **Disciplines:** product/UX design, design leadership, and design engineering.
- **Titles kept:** any title with principal, staff, lead, head, director, founding, senior or manager, plus plain "Product Designer" and "Design Engineer" titles (no seniority word needed).
- **Titles dropped:** junior, intern, graphic, brand, motion, visual, content, research, copy, marketing, art/creative director, hardware/mechanical/industrial/electronics engineer, game/level/UI artist, recruiter.
- **Locations:** remote in {REGION}, or on-site/hybrid in any of `{REGION_COUNTRIES}`. {HOME_CITY} and {HOME_COUNTRY} first. A US-posted ad that doesn't name {REGION} or your country counts as US-only.
- **Date:** posted in the last {MAX_AGE_WEEKS} weeks.
- **Companies excluded:** {EXCLUDED_COMPANIES}. Drop every role from these.
- **Design Engineer roles:** keep them, but flag any that need skills your profile lists as weak (see the Weak match areas in 04-job-evaluation.md).
- **Still open:** before a role goes on the board, open the company's own ad and confirm it hasn't closed. Aggregators keep closed roles for weeks.

## Query Categories

Queries are grouped by priority. Write **each category in every language from your Languages table** (see Language scope above). Combine each query with your location terms (e.g. your city, region, or metro area) where the site supports it.

**Organize by function, not job title.** The same underlying work carries different titles across companies and markets (a "Data Scientist" role at one employer may be posted as "Insights Analyst" or "Data Consultant" at another). Name each priority category after the function it covers, and list several plausible job titles as query variants within that category rather than betting an entire priority tier on one exact title string.

### Priority 1: Senior design leadership, hands-on

*The priorities below are an example for a senior designer. Reorder or rewrite them for your level.*

Principal, staff, lead and head-of-design roles where the work is still hands-on. Titles: Principal Product Designer, Staff Product Designer, Lead Product Designer, Design Lead, Head of Design, Head of Product Design, Founding Designer, Design Manager (player-coach).

```
site:linkedin.com/jobs "Principal Product Designer" {HOME_CITY} OR remote {REGION}
site:linkedin.com/jobs "Head of Design" {HOME_CITY} OR remote {REGION}
site:linkedin.com/jobs "Lead Product Designer" OR "Staff Product Designer" remote {REGION}
site:jobs.ashbyhq.com "Principal Product Designer" OR "Head of Design" {REGION}
site:boards.greenhouse.io "Principal Product Designer" OR "Staff Product Designer" {REGION} remote
site:jobs.lever.co "Head of Design" OR "Design Lead" {REGION} remote
site:linkedin.com/jobs "{HEAD_OF_DESIGN_IN_YOUR_LANGUAGE}" OR "Head of Design" {HOME_CITY}
site:{LOCAL_BOARD} "Lead Product Designer" OR "Product Design Lead" {HOME_CITY}
```

### Priority 2: Domain fit

Senior product design roles in the domains where your experience is strongest. Replace `{YOUR_DOMAINS}` with 3-5 of them (examples: B2B SaaS, fintech, health, AI and data platforms, developer tools, marketplaces, internal tools).

```
site:linkedin.com/jobs "Senior Product Designer" {YOUR_DOMAIN_1} remote {REGION}
site:jobs.ashbyhq.com "Senior Product Designer" {YOUR_DOMAIN_2} {REGION}
site:linkedin.com/jobs "Product Designer" "{YOUR_DOMAIN_3}" OR "{YOUR_DOMAIN_4}" remote {REGION}
site:linkedin.com/jobs "{SENIOR_PRODUCT_DESIGNER_IN_YOUR_LANGUAGE}" {HOME_CITY}
```

### Priority 3: Founding and first-designer roles

First design hire at a funded seed to Series B startup.

```
site:jobs.ashbyhq.com "Founding Designer" OR "Founding Product Designer" {REGION}
site:linkedin.com/jobs "Founding Product Designer" remote {REGION}
site:workatastartup.com "Founding Designer" remote
```

### Priority 4: Wider net

Adjacent titles that sometimes hide the same work.

```
site:linkedin.com/jobs "UX Lead" OR "Design Director" remote {REGION}
site:linkedin.com/jobs "Product Designer" "internal tools" {REGION}
site:linkedin.com/jobs "Senior UX Designer" B2B {HOME_CITY}
```

Skip: brand/motion/3D roles and junior titles. Keep Design Engineer and plain Product Designer roles (see Scan filters).

## Location Filter

You live in {HOME_CITY}, {HOME_COUNTRY}. Accept:
- Remote anywhere in {REGION} / your time zones ({TIMEZONE_RANGE}): ideal
- {HOME_CITY}, hybrid or on-site: ideal
- Remote "global" or US-remote that explicitly allows hires in {REGION}: acceptable, check time-zone overlap
- Other cities in {HOME_COUNTRY} with occasional travel: borderline
- Requires relocation: flag it; worth it only if the pay beats {SALARY_FLOOR} in {HOME_CITY} after cost of living
- US-only, or any posting requiring US work authorisation: drop (unless you have it)

## Language Filter

Your working languages and levels are in CLAUDE.md's Languages table. When filtering scraped results, apply `04-job-evaluation.md`'s Language Gate: a posting requiring a language you haven't declared at all is excluded; a posting requiring a higher level than you declared in a language you do work in is not excluded, flag it clearly instead (see `job-scraper/SKILL.md`'s Step 3 "Quick Fit Assessment" for how the flag surfaces in `/scrape` output). Postings simply *written* in a language you don't work in, that don't require it on the job, are fine.

## Date Filter

Only include jobs posted within the last {MAX_AGE_WEEKS} weeks, or with an application deadline that has not yet passed. If a posting date cannot be determined, include it but flag as "date unknown".

## Adapting Queries

If the user specifies a focus area, select queries from the matching category and also generate 2-3 custom queries for that focus. For example:
- "/scrape [focus_area]" -> relevant category queries + custom focus-specific queries
