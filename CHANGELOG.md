# Changelog

All notable changes to this project are documented here, newest first.

## 2026-12-29

### Added
- `code/edgar_helpers.r` with shared helpers (`ensure_packages`, `get_sec_user_agent`, `get_output_dir`, `sanitize_filename`, `download_mda_by_year`) enforcing `SEC_USER_AGENT` and SEC fair-access rate limiting (`0.15s` delay).
- `.gitignore` to exclude `.env` files, R session artifacts, IDE/OS files, and future bulk data downloads (`data/processed/`, `*.rds`, `*.Rda`, `*.gz`).
- `.env.example` documenting `SEC_USER_AGENT`, `EDGAR_OUTPUT_DIR`, and `SP500_CIK_FILE` with no secret values.
- Project memory and agent tracking files: `GEMINI.md`, `CHANGELOG.md`, `docs/decisions.md`, `docs/prompts/README.md`, and `docs/prompts/2026-12-29_codebase-cleanup-tech-debt.md`.

### Changed
- Refactored `code/cik_year.r`, `code/DJI.r`, and `code/S&P_500.r` to use `code/edgar_helpers.r`, remove unconditional `install.packages()`, remove hardcoded `setwd("path/to/directory")`, and read `SEC_USER_AGENT` from the environment instead of placeholder `@trester.com` emails.
- Refactored `code/possible_index.r` to check/load `quantmod`, loop over a named `INDEX_SYMBOLS` vector instead of repeating `getSymbols()` seven times, and assign results into an isolated environment.
- Rewrote `README.md`, updated `AGENTS.md`, `docs/structure.txt`, and `docs/links.txt` to match the actual codebase and scripts.
- Updated `TODO.md` with completed cleanup details and follow-up items for R runtime verification and pre-existing large data files.

### Fixed
- `code/cik_year.r`: removed undefined `dowjones_companies$name` reference and vector-filename bug when downloading multiple CIKs.
- `code/DJI.r`: fixed vector-filename bug when passing multiple company names to `write.table()` and added validation for `dowjones::dji_components()$cik`.
- `code/S&P_500.r`: fixed invalid `getSymbols("^GSPC")` usage (returns an index ticker string, not constituent CIKs) and broken `sp500$cik` / `sp500$year` indexing by reading CIKs from a configurable CSV file.
- `code/possible_index.r`: added missing `quantmod` package check before calling `getSymbols()` and added trailing newline.
- `README.md`: replaced nonexistent `source("retrieve_10k_filings.R")`, wrong `loadRDS()` function name (now `readRDS()`), and `20XX` placeholders with accurate instructions.

## 2026-12-28

### Added
- `TODO.md` with the codebase cleanup, tech-debt removal, and optimisation task and reference in `AGENTS.md`.

## 2026-12-10

### Added
- `AGENTS.md` and `CLAUDE.md` with repository-specific AI agent rules.
