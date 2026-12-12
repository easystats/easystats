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
#> insight     | 12,213,240 | 131,325
#> datawizard  |  8,219,219 | 124,534
#> performance |  5,695,496 |  61,908
#> bayestestR  |  5,491,774 |  59,693
#> parameters  |  5,415,105 |  61,535
#> effectsize  |  4,015,754 |  47,244
#> correlation |  1,530,385 |  18,894
#> see         |  1,265,858 |  13,911
#> modelbased  |    984,174 |  11,858
#> report      |    461,044 |   6,780
#> easystats   |    225,829 |   4,343
#> Total       | 45,517,878 | 542,025
# }
```
