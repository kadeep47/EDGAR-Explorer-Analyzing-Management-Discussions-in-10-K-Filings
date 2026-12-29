# EDGAR Explorer: guide for AI agents

Shared rules: [kadeep47/agents-workflow](https://github.com/kadeep47/agents-workflow) `AGENTS.md` (a private rule book; if you can't open it, the rules below are enough to work here). This file adds what is specific to this repo and wins on conflicts.

## What this is
R scripts that download 10-K filings from SEC EDGAR (2011–2022), extract the Management's Discussion and Analysis (MD&A, Item 7) section, and save structured outputs for text analysis.

## Layout
- `code/`: R scripts (`edgar_helpers.r`, `cik_year.r`, `S&P_500.r`, `DJI.r`, `possible_index.r`).
- `data/`: pre-existing sample data (`Edgar filings_full text/`, `MD&A section text/`, `Master Indexes/`).
- `docs/`: `links.txt`, `structure.txt`, `decisions.md`, `prompts/`.
- `.env.example`: template for `SEC_USER_AGENT` and optional path overrides.

## Commands
- Install: in R, `install.packages(c("edgar", "quantmod"))`
- Configure: `export SEC_USER_AGENT="EDGARExplorer you@example.com"`
- Run sample CIK download: `Rscript code/cik_year.r`
- Run index series helper: `Rscript code/possible_index.r`

## Repo rules
1. Check scripts on a small sample (a few companies, one year) before full runs, and say what was run.
2. Public repo: anyone can read it. Never commit secrets, `.env` files, personal data or employer code, and open a PR for every change; the owner reviews and merges.
3. Follow SEC EDGAR fair-access rules: a descriptive `SEC_USER_AGENT` env var and at most 10 requests per second.
4. No new bulk downloads in git: files over 5 MB go to external storage with a script that rebuilds them (`.gitignore` blocks future bulk data files).
5. The default branch is `master`. Branch per change named `<type>/<YYYY-MM-DD>_master/<short-description>`, PR into `master`.

## Tracking files
- `CHANGELOG.md` — record every change, fix and removal in the same PR.
- `docs/decisions.md` — record added, changed, rejected or removed decisions with reasoning.
- `docs/prompts/` — record session prompts (redacted for public repo), outcome and handoff.
- `TODO.md` — tracks feature and implementation work with why, when and timeline.
