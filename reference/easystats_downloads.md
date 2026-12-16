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
#> insight     | 12,235,308 | 131,562
#> datawizard  |  8,236,835 | 124,801
#> performance |  5,711,499 |  62,082
#> bayestestR  |  5,506,294 |  59,851
#> parameters  |  5,429,152 |  61,695
#> effectsize  |  4,025,278 |  47,356
#> correlation |  1,534,092 |  18,939
#> see         |  1,269,925 |  13,955
#> modelbased  |    987,994 |  11,904
#> report      |    462,261 |   6,798
#> easystats   |    226,711 |   4,360
#> Total       | 45,625,349 | 543,303
# }
```
