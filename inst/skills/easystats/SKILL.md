---
name: easystats
description: Use the easystats R packages for data wrangling, model parameters, model checks, effect sizes, Bayesian summaries, estimated means and contrasts, correlations, plots, and text reports. Use when a task involves fitting or summarizing statistical models in R and the easystats ecosystem is installed or requested.
---

# easystats

The easystats ecosystem is a set of R packages with a shared interface. `library(easystats)` attaches all core packages. Most functions take a fitted model as first argument and return a data frame with a `print()` method. Functions use the prefixes `data_*()` for data, `model_*()` and `check_*()` for models, `estimate_*()` for predictions, `report_*()` for text.

## Choose the package by task

| Task | Package | Main functions |
|------|---------|----------------|
| Extract information from any model | insight | `insight::get_data()`, `insight::find_formula()`, `insight::get_parameters()`, `insight::find_predictors()` |
| Data wrangling, standardizing, recoding | datawizard | `datawizard::data_rename()`, `datawizard::data_filter()`, `datawizard::standardize()`, `datawizard::categorize()`, `datawizard::data_tabulate()`, `datawizard::describe_distribution()` |
| Parameter tables, p-values, CIs | parameters | `parameters::model_parameters()`, `parameters::compare_parameters()`, `parameters::principal_components()`, `parameters::standardize_parameters()` |
| Model quality, assumptions, comparison | performance | `performance::check_model()`, `performance::model_performance()`, `performance::compare_performance()`, `performance::r2()`, `performance::check_collinearity()`, `performance::check_outliers()` |
| Effect sizes | effectsize | `effectsize::cohens_d()`, `effectsize::eta_squared()`, `effectsize::interpret_cohens_d()`, `effectsize::effectsize()` |
| Bayesian posterior summaries | bayestestR | `bayestestR::describe_posterior()`, `bayestestR::bayesfactor()`, `bayestestR::equivalence_test()`, `bayestestR::p_direction()`, `bayestestR::hdi()` |
| Marginal means, contrasts, slopes, predictions | modelbased | `modelbased::estimate_means()`, `modelbased::estimate_contrasts()`, `modelbased::estimate_slopes()`, `modelbased::estimate_relation()`, `modelbased::estimate_prediction()` |
| Correlations | correlation | `correlation::correlation()`, `correlation::cor_test()`, `correlation::cor_to_pcor()` |
| Plots | see | `see::theme_modern()`; `plot()` methods for most easystats outputs |
| Text reports | report | `report::report()`, `report::report_participants()`, `report::report_model()`, `report::report_performance()` |

## Common workflow

```r
library(easystats)

m <- lm(mpg ~ wt * cyl, data = mtcars)

model_parameters(m)          # coefficients, CIs, p-values
model_performance(m)         # R2, RMSE, AIC
check_model(m)               # diagnostic plots
estimate_means(m, by = "wt") # marginal means
report(m)                    # APA-style text
```

## Rules for agents

1. Call `?function` or `help(package = "easystats")` before using an argument that is not listed here. Argument names differ between packages (`ci`, `ci_method`, `test`, `standardize`).
2. Pass the fitted model object, not a formula, to `model_parameters()`, `model_performance()`, `check_model()`, `estimate_means()`, and `report()`.
3. Use `insight::get_data()` to retrieve the data of a fitted model. Do not rebuild it from the call.
4. Use `datawizard::standardize()` for z-scores and `parameters::standardize_parameters()` for standardized coefficients.
5. Use `performance::check_model()` before interpreting a model. Run `performance::check_collinearity()` and `performance::check_outliers()` when the plot shows problems.
6. Use `parameters::model_parameters(model, exponentiate = TRUE)` for odds ratios of logistic models.
7. Format output with `display()`, `print_md()`, or `print_html()`. These work on most easystats result objects.
8. List all easystats arguments with `easystats::easystats_arguments()`. Check installed versions with `easystats::easystats_packages()`, update with `easystats::easystats_update()`, and read the development news with `easystats::easystats_whatsnew()`.
9. Cite with `easystats::easystats_citations()` and `citation("package")`.

## Further reading

- Website: <https://easystats.github.io/easystats/>
- Workflow vignettes: `vignette("workflow_easystats", package = "easystats")`
- List of functions: `vignette("list_of_functions", package = "easystats")`
- Conventions: `vignette("conventions", package = "easystats")`
- Agents can load this file with `btw::btw_skill_install_package("easystats")`.
