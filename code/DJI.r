# Download 10-K MD&A disclosures for Dow Jones Industrial Average components.
# Requires SEC_USER_AGENT to be set in the environment.
# Optional: EDGAR_OUTPUT_DIR (defaults to data/processed/dji).
# Note: requires a package or data source providing dji_components() with a `cik` column.

source(file.path("code", "edgar_helpers.r"))

main <- function() {
  ensure_packages(c("edgar", "dowjones"))

  user_agent <- get_sec_user_agent()
  output_dir <- get_output_dir(file.path("data", "processed", "dji"))

  dowjones_companies <- dowjones::dji_components()
  if (is.null(dowjones_companies$cik) || length(dowjones_companies$cik) == 0) {
    stop("dowjones::dji_components() did not return a non-empty `cik` column.", call. = FALSE)
  }

  download_mda_by_year(
    cik_numbers = dowjones_companies$cik,
    filing_years = 2011:2022,
    output_dir = output_dir,
    user_agent = user_agent,
    format = "tsv",
    file_prefix = "dji_mda"
  )
}

if (sys.nframe() == 0) {
  main()
}
