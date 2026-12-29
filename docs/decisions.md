# Decisions

Append-only log, newest first. Every entry records status (`added` / `changed` / `rejected` / `removed` / `pivot`), context, options considered, decision, reasoning, and what would make us revisit it.

## 2026-12-29 — Keep pre-existing bulk `data/` files in git for now

- **Status:** deferred / kept as-is (documented in `TODO.md` and `.gitignore`)
- **Context:** `data/Edgar filings_full text/` (748 MB) and `data/Master Indexes/` (265 MB) contain files over 5 MB committed when the repository was created. Two files (`2011QTR1master`, `2017QTR3master`) are also uncompressed duplicates of `.gz` files.
- **Options considered:**
  1. Delete all bulk files from the branch in this PR.
  2. Rewrite git history to purge large blobs.
  3. Keep existing tracked files untouched in this PR, block *new* bulk downloads in `.gitignore`, and track external-storage migration as a separate owner-reviewed follow-up in `TODO.md`.
- **Decision:** Option 3.
- **Why:** Deleting tracked files without owner sign-off breaks anyone expecting the existing sample corpus, and deleting them in a normal commit does not shrink git history anyway. History rewriting is destructive and requires explicit owner approval on a public repo.
- **Revisit when:** The owner chooses an external storage destination (e.g. R2/Drive) or Git LFS for the historical corpus.

## 2026-12-29 — Extract shared `code/edgar_helpers.r` and replace placeholder emails with `SEC_USER_AGENT`

- **Status:** added / changed
- **Context:** `code/cik_year.r`, `code/DJI.r`, and `code/S&P_500.r` duplicated download logic, called `install.packages()` unconditionally, hardcoded `setwd("path/to/directory")`, used placeholder `@trester.com` emails, and contained copy-paste bugs (`dowjones_companies` undefined in `cik_year.r`; `getSymbols("^GSPC")` misused as CIK list in `S&P_500.r`).
- **Options considered:**
  1. Patch each script independently.
  2. Extract shared helpers into `code/edgar_helpers.r` and have all scripts delegate to it.
- **Decision:** Option 2.
- **Why:** Eliminates duplicated download/error-handling code, centralizes SEC EDGAR fair-access compliance (`SEC_USER_AGENT` env var and `0.15s` delay), and keeps each entrypoint script concise and readable.
- **Revisit when:** The project grows into a formal R package with `R/` and `DESCRIPTION`.

## 2026-12-29 — Require explicit constituent CIK CSV in `code/S&P_500.r`

- **Status:** changed
- **Context:** `quantmod::getSymbols("^GSPC")` only downloads the S&P 500 price series and returns `"GSPC"`; it does not provide constituent company tickers or CIKs.
- **Options considered:**
  1. Scrape Wikipedia or an external website inside the script.
  2. Accept a local CSV with a `cik` column via `SP500_CIK_FILE` (default `data/sp500_ciks.csv`) and fail with an actionable message if absent.
- **Decision:** Option 2.
- **Why:** Keeps the script dependency-free, predictable, and safe against fragile third-party HTML scraping changes during a cleanup pass.
- **Revisit when:** Adding a dedicated constituent-fetching feature in a future PR.
