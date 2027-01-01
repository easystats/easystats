test_that("vignettes do not set author or date metadata (easystats#378)", {
  dir <- testthat::test_path("..", "..", "vignettes")
  skip_if_not(dir.exists(dir))
  files <- list.files(dir, pattern = "[.][Rr]md$", full.names = TRUE)
  skip_if(length(files) == 0L)
  for (f in files) {
    lines <- readLines(f, warn = FALSE)
    end <- which(trimws(lines) == "---")[2]
    skip_if(is.na(end))
    header <- lines[seq_len(end)]
    expect_false(any(grepl("^(author|date):", header)), info = basename(f))
  }
})
