# Download the official source documents listed in data/sources.csv into sources/.
# They are U.S. federal government works (public domain), so you may commit them.
# Usage: Rscript R/00_download_sources.R
sources <- read.csv("data/sources.csv", stringsAsFactors = FALSE)
dir.create("sources", showWarnings = FALSE)
for (i in seq_len(nrow(sources))) {
  dest <- file.path("sources", paste0(sources$source_id[i], ".pdf"))
  if (file.exists(dest) && file.size(dest) > 10000) {
    message("Already have ", dest)
    next
  }
  message("Downloading ", sources$url[i])
  ok <- tryCatch({
    utils::download.file(sources$url[i], dest, mode = "wb", quiet = TRUE, method = "libcurl",
                         headers = c("User-Agent" = "Mozilla/5.0 (research reproducibility script)"))
    TRUE
  }, error = function(e) { message("  failed: ", conditionMessage(e)); FALSE })
  if (ok) message("  saved ", dest, " (", round(file.size(dest) / 1024), " KB)")
}
