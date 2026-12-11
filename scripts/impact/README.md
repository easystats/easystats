# Impact data

`update_impact.R` collects the numbers shown in the
[Impact article](https://easystats.github.io/easystats/articles/impact.html)
(`vignettes/impact.Rmd`) and in the "Impact" section of the README. It writes
them to `vignettes/impact_data.json`, which both documents read: no number is
typed by hand.

## Updating the numbers

From the root of the repository:

```sh
Rscript scripts/impact/update_impact.R
```

This takes about 10 minutes and needs the httr, jsonlite and insight packages
(update insight first: the number of supported model classes comes from the
installed version). Then:

1. Re-knit `README.Rmd`, or copy the new numbers into the "Impact" section of
   `README.md` by hand if you don't want to re-knit the whole README.
2. Rebuild the article, e.g. with `pkgdown::build_article("impact")`, and read
   it through: a few sentences depend on the numbers.
3. Commit `vignettes/impact_data.json` together with the README.

To update only some sections, name them:

```sh
Rscript scripts/impact/update_impact.R --only=downloads,github
```

The other sections keep their previous values and retrieval dates.

## Sections and sources

| Section     | What                                                     | Source                                              |
|:------------|:---------------------------------------------------------|:----------------------------------------------------|
| `downloads` | CRAN downloads, ranks among all CRAN packages, conda     | cranlogs (Posit's CRAN mirror only), anaconda.org   |
| `revdeps`   | Packages depending on easystats, ranks, own dependencies | CRAN and Bioconductor package indexes               |
| `citations` | Citing publications (types, funders...), JOSS ranks      | OpenAlex, World Bank income groups                  |
| `mentions`  | Publications naming the pd, functions or output text     | Europe PMC                                          |
| `github`    | Contributors, commits, issues, PRs per year, releases    | GitHub, R-universe, CRAN archive                    |

All sources are public and need no account. Raw responses are cached for a
week in `scripts/impact/cache/` (ignored by git), so an interrupted run resumes
where it stopped; delete the folder to start from scratch.

- **GitHub** allows 60 calls an hour without a token and a run uses about 15.
  If you hit the limit, set `GITHUB_PAT` (or `GITHUB_TOKEN`). Counts of issues
  and pull requests come from about 10 searches, which GitHub limits to 10 a
  minute: the script waits between them, so this part takes a minute or so.
  Pull requests opened by the bot accounts listed in `BOTS` are not counted.
- **OpenAlex** works without a key, but keyless requests share a small daily
  budget per IP address (a run from scratch uses about 200 requests). If it
  runs out, set `OPENALEX_API_KEY` (free, from openalex.org).
- **Download countries** come from the raw logs of Posit's CRAN mirror (about
  120 MB a day, so close to 1 GB and 6 minutes for a week), so they are only
  read on request:
  `Rscript scripts/impact/update_impact.R --only=downloads --with-logs` reads
  the last full week. Without `--with-logs`, the previous week is kept.

## Changing what is counted

The lists at the top of the script define the packages, the publications whose
citations are counted (`PAPERS`), the Europe PMC queries (`TERMS`), and the
rules for flagship journals and public agencies. When a new package paper is
published, add its DOI to `PAPERS`. Europe PMC queries for function names or
output text should only match *easystats* (check a few hits by hand before
adding one).
