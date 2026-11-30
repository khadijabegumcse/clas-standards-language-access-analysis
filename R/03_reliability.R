# Intercoder reliability.
# Step 1 (no second coding yet): writes data/second_coder_sample.csv, a random sample of
#   units with the code columns left blank. A second coder fills it in independently,
#   using codebook.md, and saves it as data/codes_second_coder.csv.
# Step 2: run again to get Cohen's kappa for each coded variable.
# Usage: Rscript R/03_reliability.R [sample_fraction]
#   (default: every unit when there are fewer than 30, otherwise a random 30%)
source("R/functions.R")
args <- commandArgs(trailingOnly = TRUE)
frac <- if (length(args)) as.numeric(args[1]) else NA

units <- read.csv("data/units.csv", stringsAsFactors = FALSE, encoding = "UTF-8")
codes <- read.csv("data/codes.csv", stringsAsFactors = FALSE, encoding = "UTF-8")
key <- intersect(names(units), names(codes))[1]
code_vars <- setdiff(names(codes), c(key, "coder", "rationale"))

second_path <- "data/codes_second_coder.csv"
if (!file.exists(second_path)) {
  set.seed(2026)
  ids <- unique(codes[[key]])
  if (is.na(frac)) frac <- if (length(ids) < 30) 1 else 0.3   # small documents: code everything
  pick <- sample(ids, ceiling(frac * length(ids)))             # random order, so the coder sees no pattern
  if ("version" %in% names(units)) {                           # two versions of each text side by side
    shown <- reshape(units[, c(key, "theme", "version", "text")], idvar = c(key, "theme"),
                     timevar = "version", direction = "wide")
  } else {
    shown <- units[!duplicated(units[[key]]), intersect(c(key, "addressee", "domain", "text"), names(units))]
  }
  shown <- shown[match(pick, shown[[key]]), ]
  for (v in code_vars) shown[[v]] <- ""
  write.csv(shown, "data/second_coder_sample.csv", row.names = FALSE)
  cat(sprintf("Wrote data/second_coder_sample.csv with %d of %d units (%.0f%%).\n", nrow(shown), length(ids), 100 * frac))
  cat("Code them independently with codebook.md, without looking at data/codes.csv,\n")
  cat("save the file as data/codes_second_coder.csv, then run this script again.\n")
  quit(status = 0)
}

second <- read.csv(second_path, stringsAsFactors = FALSE, encoding = "UTF-8")
both <- merge(codes, second, by = key, suffixes = c("_first", "_second"))
agree_row <- function(label, a, b) {
  k <- cohen_kappa(a, b)
  data.frame(variable = label, units = sum(!is.na(b) & b != ""), percent_agreement = round(100 * mean(a == b, na.rm = TRUE), 1),
             cohen_kappa = round(k, 3), interpretation = kappa_label(k))
}
res <- do.call(rbind, lapply(code_vars, function(v) {
  a <- as.character(both[[paste0(v, "_first")]]); b <- as.character(both[[paste0(v, "_second")]])
  a[is.na(a)] <- ""; b[is.na(b)] <- ""
  if (!any(grepl(";", c(a, b), fixed = TRUE))) return(agree_row(v, a, b))
  # Several codes per unit, separated by ';': agreement on each code as present or absent.
  labels <- sort(unique(unlist(strsplit(c(a, b), ";", fixed = TRUE))))
  do.call(rbind, lapply(labels, function(l) {
    has <- function(x) vapply(strsplit(x, ";", fixed = TRUE), function(y) l %in% y, logical(1))
    agree_row(paste0(v, ": ", l), has(a), has(b))
  }))
}))
dir.create("results", showWarnings = FALSE)
write.csv(res, "results/reliability.csv", row.names = FALSE)
print(res, row.names = FALSE)
disagree <- both[Reduce(`|`, lapply(code_vars, function(v) both[[paste0(v, "_first")]] != both[[paste0(v, "_second")]])), ]
write.csv(disagree, "results/disagreements_to_discuss.csv", row.names = FALSE)
cat(sprintf("\n%d units with at least one disagreement written to results/disagreements_to_discuss.csv\n", nrow(disagree)))
