skip_if_not_installed("knitr")
skip_if(interactive(), "This test is not run in interactive mode")
skip_on_cran()

check_dashboard_script <- function(file, mod) {
  code <- readLines(file)
  expect_true(any(grepl("model = mod,", code, fixed = TRUE)))
  expect_true(any(grepl("list(ci = 0.9)", code, fixed = TRUE)))
  expect_true(any(grepl("performance::check_model", code, fixed = TRUE)))

  # the script runs and reproduces the parameters table
  env <- new.env()
  env$mod <- mod
  grDevices::pdf(NULL)
  on.exit(grDevices::dev.off(), add = TRUE)
  utils::capture.output(suppressMessages(suppressWarnings(
    eval(parse(file), env)
  )))
  expect_s3_class(env$table_parameters, "parameters_model")
  expect_equal(
    as.data.frame(env$table_parameters)$CI_low,
    as.data.frame(parameters::model_parameters(mod, ci = 0.9))$CI_low,
    tolerance = 1e-6
  )
}

test_that(".export_dashboard_code() writes a runnable script", {
  skip_if_not_installed("DT")
  withr::with_tempdir(code = {
    mod <- lm(wt ~ mpg, mtcars)
    .export_dashboard_code(
      code_file = "dashboard_code.R",
      rmd_dir = system.file("templates/easydashboard.Rmd", package = "easystats"),
      model_name = "mod",
      check_model_args = NULL,
      parameters_args = list(ci = 0.9),
      performance_args = NULL
    )
    expect_true(file.exists("dashboard_code.R"))
    check_dashboard_script("dashboard_code.R", mod)
  })
})

test_that("model_dashboard() exports the code of the dashboard", {
  skip_if_not_installed("flexdashboard")
  skip_if_not_installed("DT")
  skip_if_not_installed("mockery")
  skip_on_covr()

  # rendering needs pandoc, which is not part of this test
  mockery::stub(model_dashboard, "rmarkdown::render", NULL)

  withr::with_tempdir(code = {
    mod <- lm(wt ~ mpg, mtcars)
    model_dashboard(
      mod,
      parameters_args = list(ci = 0.9),
      quiet = TRUE,
      browse_html = FALSE,
      code_file = "dashboard_code.R"
    )
    check_dashboard_script("dashboard_code.R", mod)
  })
})

test_that("model_dashboard() writes no script by default", {
  skip_if_not_installed("flexdashboard")
  skip_if_not_installed("DT")
  skip_if_not_installed("mockery")
  skip_on_covr()

  mockery::stub(model_dashboard, "rmarkdown::render", NULL)

  withr::with_tempdir(code = {
    mod <- lm(wt ~ mpg, mtcars)
    model_dashboard(mod, quiet = TRUE, browse_html = FALSE)
    expect_identical(list.files(pattern = "[.]R$"), character(0))
  })
})
