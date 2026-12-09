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
#> insight     | 12,200,874 | 131,192
#> datawizard  |  8,209,278 | 124,383
#> performance |  5,686,799 |  61,813
#> bayestestR  |  5,483,574 |  59,604
#> parameters  |  5,407,815 |  61,452
#> effectsize  |  4,010,658 |  47,184
#> correlation |  1,528,415 |  18,869
#> see         |  1,263,962 |  13,890
#> modelbased  |    982,283 |  11,835
#> report      |    460,582 |   6,773
#> easystats   |    225,297 |   4,333
#> Total       | 45,459,537 | 541,328
# }
```
