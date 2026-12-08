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
#> insight     | 12,189,177 | 131,066
#> datawizard  |  8,199,729 | 124,238
#> performance |  5,678,767 |  61,726
#> bayestestR  |  5,475,962 |  59,521
#> parameters  |  5,400,912 |  61,374
#> effectsize  |  4,005,686 |  47,126
#> correlation |  1,526,461 |  18,845
#> see         |  1,262,111 |  13,869
#> modelbased  |    980,460 |  11,813
#> report      |    460,052 |   6,765
#> easystats   |    224,799 |   4,323
#> Total       | 45,404,116 | 540,666
# }
```
