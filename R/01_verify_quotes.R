# Check that every quoted unit in data/units.csv appears verbatim in its source PDF.
# Needs the PDFs in sources/ (run R/00_download_sources.R) and the pdftotext tool
# (poppler-utils on Linux, `brew install poppler` on macOS, or Xpdf tools on Windows).
# Usage: Rscript R/01_verify_quotes.R
source("R/functions.R")
units <- read.csv("data/units.csv", stringsAsFactors = FALSE, encoding = "UTF-8")
sources <- read.csv("data/sources.csv", stringsAsFactors = FALSE)

if (Sys.which("pdftotext") == "") stop("pdftotext not found: install poppler-utils (Linux) or poppler (macOS).")

source_text <- list()
for (id in sources$source_id) {
  pdf <- file.path("sources", paste0(id, ".pdf"))
  if (!file.exists(pdf)) stop("Missing ", pdf, ": run R/00_download_sources.R first.")
  txt <- tempfile(fileext = ".txt")
  system2("pdftotext", c("-enc", "UTF-8", shQuote(pdf), shQuote(txt)))
  source_text[[id]] <- paste(readLines(txt, encoding = "UTF-8", warn = FALSE), collapse = "\n")
}

units$found <- mapply(function(q, id) quote_found(q, source_text[[id]]), units$text, units$source_id)
dir.create("results", showWarnings = FALSE)
write.csv(units[, c("unit_id", "source_id", "found", "text")], "results/quote_verification.csv", row.names = FALSE)

cat(sprintf("%d of %d quotes found verbatim in their source documents.\n", sum(units$found), nrow(units)))
if (!all(units$found)) {
  cat("Not found (check these against the PDF):\n")
  print(units[!units$found, c("unit_id", "text")], row.names = FALSE)
  quit(status = 1)
}
