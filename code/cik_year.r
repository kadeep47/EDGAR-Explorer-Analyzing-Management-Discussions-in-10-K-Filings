# Download 10-K MD&A disclosures for a target set of CIKs (2011-2022).
# Requires SEC_USER_AGENT to be set in the environment.
# Optional: EDGAR_OUTPUT_DIR (defaults to data/processed/cik_sample).

source(file.path("code", "edgar_helpers.r"))

main <- function() {
  ensure_packages(c("edgar"))

  user_agent <- get_sec_user_agent()
  output_dir <- get_output_dir(file.path("data", "processed", "cik_sample"))

  # Sample oil & gas CIKs matching existing repo data:
  # 34088 (ExxonMobil), 93410 (Chevron), 1163165 (ConocoPhillips)
  cik_numbers <- c("34088", "93410", "1163165")
  filing_years <- 2011:2022

  download_mda_by_year(
    cik_numbers = cik_numbers,
    filing_years = filing_years,
    output_dir = output_dir,
    user_agent = user_agent,
    format = "tsv",
    file_prefix = "cik_sample_mda"
  )
}

if (sys.nframe() == 0) {
  main()
}
