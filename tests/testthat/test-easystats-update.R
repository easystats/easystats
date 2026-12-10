mock_table <- function(behind) {
  data.frame(
    package = c("a", "bb"),
    cran = c("2.0", "3.0"),
    local = c("1.0", "1.1"),
    behind = behind,
    stringsAsFactors = FALSE
  )
}

test_that("easystats_update checks dependencies when core packages are current", {
  local_mocked_bindings(
    .easystats_version = function() mock_table(c(FALSE, FALSE)),
    .easystats_deps = function() mock_table(c(TRUE, TRUE))
  )
  local_mocked_bindings(menu = function(...) 2L, .package = "utils")
  out <- capture.output(
    msg <- capture_messages(easystats_update("all")),
    type = "output"
  )
  expect_match(out[1], "easystats-packages are up to date", fixed = TRUE)
  expect_identical(msg[1], "The following packages are out of date:\n")
  expect_identical(msg[2], " * a  (1.0 -> 2.0)\n * bb (1.1 -> 3.0)\n")
})

test_that("easystats_update ignores NA in the behind column", {
  local_mocked_bindings(
    .easystats_version = function() mock_table(c(NA, FALSE))
  )
  expect_output(easystats_update("core"), "up to date")
})
