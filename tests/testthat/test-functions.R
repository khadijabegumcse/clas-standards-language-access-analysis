source(file.path("..", "..", "R", "functions.R"))

test_that("quotes are matched despite PDF quirks", {
  pdf_text <- "Recognize the impact media cov-\nerage of negative events can have on the public’s  mental health."
  expect_true(quote_found("Recognize the impact media coverage of negative events can have on the public's mental health.", pdf_text))
  expect_true(quote_found("Recognize the impact media coverage of negative…", pdf_text))
  expect_false(quote_found("Recognize the impact of social media", pdf_text))
})

test_that("Cohen's kappa matches worked values", {
  expect_equal(cohen_kappa(c("a", "b", "a", "b"), c("a", "b", "a", "b")), 1)
  # 2x2 example: po = 0.8, pe = 0.5, so kappa = (0.8 - 0.5) / (1 - 0.5) = 0.6
  a <- c(rep("y", 5), rep("n", 5)); b <- c("y", "y", "y", "y", "n", "y", "n", "n", "n", "n")
  expect_equal(cohen_kappa(a, b), 0.6)
  expect_equal(kappa_label(0.65), "substantial")
  expect_true(is.na(cohen_kappa(c("a", "a"), c("a", "a"))))
})

test_that("word diff marks removals and additions", {
  expect_equal(word_diff("promotes CLAS and health equity through policy", "promotes CLAS through policy"),
               "promotes CLAS ~~and~~ ~~health~~ ~~equity~~ through policy")
  # any minimal diff is fine, as long as it reconstructs both texts
  d <- strsplit(word_diff("print and multimedia materials", "digital and print materials"), " ")[[1]]
  as_new <- gsub("\\*\\*", "", d[!grepl("^~~", d)])
  as_old <- gsub("~~", "", d[!grepl("^\\*\\*", d)])
  expect_equal(paste(as_new, collapse = " "), "digital and print materials")
  expect_equal(paste(as_old, collapse = " "), "print and multimedia materials")
  expect_equal(word_similarity("a b c", "a b c"), 1)
})

test_that("code checking reports unexpected values", {
  codes <- data.frame(x = c("a", "b", "z"))
  expect_length(check_codes(codes, list(x = c("a", "b"))), 1)
  expect_length(check_codes(codes, list(x = c("a", "b", "z"))), 0)
})
