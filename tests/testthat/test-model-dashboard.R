skip_if_not_installed("flexdashboard")
skip_if_not_installed("DT")
skip_if(interactive(), "This test is not run in interactive mode")
skip_on_cran()

test_that("it generates HTML for supported models", {
  skip_on_covr()

  withr::with_tempdir(code = {
    mod <- lm(wt ~ mpg, mtcars)
    model_dashboard(mod, quiet = TRUE, browse_html = FALSE)
    expect_true(file.exists("easydashboard.html"))
  })
})

test_that("it doesn't fail for unsupported models", {
  skip_on_covr()

  withr::with_tempdir(code = {
    filename <- "myfile.html"
    model_dashboard(
      NULL,
      output_file = filename,
      quiet = TRUE,
      browse_html = FALSE
    )
    expect_true(file.exists(filename))
  })
})

test_that("it opens HTML in browser in interactive context", {
  skip_if_not_installed("mockery")
  skip_on_covr()

  withr::with_tempdir(code = {
    mockery::stub(easystats::model_dashboard, "utils::browseURL", NULL)

    expect_silent(model_dashboard(NULL, quiet = TRUE, browse_html = TRUE))
    expect_invisible(model_dashboard(NULL, quiet = TRUE, browse_html = FALSE))
  })
})

test_that("errors name the failing code and the package to report to", {
  skip_if_not_installed("knitr")

  withr::with_tempdir(code = {
    mod <- lm(wt ~ mpg, data = mtcars)
    env <- new.env()
    env$params <- list(
      model = mod,
      model_name = "mod",
      check_model_args = list(show_dots = FALSE),
      parameters_args = list(ci = "a"),
      performance_args = NULL
    )
    # knit for HTML output, as `model_dashboard()` does, so that the widget of
    # the model information section is kept as HTML
    old_to <- knitr::opts_knit$get("rmarkdown.pandoc.to")
    knitr::opts_knit$set(rmarkdown.pandoc.to = "html")
    withr::defer(knitr::opts_knit$set(rmarkdown.pandoc.to = old_to))
    md_file <- knitr::knit(
      system.file("templates/easydashboard.Rmd", package = "easystats"),
      output = "easydashboard.md",
      envir = env,
      quiet = TRUE
    )
    md <- readLines(md_file)

    expect_true(any(grepl(
      "Something did not work as expected in the \"Parameter estimates\" section.",
      md,
      fixed = TRUE
    )))
    expect_true(any(grepl(
      "parameters::parameters(mod, ci = \"a\", verbose = FALSE)",
      md,
      fixed = TRUE
    )))
    expect_true(any(grepl("non-numeric argument to binary operator", md, fixed = TRUE)))
    expect_true(any(grepl("https://github.com/easystats/parameters/issues", md, fixed = TRUE)))
    # the other sections still work
    expect_false(any(grepl("\"Assumption checks\" section", md, fixed = TRUE)))
    expect_false(any(grepl("\"Indices of model fit\" section", md, fixed = TRUE)))
    expect_true(any(grepl("R2 (adj.)", md, fixed = TRUE)))
  })
})
