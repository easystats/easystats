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
#> insight     | 12,230,179 | 131,507
#> datawizard  |  8,232,630 | 124,737
#> performance |  5,707,866 |  62,042
#> bayestestR  |  5,502,866 |  59,814
#> parameters  |  5,426,125 |  61,661
#> effectsize  |  4,022,973 |  47,329
#> correlation |  1,533,273 |  18,929
#> see         |  1,269,180 |  13,947
#> modelbased  |    987,210 |  11,894
#> report      |    462,042 |   6,795
#> easystats   |    226,515 |   4,356
#> Total       | 45,600,859 | 543,011
# }
```
