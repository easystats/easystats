# *easystats*: An R Framework for Easy Statistical Modeling, Visualization, and Reporting

[![downloads](https://cranlogs.r-pkg.org/badges/easystats)](https://cran.r-project.org/package=easystats)
[![total](https://cranlogs.r-pkg.org/badges/grand-total/easystats)](https://cranlogs.r-pkg.org/)

## What is *easystats*?

*easystats* is a collection of R packages, which aims to provide a
unifying and consistent framework to tame, discipline, and harness the
scary R statistics and their pesky models.

However, there is not (yet) an *unique* “easystats” way of doing data
analysis. Instead, start with one package and, when you’ll face a new
challenge, do check if there is an *easystats* answer for it in other
packages. You will slowly uncover how using them together facilitates
your life. And, who knows, you might even end up using them all.

![Hexagonal logos of the easystats packages: modelbased, report, see,
correlation, effectsize, easystats, bayestestR, insight, performance,
parameters, and datawizard.](reference/figures/logo_wall.png)

## Statement of Need

R is a powerful language for statistical computing, but its capabilities
are scattered across a fragmented landscape of packages. Conducting a
full analysis consisting of data manipulation, modeling, diagnostics,
interpretation, and visualization, often requires juggling multiple
tools with different syntax, design principles, outputs, and classes.
This creates barriers for newcomers and inefficiencies even for
experienced users.

The **easystats** ecosystem addresses this challenge by enabling a
seamless workflow from data exploration to result communication, while
nudging users toward good, reproducible and transparent statistical
practices with sensible defaults and clear documentation. The packages
in this ecosystem share consistent syntax and integrate seamlessly,
making robust analysis more accessible while reducing cognitive load for
novice and experienced R users alike.

The modular and lightweight nature of the **easystats** ecosystem
enables developers to use and integrate in other packages only the
necessary components. For example,
[insight](https://easystats.github.io/insight/), a dependency-free
package for retrieving model information, is utilized by 45 other CRAN
packages, such as [marginaleffects](https://marginaleffects.com/) and
[gtsummary](https://github.com/ddsjoberg/gtsummary). In contrast, the
[easystats](https://easystats.github.io/easystats/) meta-package
provides users with a cohesive experience, granting access to the entire
ecosystem and its consistent design principles without needing to know
the specific package of each function.

## Impact

*easystats* is part of the everyday toolkit of researchers across the
sciences, and part of the infrastructure of the R ecosystem. As of
December 2026:

- 📦 **45 million downloads** from CRAN since 2019, including 9.4
  million in the last 12 months. *insight* is in the **top 1%** of the
  25,000+ CRAN packages, and all ten *easystats* packages are in the top
  5%.
- 🔗 **253 CRAN packages** (about 1 in 100) depend on *easystats*, such
  as *modelsummary*, *marginaleffects*, *ggeffects*, *sjPlot*, *MuMIn*
  and *ggstatsplot*.
- 📚 Cited by **more than 13,000 publications**, 296 of which are among
  the 1% most cited in their field, and 365 of which appeared in
  journals such as *Nature*, *Science*, *PNAS*, *Nature Communications*
  and *eLife*.
- 🌍 Cited in **all 26 scientific fields** of the OpenAlex
  classification, from ecology and agriculture to psychology, medicine
  and neuroscience, by researchers in **180 countries**.
- 🏥 Used beyond universities: more than 1,600 citing publications have
  co-authors at hospitals or companies, and more than 1,200 at public
  agencies.
- 🎓 Taught in textbooks such as Andy Field’s *Discovering Statistics
  Using R and RStudio*, and recognized with the 2023 Mission Award of
  the Society for the Improvement of Psychological Science (SIPS).

See the [Impact
article](https://easystats.github.io/easystats/articles/impact.html) for
more figures, details and sources.

## Installation

[![CRAN_Status_Badge](https://www.r-pkg.org/badges/version/easystats)](https://cran.r-project.org/package=easystats)
[![insight status
badge](https://easystats.r-universe.dev/badges/easystats)](https://easystats.r-universe.dev)
[![R-CMD-check](https://github.com/easystats/easystats/workflows/R-CMD-check/badge.svg?branch=main)](https://github.com/easystats/easystats/actions)

| Type | Source | Command |
|:---|:---|:---|
| Release | CRAN | `install.packages("easystats")` |
| Development | r-universe | `install.packages("easystats", repos = "https://easystats.r-universe.dev")` |
| Development | GitHub | `remotes::install_github("easystats/easystats")` |

Finally, as *easystats* sometimes depends on some additional packages
for specific functions that are not downloaded by default. If you want
to benefit from the **full *easystats* experience** without any hiccups,
simply run the following:

\
`easystats``::`[`install_suggested`](https://easystats.github.io/easystats/reference/install_suggested.md)`(``)`

## Citation

To cite the package, run the following command:

``` r
citation("easystats")
To cite easystats in publications use:

  Makowski, Lüdecke, Ben-Shachar, Thériault, Girard, Patil, Wiernik, &
  Bacher (2022). easystats: Framework for Easy Statistical Modeling,
  Visualization, and Reporting. CRAN.
  doi:10.32614/CRAN.package.easystats
  <https://doi.org/10.32614/CRAN.package.easystats>

A BibTeX entry for LaTeX users is

  @Article{,
    title = {easystats: Framework for Easy Statistical Modeling, Visualization, and Reporting},
    author = {Dominique Makowski and Daniel Lüdecke and Mattan S. Ben-Shachar and Rémi Thériault and Jeffrey Girard and Indrajeet Patil and Brenton M. Wiernik and Etienne Bacher},
    journal = {CRAN},
    doi = {10.32614/CRAN.package.easystats},
    year = {2022},
    note = {R package},
    url = {https://easystats.github.io/easystats/},
  }
```

If you want to do this only for certain packages in the ecosystem, have
a look at this article on how you can do so!
<https://easystats.github.io/easystats/articles/citation.html>

## Getting started

Each *easystats* package has a different scope and purpose. This means
your **best way to start** is to explore and pick the one(s) that you
feel might be useful to you. However, as they are built with a “bigger
picture” in mind, you will realize that using more of them creates a
smooth workflow, as these packages are meant to work together. Ideally,
these packages work in unison to cover all aspects of statistical
analysis and data visualization.

- [**report**](https://easystats.github.io/report/): 📜 🎉 Automated
  statistical reporting of objects in R
- [**correlation**](https://easystats.github.io/correlation/): 🔗 Your
  all-in-one package to run correlations
- [**modelbased**](https://easystats.github.io/modelbased/): 📈 Estimate
  effects, group averages and contrasts between groups based on
  statistical models
- [**bayestestR**](https://easystats.github.io/bayestestR/): 👻 Great
  for beginners or experts of Bayesian statistics
- [**effectsize**](https://easystats.github.io/effectsize/): 🐉 Compute,
  convert, interpret and work with indices of effect size and
  standardized parameters
- [**see**](https://easystats.github.io/see/): 🎨 The plotting companion
  to create beautiful results visualizations
- [**parameters**](https://easystats.github.io/parameters/): 📊 Obtain a
  table containing all information about the parameters of your models
- [**performance**](https://easystats.github.io/performance/): 💪
  Models’ quality and performance metrics (R2, ICC, LOO, AIC, BF, …)
- [**insight**](https://easystats.github.io/insight/): 🔮 For
  developers, a package to help you work with different models and
  packages
- [**datawizard**](https://easystats.github.io/datawizard/): 🧙 Magic
  potions to clean and transform your data

## Frequently Asked Questions

**How is *easystats* different from the *tidyverse*?**

You’ve probably already heard about the
[**tidyverse**](https://tidyverse.org/), another very popular collection
of packages (*ggplot*, *dplyr*, *tidyr*, …) that also makes using R
easier. So, should you pick the *tidyverse* or *easystats*? **Pick
both!**

Indeed, these two ecosystems have been designed with very different
goals in mind. The *tidyverse* packages are primarily made to create a
new R experience, where data manipulation and exploration is intuitive
and consistent. On the other hand, **easystats** focuses more on the
final stretch of the analysis: understanding and interpreting your
results and reporting them in a manuscript or a report, while following
best practices. You can definitely use the *easystats* functions in a
*tidyverse* workflow!

> **easystats + tidyverse =** ❤️

**Can *easystats* be useful to advanced users and/or developers?**

Yes, definitely! **easystats** is built in terms of modules that are
general enough to be used inside other packages. For instance, the
*insight* package is made to easily implement support for
post-processing of pretty much all regression model packages under the
sun. We use it in all the *easystats* packages, but it is also used in
other non-easystats packages, such as
[**ggstatsplot**](https://github.com/IndrajeetPatil/ggstatsplot),
[**modelsummary**](https://github.com/vincentarelbundock/modelsummary/),
[**ggeffects**](https://github.com/strengejacke/ggeffects), and more.

**So why not in yours**?

Moreover, the *easystats* packages are very lightweight, with a minimal
set of dependencies, which again makes it great if you want to rely on
them.

**What are all the packages for? I’m lost!**

Statistical models are **scary monsters**, and *easystats* is the best
solution for expert and amateur stats hunters.

- **insight** contains the arsenal to capture them and dissect them. It
  is mostly meant to be used by experts who want to create their own
  tools.
- **performance** can be used to assess their scariness and value.
- **effectsize** is great to quantify and interpret their dangerousness
  (e.g., by how much variance they eat).
- **parameters** is useful to understand them by measuring their claws
  and taming them.
- **modelbased** allows you to unleash their power and use them at your
  service.
- **datawizard** contains useful potions and hunter equipment to survive
  in the stats jungle.
- **bayestestR** contains specific arrows and traps for a particular
  species of monsters (the monstrous Bayesians)
- **see** allows you to see clearer.

However, *easystats* can be used as a whole, by simply loading
[`library(easystats)`](https://easystats.github.io/easystats/) and using
the functions from various packages without caring where they belong.

## Documentation

### Websites

Each `easystats` package has a dedicated website.

For example, website for `parameters` is
<https://easystats.github.io/parameters/>.

### Blog

In addition to the websites containing documentation for these packages,
you can also read posts from `easystats` blog:
<https://easystats.github.io/blog/posts/>.

### Other learning resources

In addition to these websites and blog posts, you can also check out the
following presentations and talks to learn more about this ecosystem:

<https://easystats.github.io/easystats/articles/resources.html>

## Dependencies

*easystats* packages are designed to be lightweight, *i.e.*, they don’t
have any third-party hard dependencies, other than base-R packages or
other *easystats* packages! If you develop R packages, this means that
you can safely use *easystats* packages as dependencies in your own
packages, without the risk of entering the [dependency
hell](https://en.wikipedia.org/wiki/Dependency_hell).

\
[`library`](https://rdrr.io/r/base/library.html)`(`[`deepdep`](https://dominikrafacz.github.io/deepdep/)`)`\
\
`plot_dependencies``(``"easystats"``, depth ``=`` ``2L``, show_stamp ``=`` ``FALSE``)`

![Network graph of the dependencies of the easystats package up to depth
2.](reference/figures/depnetwork-1.png)

As we can see, the only exception is the
[`{see}`](https://easystats.github.io/see/) package, which is
responsible for plotting and creating figures and relies on
[ggplot2](https://ggplot2.tidyverse.org), which does have a substantial
number of dependencies.

## Usage

### Downloads

Download statistics for
[easystats](https://easystats.github.io/easystats/) packages from CRAN.

\
[`easystats_downloads`](https://easystats.github.io/easystats/reference/easystats_downloads.md)`(``)`

| Package     | Total      | Monthly |
|:------------|:-----------|:--------|
| insight     | 12,168,816 | 130,847 |
| datawizard  | 8,182,972  | 123,984 |
| performance | 5,665,652  | 61,583  |
| bayestestR  | 5,463,622  | 59,387  |
| parameters  | 5,389,296  | 61,242  |
| effectsize  | 3,997,508  | 47,030  |
| correlation | 1,523,557  | 18,809  |
| see         | 1,259,279  | 13,838  |
| modelbased  | 977,720    | 11,780  |
| report      | 459,134    | 6,752   |
| easystats   | 223,820    | 4,304   |
| Total       | 45,311,376 | 539,556 |

### Download Trends

![Line chart of monthly CRAN downloads over time for each easystats
package, with a dotted linear trend line per
package.](reference/figures/README-6-1.png)

## Citations

Number of Google Scholar citations for
[easystats](https://easystats.github.io/easystats/) publications.

\
`easystats``::`[`easystats_citations`](https://easystats.github.io/easystats/reference/easystats_citations.md)`(``sort_by ``=`` ``"cites"``)`

| Title | Journal | Year | Cites |
|:---|:---|:---|---:|
| performance: An R package for assessment,… | Journal of Open Source Software | 2021 | 8,676 |
| effectsize: Estimation of effect size indices and… | Journal of open source software | 2020 | 3,048 |
| bayestestR: Describing Effects and their… | Journal of Open Source Software | 2019 | 2,148 |
| Indices of Effect Existence and Significance in… | Frontiers in Psychology | 2019 | 1,328 |
| Methods and algorithms for correlation analysis in… | Journal of Open Source Software | 2020 | 1,011 |
| Extracting, computing and exploring the parameters… | Journal of Open Source Software | 2020 | 763 |
| see: An R package for visualizing statistical… | Journal of Open Source Software | 2021 | 205 |
| modelbased: An R package to make the most out of… | Journal of Open Source Software | 2025 | 185 |
| The {easystats} collection of R packages | GitHub | 2020 | 183 |
| insight: A Unified Interface to Access Information… | Journal of Open Source Software | 2019 | 181 |
| Phi, Fei, Fo, Fum: effect sizes for categorical… | Mathematics | 2023 | 95 |
| Check your outliers﻿! An introduction to… | Behavior Research Methods | 2024 | 87 |
| datawizard: An R package for easy data preparation… | Journal of Open Source Software | 2022 | 85 |
| The report package for R: ensuring the use of best… | CRAN | 2019 | 66 |
| Choosing informative priors in Bayesian regression… | Frontiers in Psychology | 2026 | 3 |
| Total |  |  | 18,064 |

## Contributing

We are happy to receive bug reports, suggestions, questions, and (most
of all) contributions to fix problems and add features. Pull Requests
for contributions are encouraged.

Here are some simple ways in which you can contribute (in the increasing
order of commitment):

- Read and correct any inconsistencies in the documentation
- Raise issues about bugs or wanted features
- Review code
- Add new functionality

## Code of Conduct

Please note that the ‘easystats’ project is released with a [Contributor
Code of
Conduct](https://easystats.github.io/easystats/CODE_OF_CONDUCT.html). By
contributing to this project, you agree to abide by its terms.
