# Shared helpers for EDGAR 10-K MD&A download scripts.

#' Ensure required R packages are installed before running a script.
#' Fails with an actionable install command instead of mutating the library.
ensure_packages <- function(packages) {
  missing <- packages[!vapply(packages, requireNamespace, logical(1), quietly = TRUE)]
  if (length(missing) > 0) {
    pkgs_str <- paste(sprintf('"%s"', missing), collapse = ", ")
    stop(
      sprintf("Missing required package(s): %s. Install them with: install.packages(c(%s))",
              paste(missing, collapse = ", "), pkgs_str),
      call. = FALSE
    )
  }
}

#' Read the SEC EDGAR User-Agent from SEC_USER_AGENT.
#' SEC fair-access policy requires a descriptive app name and contact email.
get_sec_user_agent <- function() {
  user_agent <- trimws(Sys.getenv("SEC_USER_AGENT", unset = ""))
  if (!nzchar(user_agent)) {
    stop(
      paste(
        "SEC_USER_AGENT is not set.",
        "Set it in your environment (e.g. export SEC_USER_AGENT='EDGARExplorer you@example.com')",
        "to comply with SEC EDGAR fair-access rules."
      ),
      call. = FALSE
    )
  }
  user_agent
}

#' Resolve the output directory from EDGAR_OUTPUT_DIR or a repo-relative default.
get_output_dir <- function(default_dir = file.path("data", "processed")) {
  out_dir <- trimws(Sys.getenv("EDGAR_OUTPUT_DIR", unset = ""))
  if (!nzchar(out_dir)) {
    out_dir <- default_dir
  }
  dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)
  out_dir
}

#' Sanitize a label for safe use in a filename.
sanitize_filename <- function(x) {
  cleaned <- gsub("[^A-Za-z0-9._-]+", "_", as.character(x))
  gsub("^_+|_+$", "", cleaned)
}

#' Download MD&A sections (Item 7) by filing year with SEC rate limiting.
#'
#' @param cik_numbers Character or numeric vector of CIK numbers.
#' @param filing_years Integer vector of filing years.
#' @param output_dir Directory where extracted outputs are written.
#' @param user_agent Descriptive SEC EDGAR User-Agent string.
#' @param format Either "tsv" (write.table) or "rds" (saveRDS).
#' @param file_prefix Filename prefix (defaults to "mgmt_disclosure").
#' @param delay_sec Seconds to pause between requests (SEC cap: 10 req/s).
download_mda_by_year <- function(
  cik_numbers,
  filing_years,
  output_dir,
  user_agent,
  format = c("tsv", "rds"),
  file_prefix = "mgmt_disclosure",
  delay_sec = 0.15
) {
  ensure_packages(c("edgar"))
  format <- match.arg(format)
  dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)

  ciks <- as.character(cik_numbers)
  ciks <- ciks[nzchar(trimws(ciks))]
  if (length(ciks) == 0) {
    stop("cik_numbers must contain at least one valid CIK.", call. = FALSE)
  }

  prefix <- sanitize_filename(file_prefix)
  results <- list()

  for (year in filing_years) {
    tryCatch(
      {
        mgmt_disclosure <- edgar::getMgmtDisc(
          cik.no = ciks,
          filing.year = year,
          useragent = user_agent
        )

        ext <- if (format == "tsv") "txt" else "rds"
        file_name <- file.path(output_dir, sprintf("%s_%s.%s", prefix, year, ext))

        if (format == "tsv") {
          utils::write.table(
            mgmt_disclosure,
            file = file_name,
            sep = "\t",
            quote = FALSE,
            row.names = FALSE
          )
        } else {
          saveRDS(mgmt_disclosure, file = file_name)
        }

        results[[as.character(year)]] <- file_name
        message(sprintf("Saved MD&A output for %s to %s", year, file_name))
      },
      error = function(e) {
        warning(
          sprintf("Error obtaining MD&A for %s: %s", year, conditionMessage(e)),
          call. = FALSE
        )
      }
    )

    if (delay_sec > 0) {
      Sys.sleep(delay_sec)
    }
  }

  invisible(results)
}
