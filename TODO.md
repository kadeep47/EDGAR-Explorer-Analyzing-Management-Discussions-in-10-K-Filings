# TODO

## Basic information

This file tracks what this project still needs: features to build and
implementation work to do. Every entry, in either section, must say:

- **Why** — why this is needed at all.
- **When** — when it is needed (the trigger, milestone or date that makes it due).
- **Timeline** — the expected timeline to do it once it is due.

Add new entries under the right section, keep the checkboxes honest, and move
finished entries to the bottom with the date they were done. Record the work in
the commits and in `CHANGELOG.md` where this repo has one.

## Features

Feature work: new capabilities this project should gain. One entry per feature.

_No feature entries yet._

## Implementation

Implementation work: building, fixing, cleaning up and improving what exists.
One entry per piece of work, each with why, when and timeline as above.

- [ ] **Run R syntax & sample-run verification** — run `parse()` on every file
  in `code/` and test `Rscript code/cik_year.r` on a single company/year sample
  with `SEC_USER_AGENT` set.
  - **Why:** `R` / `Rscript` were not installed during the 2026-12-29 cleanup
    pass, so only static checks (balanced delimiters, trailing newlines,
    no hardcoded paths/emails) were run.
  - **When:** before relying on the refactored scripts in production or merging
    PR #2 if runtime verification is required.
  - **Timeline:** ~15 minutes on a machine with R, `edgar`, and `quantmod`.

- [ ] **Externalize pre-existing bulk `data/` files (> 5 MB)** — decide whether
  to move historical files in `data/Edgar filings_full text/` (748 MB) and
  `data/Master Indexes/` (265 MB, including uncompressed duplicates
  `2011QTR1master` and `2017QTR3master`) to external storage (R2/Drive) or Git
  LFS, keeping only a small sample in git.
  - **Why:** keeps the public repo lightweight and aligned with the 5 MB file
    rule in `AGENTS.md`. Future bulk downloads are already blocked by
    `.gitignore`.
  - **When:** when the owner picks an external storage location.
  - **Timeline:** one short PR (history rewrite optional, owner approval needed).

## Completed

- [x] **Codebase cleanup, tech-debt removal and optimisation** — completed
  2026-12-29.
  - **Changed:** extracted shared `code/edgar_helpers.r`; refactored
    `code/cik_year.r`, `code/DJI.r`, `code/S&P_500.r`, and
    `code/possible_index.r` (fixed undefined `dowjones_companies`, vector
    filename bugs, invalid `getSymbols("^GSPC")` CIK misuse, missing `quantmod`
    check; removed unconditional `install.packages()`, hardcoded
    `setwd("path/to/directory")`, and placeholder `@trester.com` emails; added
    `SEC_USER_AGENT` and `0.15s` SEC rate limiting); added `.gitignore`,
    `.env.example`, `GEMINI.md`, `CHANGELOG.md`, `docs/decisions.md`, and
    `docs/prompts/`; aligned `README.md`, `AGENTS.md`, `docs/structure.txt`, and
    `docs/links.txt`.
  - **Verified:** ran `check-branch-name.sh`, `check-tracking.sh origin/master`,
    and Python static checks across all R scripts (balanced delimiters, no
    hardcoded placeholders, trailing newlines). `R`/`Rscript` not installed on
    this machine (flagged above as follow-up).
  - **Why:** every idea here has gone through multiple iterations and changes
    without a dedicated cleanup pass, so debt and misalignment accumulate.
  - **When:** before the next feature iteration on this repo, or whenever an
    agent next picks this repo up — whichever comes first.
  - **Timeline:** completed in one focused pass (2026-12-29).
