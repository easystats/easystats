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
#> insight     | 12,168,816 | 130,847
#> datawizard  |  8,182,972 | 123,984
#> performance |  5,665,652 |  61,583
#> bayestestR  |  5,463,622 |  59,387
#> parameters  |  5,389,296 |  61,242
#> effectsize  |  3,997,508 |  47,030
#> correlation |  1,523,557 |  18,809
#> see         |  1,259,279 |  13,838
#> modelbased  |    977,720 |  11,780
#> report      |    459,134 |   6,752
#> easystats   |    223,820 |   4,304
#> Total       | 45,311,376 | 539,556
# }
```
