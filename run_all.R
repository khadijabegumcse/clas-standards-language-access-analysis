# Run the whole pipeline: tests, analysis, reliability, and (when possible) quote checks.
# Usage, from the repository folder: Rscript run_all.R
for (p in c("dplyr", "tidyr", "ggplot2", "testthat")) {
  if (!requireNamespace(p, quietly = TRUE)) stop("Please install the R package '", p, "' first.")
}
message("1/4 Tests"); source("tests/testthat.R")
message("2/4 Analysis"); source("R/02_analysis.R")
message("3/4 Reliability"); system2(file.path(R.home("bin"), "Rscript"), "R/03_reliability.R")
message("4/4 Quote verification")
if (Sys.which("pdftotext") == "") {
  message("  skipped: install poppler (pdftotext), then run R/00_download_sources.R and R/01_verify_quotes.R")
} else {
  source("R/00_download_sources.R")
  system2(file.path(R.home("bin"), "Rscript"), "R/01_verify_quotes.R")
}
message("Done. See results/summary.md and figures/.")
