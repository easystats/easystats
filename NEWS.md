# easystats (development version)

* [Jeffrey Girard](https://github.com/jmgirard) is now listed as an author of the
  package, and the order of the authors has changed.

# easystats 0.7.7

* `easystats_whatsnew()` no longer fails when the `NEWS.md` of a package has only one section or one line in its latest section. The error for invalid package names has spaces around the names.

* `easystats_update()` with `which = "all"` checks the dependencies when all core packages are up to date. It also lists several outdated dependencies on separate lines.

* `easystats_update()` gets a `source` argument. `source = "development"` or
  `source = "github"` installs the latest development versions of the core
  packages via `install_latest()`. The default, `"cran"`, keeps the current
  behavior (#473).

* New `easystats_arguments()` function, to list all arguments used across
  *easystats* methods. Can be filtered by argument, method name, or both.

* Fixed issue with the `conflicted` package when that library was loaded before
  easystats was loaded.

* Fixed a bug in `install_latest()` where specifying a subset of `packages`
  caused logical vector recycling, inadvertently updating unrequested packages
  or skipping outdated ones.

* The download trend figure in the README no longer shows linear trend lines.
  The legend is ordered by average monthly downloads (#430).

# easystats 0.7.6

* `library(easystats)` is now faster for bad internet connections.

* `library(easystats)` now politely respects arguments `quietly = TRUE` and
  `verbose = FALSE` to hide startup messages.

* New function `easystats_whatsnew()` to print news of the the development
  versions on GitHub.

# easystats 0.7.5

* New function `easystats_citations()` to report the total number of Google
  Scholar citations for `easystats` publications.

* New function `easystats_downloads()` to report download statistics for
  `easystats` packages from CRAN.

* The `source` argument in `install_latest()` gets a `"github"` option, to
  install the latest version from the GitHub-repositories main-branch. Usually,
  this is not needed, because r-universe provides latest binaries.

# easystats 0.7.4

* Added a new vignette, _A complete workflow using easystats_.

* `install_suggested()` did not install required hard-dependencies for
  suggested packages. This is fixed now, thanks to @viv-analytics.

* Minor changes, fixes to broken URLs.

# easystats 0.7.3

* New function `easystats_packages()` that produces a character vector with
  the names of all packages in the `easystats` ecosystem (#417).

* Updated `citation()` information.

* `easystats_update()` and `install_suggested()` now use the _pak_ package, if
  this is installed.

# easystats 0.7.2

* Add a vignette on the R version policy for all packages in the **easystats**
  ecosystem (#403).

* Fixed CRAN check issues.

# easystats 0.7.1

## Bug fix

* Fixed issue with detecting correct version of development packages when version
  numbers on CRAN and GitHub were identical.

# easystats 0.7.0

## Major Changes

- Given their significant contributions throughout the ecosystem, the package
  gains two new authors: [Etienne Bacher](https://github.com/etiennebacher)
  and [Rémi Thériault](https://github.com/rempsyc). Welcome on-board!

- This release changes the licensing model of `{easystats}` to an MIT license.

- All component packages have been bumped to their latest versions.

## Minor Changes

- `model_dashboard()` gains a new argument `browse_html` to control if the
  rendered dashboard is opened in the browser.

# easystats 0.6.0

## Breaking Changes

- The minimum needed R version has been bumped to `3.6`.

* Following functions have been removed since they are not expected to be of
  any relevance for the users:

  - `CRAN_checks()`
  - `on_CRAN()`

## Major Changes

* All hard dependencies have been bumped to their latest versions.

* The `model_dashboard()` is now less verbose when some of the various functions
  do not support the provided model class, to keep the output clean.

* The `model_dashboard()` now better captures errors and providing more
  informative messages on how to seek help.

* Fixed NOTEs in CRAN checks.

# easystats 0.5.2

* Initial CRAN submission.

# easystats 0.5.1

* `install_latest()` gains a `force` argument, to either force all packages
  to be updates, or only update locally installed packages where newer
  versions are available.

# easystats 0.5.0

* Adds new `model_dashboard()` function to generate a dashboard with regression
  model summary from `{easystats}`.

* Bumps needed minimum R version to `3.5`.

* Updates minimum needed versions of all packages to the latest versions.

# easystats 0.4.1

* Adds *datawizard* package.

* Adds a new function `install_suggested()` to install suggested packages.

# easystats 0.4.0

* Includes a new package for automated reporting of statistical analyses:
  `report`.

* Moves `rvest`, `xml2`, and `remotes` from `Imports` to `Suggests`.

# easystats 0.3.0

* Revised startup-messages, so these can be suppressed by using
  `suppressPackageStartupMessages()`.

* The CRAN-check for errors or warnings in `easystats`-packages is no longer
  shown by default on startup. Use `easystats::check_cran_status()` to see them.
