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
#> insight     | 12,218,301 | 131,380
#> datawizard  |  8,223,463 | 124,598
#> performance |  5,699,042 |  61,946
#> bayestestR  |  5,495,124 |  59,730
#> parameters  |  5,418,284 |  61,571
#> effectsize  |  4,017,926 |  47,270
#> correlation |  1,531,278 |  18,905
#> see         |  1,266,730 |  13,920
#> modelbased  |    985,096 |  11,869
#> report      |    461,377 |   6,785
#> easystats   |    226,085 |   4,348
#> Total       | 45,542,706 | 542,322
# }
```
