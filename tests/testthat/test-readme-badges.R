test_that("README has no status or lifecycle badges (#432)", {
  skip_on_cran()
  path <- testthat::test_path("..", "..", "README.Rmd")
  skip_if_not(file.exists(path))
  readme <- tolower(readLines(path, warn = FALSE))
  expect_false(any(grepl("lifecycle|tinyverse", readme)))
})

test_that("easystats_downloads() is exported (#430)", {
  expect_true("easystats_downloads" %in% getNamespaceExports("easystats"))
})
