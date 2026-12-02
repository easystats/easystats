# Reports download statistics for easystats packages

This function reports download statistics for `easystats` packages from
CRAN through the `cranlogs` package.

## Usage

``` r
easystats_downloads(from = "2019-02-26", sort_by = "total", length = 30)
```

## Arguments

- from:

  Starting date for the download statistics. Defaults to `"2019-02-26"`,
  which is when the first easystats package was released on CRAN.

- sort_by:

  Name of the column that should be used for sorting. Can be
  `"package"`, `"total"`, or `"monthly"`. Use `NULL` for no sorting.
  Defaults to `"total"` (total downloads).

- length:

  Numeric, maximum length of the returned string. If not `NULL`, will
  shorten the string to a maximum `length`, however, it will not
  truncate inside words. I.e. if the string length happens to be inside
  a word, this word is removed from the returned string, so the returned
  string has a *maximum* length of `length`, but might be shorter.

## Value

A data frame with three columns: package, total downloads, and average
monthly downloads.

## Examples

``` r
# \dontrun{
easystats_downloads()
#> Package     |      Total | Monthly
#> ----------------------------------
#> insight     | 12,160,845 | 130,762
#> datawizard  |  8,176,346 | 123,884
#> performance |  5,660,535 |  61,528
#> bayestestR  |  5,458,922 |  59,336
#> parameters  |  5,384,222 |  61,184
#> effectsize  |  3,993,990 |  46,988
#> correlation |  1,522,436 |  18,796
#> see         |  1,258,132 |  13,826
#> modelbased  |    976,615 |  11,766
#> report      |    458,858 |   6,748
#> easystats   |    223,593 |   4,300
#> Total       | 45,274,494 | 539,118
# }
```
