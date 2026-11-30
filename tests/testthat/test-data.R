root <- file.path("..", "..")
source(file.path(root, "R", "functions.R"))
source(file.path(root, "R", "codebook.R"))
units <- read.csv(file.path(root, "data", "units.csv"), stringsAsFactors = FALSE, encoding = "UTF-8")
codes <- read.csv(file.path(root, "data", "codes.csv"), stringsAsFactors = FALSE, encoding = "UTF-8")
codes$levesque_secondary[is.na(codes$levesque_secondary)] <- ""

test_that("both versions have the purpose statement and all 15 standards", {
  expect_equal(nrow(units), 32)
  expect_equal(as.vector(table(units$version)), c(16, 16))
  expect_setequal(units$standard, 0:15)
  expect_false(anyDuplicated(units$unit_id) > 0)
  expect_setequal(codes$standard, 0:15)
})

test_that("codes use codebook values and have rationales", {
  expect_length(check_codes(codes, allowed), 0)
  used <- unique(unlist(strsplit(codes$change_codes, ";")))
  expect_length(setdiff(used, change_codes), 0)
  expect_true(all(nchar(codes$rationale) > 10))
})

test_that("'unchanged' is coded exactly where the two texts are identical", {
  w <- reshape(units[, c("standard", "version", "text")], idvar = "standard", timevar = "version", direction = "wide")
  same <- w$standard[w$text.2013 == w$text.2025]
  expect_setequal(codes$standard[codes$change_codes == "unchanged"], same)
})

test_that("removal codes match the words that disappeared", {
  w <- reshape(units[, c("standard", "version", "text")], idvar = "standard", timevar = "version", direction = "wide")
  lost <- function(re) w$standard[grepl(re, tolower(w$text.2013)) & !grepl(re, tolower(w$text.2025))]
  coded <- function(code) codes$standard[grepl(code, codes$change_codes)]
  expect_setequal(lost("\\bequit"), coded("equity_language_removed"))
  expect_setequal(lost("\\bpreferred\\b"), coded("preference_language_removed"))
  expect_setequal(lost("\\bdivers"), coded("diversity_language_removed"))
})
