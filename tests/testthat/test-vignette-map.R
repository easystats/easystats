test_that("package map vignette is part of the website and the vignette overview", {
  root <- testthat::test_path("..", "..")
  skip_if_not(file.exists(file.path(root, "pkgdown", "_pkgdown.yaml")))
  expect_true(file.exists(file.path(root, "vignettes", "package_map.Rmd")))
  pkgdown_yaml <- readLines(file.path(root, "pkgdown", "_pkgdown.yaml"))
  expect_true(any(grepl("- package_map", pkgdown_yaml, fixed = TRUE)))
  overview <- readLines(file.path(root, "vignettes", "overview_of_vignettes.Rmd"))
  expect_true(any(grepl("articles/package_map.html", overview, fixed = TRUE)))
})
