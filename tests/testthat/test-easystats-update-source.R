test_that("easystats_update() passes source to install_latest()", {
  calls <- list()
  local_mocked_bindings(
    install_latest = function(source, ...) {
      calls[[length(calls) + 1L]] <<- source
      invisible()
    }
  )
  local_mocked_bindings(
    .easystats_deps = function() {
      data.frame(package = "a", local = "1", cran = "1", behind = FALSE, stringsAsFactors = FALSE)
    }
  )
  expect_silent(easystats_update("core", source = "github"))
  expect_identical(calls, list("github"))
  expect_message(easystats_update("all", source = "development"), NA)
  expect_identical(calls, list("github", "development"))
  expect_error(easystats_update(source = "foo"))
})
