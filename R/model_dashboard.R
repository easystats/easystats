#' @title Generate a regression model summary from `easystats`
#'
#' @description
#'
#' A dashboard containing the following details for the entered regression model:
#'
#' - tabular summary of parameter estimates
#' - dot-and-whisker plot for parameter estimates
#' - tabular summary of indices for the quality of model fit
#' - collection of models for checking model assumptions
#' - text report
#' - model information table
#'
#' @return
#' An HTML dashboard.
#'
#' @param model A regression model object.
#' @param check_model_args A list of named arguments that are passed down to
#'   [performance::check_model()]. For further documentation and details
#'   about the arguments,
#'   see [this website](https://easystats.github.io/performance/reference/check_model.html).
#'   See also 'Examples'.
#' @param parameters_args A list of named arguments that are passed down to
#'   [parameters::model_parameters()]. For further documentation and details
#'   about the arguments,
#'   see [this website](https://easystats.github.io/parameters/reference/model_parameters.html).
#'   See also 'Examples'.
#' @param performance_args A list of named arguments that are passed down to
#'   [performance::model_performance()]. For further documentation and details
#'   about the arguments,
#'   see [this website](https://easystats.github.io/performance/reference/model_performance.html).
#'   See also 'Examples'.
#' @param output_file A string specifying the file name in [rmarkdown::render()].
#'   Default is `"easydashboard.html"`.
#' @param output_dir A string specifying the path to the output directory for
#'   report in `rmarkdown::render()`. Default is to use the working directory.
#' @param rmd_dir A string specifying the path to the directory containing the
#'   RMarkdown template file. By default, package uses the template shipped with
#'   the package installation (`inst/templates/easydashboard.Rmd`).
#' @param browse_html A logical deciding if the rendered HTML should be opened
#'   in the browser. Defaults to [interactive()].
#' @param code_file A string specifying the path of an R script. If not `NULL`,
#'   the R code that produces the dashboard is written to this file, so that the
#'   analysis can be reproduced without the dashboard. The script uses the
#'   object name given in `model` and the values of the `*_args` arguments.
#'   Default is `NULL` (no script is written).
#' @inheritParams rmarkdown::render
#'
#' @section Troubleshooting:
#' For models with many observations, or for more complex models in general,
#' generating the model assumptions plot might become very slow. One reason
#' is that the underlying graphic engine becomes slow for plotting many data
#' points. In such cases, setting the argument `check_model_args = list(show_dots = FALSE)`
#' might help. Furthermore, look at other arguments of `?performance::check_model`,
#' which can be set using `check_model_args`, to increase performance (in
#' particular the `check`-argument can help, to skip some unnecessary checks).
#'
#' @examplesIf interactive() && require("xml2", quietly = TRUE) && require("flexdashboard", quietly = TRUE)
#' # define a regression model
#' mod <- lm(wt ~ mpg, mtcars)
#'
#' # with default options
#' model_dashboard(mod)
#'
#' # customizing 'parameters' output: standardize coefficients
#' model_dashboard(mod, parameters_args = list(standardize = "refit"))
#'
#' # customizing 'performance' output: only show selected performance metrics
#' model_dashboard(mod, performance_args = list(metrics = c("AIC", "RMSE")))
#'
#' # customizing output of model assumptions plot: don't show dots (faster plot)
#' model_dashboard(mod, check_model_args = list(show_dots = FALSE))
#'
#' @export
model_dashboard <- function(model,
                            check_model_args = NULL,
                            parameters_args = NULL,
                            performance_args = NULL,
                            output_file = "easydashboard.html",
                            output_dir = getwd(),
                            rmd_dir = system.file("templates/easydashboard.Rmd", package = "easystats"),
                            quiet = FALSE,
                            browse_html = interactive(),
                            code_file = NULL) {
  insight::check_if_installed(c("DT", "flexdashboard"))

  # export R code that reproduces the dashboard
  if (!is.null(code_file)) {
    .export_dashboard_code(
      code_file = code_file,
      rmd_dir = rmd_dir,
      model_name = deparse1(substitute(model)),
      check_model_args = check_model_args,
      parameters_args = parameters_args,
      performance_args = performance_args
    )
  }

  # render report into HTML
  suppressWarnings(
    rmarkdown::render(
      input = rmd_dir,
      output_format = flexdashboard::flex_dashboard(
        orientation = "columns",
        vertical_layout = "fill",
        source_code = "embed"
      ),
      output_file = output_file,
      output_dir = output_dir,
      intermediates_dir = output_dir,
      quiet = quiet,
      params = list(
        model = model,
        check_model_args = check_model_args,
        parameters_args = parameters_args,
        performance_args = performance_args
      )
    )
  )

  # open dashboard
  report_path <- path.expand(file.path(output_dir, output_file))
  if (browse_html) {
    utils::browseURL(report_path)
  }
}


# Write the code chunks of the dashboard template into an R script. The script
# starts with the `params` list that the template reads.
.export_dashboard_code <- function(code_file,
                                   rmd_dir,
                                   model_name,
                                   check_model_args,
                                   parameters_args,
                                   performance_args) {
  insight::check_if_installed("knitr")

  template_code <- tempfile(fileext = ".R")
  on.exit(unlink(template_code), add = TRUE)
  # chunk option `eval` of the template refers to `is_supported`; the script
  # keeps the chunks that run for supported models
  knitr::purl(
    rmd_dir,
    output = template_code,
    documentation = 0L,
    quiet = TRUE,
    envir = list2env(list(is_supported = TRUE))
  )

  header <- c(
    "library(easystats)",
    "",
    "params <- list(",
    paste0("  model = ", model_name, ","),
    paste0("  check_model_args = ", deparse1(check_model_args), ","),
    paste0("  parameters_args = ", deparse1(parameters_args), ","),
    paste0("  performance_args = ", deparse1(performance_args)),
    ")",
    ""
  )
  template_lines <- readLines(template_code, warn = FALSE)
  # drop the default `params` assignment of `purl()`, which uses the values of
  # the YAML header, the dashboard-only `flexdashboard` call, and the
  # commented-out messages for unsupported models
  params_start <- which(template_lines == "params <-")
  if (length(params_start) > 0L) {
    after <- template_lines[-seq_len(params_start[1L])]
    params_end <- params_start[1L] + which(endsWith(after, ")"))[1L]
    template_lines <- template_lines[-(params_start[1L]:params_end)]
  }
  template_lines <- template_lines[
    !template_lines %in% c("library(flexdashboard)", "# cat(unsupported_message)")
  ]
  writeLines(c(header, template_lines), code_file)
  invisible(code_file)
}
