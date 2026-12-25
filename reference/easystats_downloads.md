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
#> insight     | 12,271,921 | 131,956
#> datawizard  |  8,263,658 | 125,207
#> performance |  5,734,725 |  62,334
#> bayestestR  |  5,528,646 |  60,094
#> parameters  |  5,449,571 |  61,927
#> effectsize  |  4,038,430 |  47,511
#> correlation |  1,539,535 |  19,007
#> see         |  1,275,684 |  14,019
#> modelbased  |    994,083 |  11,977
#> report      |    463,941 |   6,823
#> easystats   |    228,324 |   4,391
#> Total       | 45,788,518 | 545,246
# }
```
