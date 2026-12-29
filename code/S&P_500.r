# Download 10-K MD&A disclosures for S&P 500 companies (2011-2022).
# Requires SEC_USER_AGENT and a CSV file of constituent CIKs (column: `cik`).
# Optional:
#   SP500_CIK_FILE   (defaults to data/sp500_ciks.csv)
#   EDGAR_OUTPUT_DIR (defaults to data/processed/sp500)
#
# Note: quantmod::getSymbols("^GSPC") only returns the S&P 500 index price
# series, not its constituent company CIKs, so CIKs must be supplied via CSV.

source(file.path("code", "edgar_helpers.r"))

main <- function() {
  ensure_packages(c("edgar"))

  user_agent <- get_sec_user_agent()
  output_dir <- get_output_dir(file.path("data", "processed", "sp500"))
  cik_file <- trimws(Sys.getenv("SP500_CIK_FILE", unset = file.path("data", "sp500_ciks.csv")))

  if (!file.exists(cik_file)) {
    stop(
      sprintf(
        "Constituent CIK file not found: %s. Provide a CSV with a `cik` column via SP500_CIK_FILE.",
        cik_file
      ),
      call. = FALSE
    )
  }

  sp500 <- utils::read.csv(cik_file, stringsAsFactors = FALSE)
  if (!("cik" %in% names(sp500)) || nrow(sp500) == 0) {
    stop(sprintf("CIK file %s must contain a non-empty `cik` column.", cik_file), call. = FALSE)
  }

  download_mda_by_year(
    cik_numbers = sp500$cik,
    filing_years = 2011:2022,
    output_dir = output_dir,
    user_agent = user_agent,
    format = "rds",
    file_prefix = "sp500_mda"
  )
}

if (sys.nframe() == 0) {
  main()
}
