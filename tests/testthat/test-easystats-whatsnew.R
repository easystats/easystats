test_that("easystats_whatsnew, invalid package names", {
  expect_error(
    easystats_whatsnew("foo"),
    regexp = "Package(s) foo are no valid",
    fixed = TRUE
  )
})

test_that(".latest_news, section handling", {
  two <- c("# pkg 2.0", "", "* a", "", "# pkg 1.0", "", "* b")
  expect_identical(.latest_news(two, "pkg"), c("", "* a", ""))
  one <- c("# pkg 1.0", "", "* b")
  expect_identical(.latest_news(one, "pkg"), c("", "* b"))
  expect_identical(.latest_news("# pkg 1.0", "pkg"), character())
})
