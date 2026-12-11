test_that("essential functions vignette is part of the website and the vignette overview", {
  root <- testthat::test_path("..", "..")
  skip_if_not(file.exists(file.path(root, "pkgdown", "_pkgdown.yaml")))
  expect_true(file.exists(file.path(root, "vignettes", "essential_functions.Rmd")))
  pkgdown_yaml <- readLines(file.path(root, "pkgdown", "_pkgdown.yaml"))
  expect_true(any(grepl("- essential_functions", pkgdown_yaml, fixed = TRUE)))
  overview <- readLines(file.path(root, "vignettes", "overview_of_vignettes.Rmd"))
  expect_true(any(grepl("articles/essential_functions.html", overview, fixed = TRUE)))
})
