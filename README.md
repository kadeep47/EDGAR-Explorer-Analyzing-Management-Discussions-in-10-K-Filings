# EDGAR Explorer: Analyzing Management Discussions in 10-K Filings

R scripts for retrieving SEC EDGAR 10-K filings (2011–2022) and extracting Item 7 Management's Discussion and Analysis (MD&A) sections for text analysis.

## Repository Layout

- `code/edgar_helpers.r` — shared helpers for package checks, SEC User-Agent loading, output directories, filename sanitization, and rate-limited MD&A downloads.
- `code/cik_year.r` — downloads MD&A disclosures for the sample oil & gas CIKs (`34088`, `93410`, `1163165`) matching the existing data in `data/`.
- `code/DJI.r` — downloads MD&A disclosures for Dow Jones Industrial Average components (requires a `dowjones` package providing `dji_components()` with a `cik` column).
- `code/S&P_500.r` — downloads MD&A disclosures for S&P 500 companies from a CSV of constituent CIKs (`SP500_CIK_FILE`, defaulting to `data/sp500_ciks.csv`).
- `code/possible_index.r` — reference helper to fetch major equity index price series via `quantmod`.
- `data/` — pre-existing historical EDGAR data committed when the repo was created (`Master Indexes/`, `Edgar filings_full text/`, and `MD&A section text/`).
- `docs/` — reference links, directory layout, `decisions.md`, and session prompt logs under `docs/prompts/`.

## Getting Started

1. Clone the repository and install the required R packages:

```r
install.packages(c("edgar", "quantmod"))
```

2. Set a descriptive SEC EDGAR User-Agent (required by SEC fair-access rules; see `.env.example`):

```bash
export SEC_USER_AGENT="EDGARExplorer you@example.com"
```

3. Run a script from the repository root:

```bash
Rscript code/cik_year.r
```

For S&P 500 runs, supply a CSV containing a `cik` column:

```bash
export SP500_CIK_FILE="path/to/sp500_ciks.csv"
Rscript code/S&P_500.r
```

Optional: set `EDGAR_OUTPUT_DIR` to override the default output folder under `data/processed/`.

## Reading Saved Data

- TSV outputs (`.txt`) written by `cik_year.r` and `DJI.r` can be loaded with `read.delim(...)`.
- RDS outputs (`.rds`) written by `S&P_500.r` can be loaded with `readRDS(...)`.

## SEC EDGAR Fair-Access & Data Hygiene

- Always identify requests with a real `SEC_USER_AGENT` (`AppName contact@domain.com`) and respect SEC's 10 requests/second limit (`edgar_helpers.r` pauses `0.15s` between iterations).
- Do not commit new bulk downloads, `.env` files, or files over 5 MB; `.gitignore` excludes `data/processed/`, future bulk data files, `*.rds`, `*.Rda`, and `*.gz`.

## Known Limitations

- `code/DJI.r` depends on a `dowjones::dji_components()` helper that is not on standard CRAN; provide an equivalent data source if unavailable.
- Pre-existing bulk files under `data/Edgar filings_full text/` and `data/Master Indexes/` remain tracked from initial commits; moving them to external storage is tracked in `TODO.md`.

## Future Work

- Supply a maintained S&P 500 / DJIA constituent CIK list script instead of manual CSVs.
- Extend coverage beyond 2022 filings.
- Add NLP cleaning, sentiment, and topic-modeling analysis scripts for extracted MD&A text.

## Contributing

Fork the repository, branch from `master`, and open a pull request.

## License

This project is licensed under the MIT License — see [LICENSE](LICENSE).

## Acknowledgments

- [edgarWebR](https://github.com/mwaldstein/edgarWebR) — R package for interacting with the SEC's EDGAR filing search and retrieval system.
- [edgar](https://github.com/Gunratan/edgar) — R tool for U.S. SEC EDGAR retrieval and parsing of corporate filings.
