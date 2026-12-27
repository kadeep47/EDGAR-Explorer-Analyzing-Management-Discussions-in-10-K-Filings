# EDGAR Explorer: guide for AI agents

Shared rules: [kadeep47/agents-workflow](https://github.com/kadeep47/agents-workflow) `AGENTS.md` (a private rule book; if you can't open it, the rules below are enough to work here). This file adds what is specific to this repo and wins on conflicts.

## What this is
R scripts that download 10-K filings from SEC EDGAR for S&P 500 companies (2011–2022), extract the Management's Discussion and Analysis (MD&A) section, and prepare it for text analysis.

## Layout
- `code/`: R scripts (`cik_year.r`, `S&P_500.r`, `DJI.r`, `possible_index.r`).
- `data/`: master indexes, full-text filings and extracted MD&A text.
- `docs/`: notes on structure and source links.

## Commands
- Install: in R, `install.packages(c("quantmod", "edgar"))`
- Run: `Rscript code/cik_year.r` (or source the scripts in R)

## Repo rules
1. Check scripts on a small sample (a few companies, one year) before full runs, and say what was run.
2. Public repo: anyone can read it. Never commit secrets, `.env` files, personal data or employer code, and open a PR for every change; the owner reviews and merges.
3. Follow SEC EDGAR fair-access rules: a descriptive User-Agent and at most 10 requests per second.
4. No new bulk downloads in git: files over 5 MB go to external storage with a script that rebuilds them.
5. The default branch is `master`. Branch per change named `<type>/<YYYY-MM-DD>_master/<short-description>`, PR into `master`.

## TODO

`TODO.md` tracks this repo's feature and implementation work. Check it before starting work, and keep it current: every entry says why it is needed, when it is needed, and its timeline.
