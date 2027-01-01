skill_file <- function() {
  path <- system.file("skills", "easystats", "SKILL.md", package = "easystats")
  if (!nzchar(path)) {
    path <- testthat::test_path("..", "..", "inst", "skills", "easystats", "SKILL.md")
  }
  path
}

test_that("SKILL.md exists and has valid front matter", {
  lines <- readLines(skill_file(), warn = FALSE)
  expect_identical(lines[1], "---")
  end <- which(lines == "---")[2]
  expect_false(is.na(end))
  front <- lines[2:(end - 1)]
  expect_true(any(front == "name: easystats"))
  expect_true(any(grepl("^description: .+", front)))
})

test_that("functions named in SKILL.md are exported", {
  txt <- paste(readLines(skill_file(), warn = FALSE), collapse = "\n")
  refs <- unique(regmatches(
    txt,
    gregexpr("[A-Za-z][A-Za-z0-9.]*::[A-Za-z_][A-Za-z0-9._]*(?=[(])", txt, perl = TRUE)
  )[[1]])
  refs <- refs[!startsWith(refs, "btw::")]
  expect_gt(length(refs), 20)
  for (ref in refs) {
    parts <- strsplit(ref, "::", fixed = TRUE)[[1]]
    expect_true(
      parts[2] %in% getNamespaceExports(parts[1]),
      info = paste(ref, "is not exported")
    )
  }
})
