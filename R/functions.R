# Shared helpers: quote checking against source PDFs, Cohen's kappa, word-level diffs
# and small table utilities. Base R plus dplyr.

#' Normalise text so a quote can be matched against PDF-extracted text:
#' straight quotes and dashes, no soft hyphens, words re-joined across line breaks,
#' single spaces, lower case.
normalise_text <- function(x) {
  x <- enc2utf8(as.character(x))
  u <- function(...) intToUtf8(c(...), multiple = TRUE)
  from <- u(0x2018, 0x2019, 0x02BC, 0x2032, 0x201C, 0x201D, 0x2010, 0x2011, 0x2013, 0x2014, 0x00A0, 0x00AD)
  to <- c("'", "'", "'", "'", "\"", "\"", "-", "-", "-", "-", " ", "")
  for (i in seq_along(from)) x <- gsub(from[i], to[i], x, fixed = TRUE)
  x <- gsub("-[ \t]*\n[ \t]*", "", x)
  x <- gsub("[[:space:]]+", " ", x)
  tolower(trimws(x))
}

#' Remove a trailing ellipsis marking a quote that was cut short.
strip_ellipsis <- function(x) {
  x <- enc2utf8(as.character(x))
  ell <- intToUtf8(0x2026)
  x <- ifelse(endsWith(x, ell), substr(x, 1, nchar(x) - 1), x)
  trimws(sub("\\.\\.\\.$", "", x))
}

#' TRUE when the quote appears in the source text, allowing for PDF spacing quirks.
quote_found <- function(quote, source_text) {
  q <- normalise_text(strip_ellipsis(quote))
  s <- normalise_text(source_text)
  grepl(q, s, fixed = TRUE) || grepl(gsub(" ", "", q), gsub(" ", "", s), fixed = TRUE)
}

#' Cohen's kappa for two coders' nominal codes on the same units.
cohen_kappa <- function(a, b) {
  stopifnot(length(a) == length(b))
  keep <- !(is.na(a) | is.na(b) | a == "" | b == "")
  a <- as.character(a[keep]); b <- as.character(b[keep])
  if (length(a) == 0) return(NA_real_)
  lv <- union(unique(a), unique(b))
  tab <- table(factor(a, lv), factor(b, lv))
  n <- sum(tab)
  po <- sum(diag(tab)) / n
  pe <- sum(rowSums(tab) * colSums(tab)) / n^2
  if (isTRUE(all.equal(pe, 1))) return(NA_real_)
  (po - pe) / (1 - pe)
}

#' Landis and Koch (1977) labels for kappa.
kappa_label <- function(k) {
  as.character(cut(k, c(-Inf, 0, .2, .4, .6, .8, 1),
                   c("poor", "slight", "fair", "moderate", "substantial", "almost perfect")))
}

#' Word-level difference between two strings, using the longest common subsequence.
#' Returns Markdown: removed words struck through, added words in bold.
word_diff <- function(old, new) {
  a <- strsplit(old, " ", fixed = TRUE)[[1]]
  b <- strsplit(new, " ", fixed = TRUE)[[1]]
  n <- length(a); m <- length(b)
  L <- matrix(0L, n + 1, m + 1)
  for (i in n:1) for (j in m:1) {
    L[i, j] <- if (a[i] == b[j]) L[i + 1, j + 1] + 1L else max(L[i + 1, j], L[i, j + 1])
  }
  out <- character(0); i <- 1; j <- 1
  while (i <= n && j <= m) {
    if (a[i] == b[j]) { out <- c(out, a[i]); i <- i + 1; j <- j + 1 }
    else if (L[i + 1, j] >= L[i, j + 1]) { out <- c(out, paste0("~~", a[i], "~~")); i <- i + 1 }
    else { out <- c(out, paste0("**", b[j], "**")); j <- j + 1 }
  }
  if (i <= n) out <- c(out, paste0("~~", a[i:n], "~~"))
  if (j <= m) out <- c(out, paste0("**", b[j:m], "**"))
  paste(out, collapse = " ")
}

#' Share of words kept from old to new (LCS length / longer text length).
word_similarity <- function(old, new) {
  a <- strsplit(old, " ", fixed = TRUE)[[1]]; b <- strsplit(new, " ", fixed = TRUE)[[1]]
  n <- length(a); m <- length(b)
  L <- matrix(0L, n + 1, m + 1)
  for (i in n:1) for (j in m:1) L[i, j] <- if (a[i] == b[j]) L[i + 1, j + 1] + 1L else max(L[i + 1, j], L[i, j + 1])
  L[1, 1] / max(n, m)
}

#' Count and percentage table for one column.
count_table <- function(df, var, total = nrow(df)) {
  df |>
    dplyr::count({{ var }}, name = "n") |>
    dplyr::mutate(percent = round(100 * n / total, 1)) |>
    dplyr::arrange(dplyr::desc(n))
}

#' A data frame as a GitHub Markdown table.
md_table <- function(df) {
  df <- as.data.frame(df)
  head <- paste0("| ", paste(names(df), collapse = " | "), " |")
  sep <- paste0("|", paste(rep("---", ncol(df)), collapse = "|"), "|")
  rows <- apply(df, 1, function(r) paste0("| ", paste(trimws(as.character(r)), collapse = " | "), " |"))
  paste(c(head, sep, rows), collapse = "\n")
}

#' Validate coded values against the codebook's allowed values.
check_codes <- function(codes, allowed) {
  problems <- character(0)
  for (col in names(allowed)) {
    bad <- setdiff(unique(as.character(codes[[col]])), as.character(allowed[[col]]))
    if (length(bad)) problems <- c(problems, sprintf("%s: unexpected values %s", col, paste(bad, collapse = ", ")))
  }
  problems
}
