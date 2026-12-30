#!/usr/bin/env Rscript
#
# Update the data behind the "Impact of easystats" article
# (vignettes/impact.Rmd) and the "Impact" section of the README.
#
# Run from the root of the easystats repository:
#
#   Rscript scripts/impact/update_impact.R                    # all sections
#   Rscript scripts/impact/update_impact.R --only=github      # some sections
#   Rscript scripts/impact/update_impact.R --with-logs        # also download countries
#
# Sections: downloads, revdeps, citations, mentions, github. Sections that are
# not run keep their previous values. Everything is written to
# vignettes/impact_data.json, with the retrieval date of each section.
# Then re-knit README.Rmd and rebuild the article, e.g.
# pkgdown::build_article("impact").
#
# All sources are public and need no account. A full run takes about 10
# minutes, most of it for OpenAlex and for the downloads of all CRAN packages
# (used to rank ours). Raw responses are cached in scripts/impact/cache/
# (ignored by git), so an interrupted run resumes where it stopped.
#
# Optional environment variables:
#   GITHUB_PAT (or GITHUB_TOKEN)  lifts GitHub's limit of 60 calls an hour
#                                 (a run uses about 15, plus about 10
#                                 searches, spaced out to stay under 10 a
#                                 minute)
#   OPENALEX_API_KEY              if OpenAlex starts asking for a key
#
# Needs: httr, jsonlite and insight.

# Configuration ----------------------------------------------------------------

PACKAGES <- c(
  "insight", "datawizard", "bayestestR", "performance", "parameters",
  "effectsize", "correlation", "see", "modelbased", "report", "easystats"
)

# Publications whose citations are counted. The label before " | " is the
# package the citations are attributed to.
PAPERS <- c(
  "insight | JOSS 2019" = "10.21105/joss.01412",
  "bayestestR | JOSS 2019" = "10.21105/joss.01541",
  "bayestestR | Frontiers 2019" = "10.3389/fpsyg.2019.02767",
  "bayestestR | CRAN" = "10.32614/cran.package.bayestestr",
  "correlation | JOSS 2020" = "10.21105/joss.02306",
  "correlation | CRAN" = "10.32614/cran.package.correlation",
  "parameters | JOSS 2020" = "10.21105/joss.02445",
  "parameters | CRAN" = "10.32614/cran.package.parameters",
  "effectsize | JOSS 2020" = "10.21105/joss.02815",
  "effectsize | CRAN" = "10.32614/cran.package.effectsize",
  "performance | JOSS 2021" = "10.21105/joss.03139",
  "performance | CRAN" = "10.32614/cran.package.performance",
  "performance | outliers, BRM 2024" = "10.3758/s13428-024-02356-w",
  "see | JOSS 2021" = "10.21105/joss.03393",
  "datawizard | JOSS 2022" = "10.21105/joss.04684",
  "modelbased | JOSS 2025" = "10.21105/joss.07969",
  "modelbased | CRAN" = "10.32614/cran.package.modelbased",
  "report | CRAN" = "10.32614/cran.package.report",
  "easystats | CRAN" = "10.32614/cran.package.easystats"
)

# easystats functions searched in the full text of publications (Europe PMC).
# Written with their underscore, they don't match ordinary phrases such as
# "check model"; only add names that no other package uses.
FUNCTIONS <- c(
  "check_model", "check_collinearity", "check_overdispersion", "compare_performance",
  "r2_nakagawa", "standardize_parameters", "model_parameters", "check_outliers",
  "check_normality", "model_performance", "check_heteroscedasticity",
  "describe_posterior", "p_direction", "estimate_contrasts", "estimate_means"
)

# Sentences that the print methods of parameters and report write, and that
# authors copy into their papers
OUTPUT_TEXT <- c(
  "Wald t-distribution approximation",
  "Standardized parameters were obtained by fitting the model on a standardized version of the dataset"
)

quoted_or <- function(x) paste0("\"", x, "\"", collapse = " OR ")

# Europe PMC queries, counted per publication year
TERMS <- c(
  "probability of direction" = "\"probability of direction\"",
  bayestestR = "bayestestR",
  easystats = "easystats",
  functions = quoted_or(FUNCTIONS),
  "output text" = quoted_or(OUTPUT_TEXT)
)

# Bot accounts whose pull requests are not counted
BOTS <- c("app/dependabot", "app/github-actions", "app/copilot-swe-agent")

SECTIONS <- c("downloads", "revdeps", "citations", "mentions", "github")
OUTPUT <- file.path("vignettes", "impact_data.json")
CACHE <- file.path("scripts", "impact", "cache")
CACHE_DAYS <- 7

# Geolocation codes that are not countries (regions, proxies, unknown)
NOT_COUNTRIES <- c("EU", "AP", "A1", "A2", "O1", "AQ", "XX", "ZZ", "--", "NA", "")

# Flagship journal families (matched at the start of the journal name), and
# look-alike titles that are not part of them
PRESTIGE <- paste0(
  "^(Nature( |$)|Science( Advances| Translational Medicine| Immunology| Robotics",
  "| Signaling)?$|eLife$|(The )?Lancet|JAMA|Cell( |$)|PNAS|",
  "Proceedings of the National Academy of Sciences)"
)
NOT_PRESTIGE <- c("Nature and Science of Sleep", "Cell & Bioscience", "Nature Conservation")

# OpenAlex types national research bodies (CNRS, CSIC, academies of sciences)
# and armed forces as "government"; this keeps agencies with an operational
# remit (agriculture, forestry, wildlife, health...)
RESEARCH_BODY <- paste0(
  "Academy|Acad[eé]mie|Centre National|Consejo|Institut|Inserm|Research Council|",
  "Max Planck|Bernstein|Commissariat|Council for|Research Organi[sz]ation$|National Research|",
  "Army|Air Force|Navy|Military|Liberation|Medical Wing|Joint Base|Defen[cs]e|Soldier|Combat"
)

# Company names that OpenAlex splits by country or division
COMPANY_ROOTS <- c(
  "Samsung", "Siemens", "Roche", "Philips", "Thales", "Google", "Microsoft",
  "IBM", "Novartis", "Pfizer", "Bayer", "Sony", "Toyota", "Hitachi", "Huawei",
  "Tencent", "Alibaba", "Meta", "Amazon", "Nestlé", "Unilever",
  "Johnson & Johnson", "Medtronic", "Boehringer Ingelheim"
)


# Helpers ----------------------------------------------------------------------

`%||%` <- function(x, y) if (is.null(x) || length(x) == 0) y else x

.memo <- new.env()

http_get <- function(url, query = NULL, headers = NULL, tries = 5) {
  config <- list(httr::timeout(180))
  # an empty header set makes some servers (Europe PMC) hang, so only add real ones
  if (length(headers)) config <- c(config, list(httr::add_headers(.headers = headers)))
  for (i in seq_len(tries)) {
    r <- tryCatch(
      do.call(httr::GET, c(list(url, query = query), config)),
      error = function(e) NULL
    )
    if (!is.null(r)) {
      code <- httr::status_code(r)
      if (code == 200) {
        return(r)
      }
      if (code == 404) {
        return(NULL)
      }
      if (code == 403 && identical(httr::headers(r)[["x-ratelimit-remaining"]], "0")) {
        stop("GitHub API limit reached: set GITHUB_PAT, or wait an hour.", call. = FALSE)
      }
      if (code == 429) {
        wait <- suppressWarnings(as.numeric(httr::headers(r)[["retry-after"]]))
        if (is.na(wait)) wait <- 2^i
        if (wait > 120) {
          stop("Rate limit reached for ", httr::parse_url(url)$hostname,
            "; try again in ", round(wait / 60), " minutes.",
            call. = FALSE
          )
        }
        Sys.sleep(wait)
        next
      }
    }
    Sys.sleep(2^i)
  }
  stop("Could not fetch ", substr(url, 1, 120), call. = FALSE)
}

get_json <- function(url, query = NULL, headers = NULL, simplify = TRUE) {
  r <- http_get(url, query = query, headers = headers)
  if (is.null(r)) {
    return(NULL)
  }
  jsonlite::fromJSON(httr::content(r, as = "text", encoding = "UTF-8"), simplifyVector = simplify)
}

# Reads `name` from the cache if it is recent enough, otherwise calls fetch()
# and caches the result. Records the date of what was used, unless `track` is
# FALSE (for reference lists that should not set a section's retrieval date).
cached <- function(name, fetch, days = CACHE_DAYS, track = TRUE) {
  path <- file.path(CACHE, name)
  if (file.exists(path) && difftime(Sys.time(), file.mtime(path), units = "days") < days) {
    if (track) .memo$used <- c(.memo$used, as.Date(file.mtime(path)))
    return(readRDS(path))
  }
  x <- fetch()
  if (!is.null(x)) {
    dir.create(dirname(path), recursive = TRUE, showWarnings = FALSE)
    saveRDS(x, path)
  }
  if (track) .memo$used <- c(.memo$used, Sys.Date())
  x
}

retrieved <- function() as.character(min(c(.memo$used, Sys.Date())))

# Counts of a vector, as a data frame sorted by decreasing count
count_table <- function(x, name = "name") {
  if (!length(x)) {
    out <- data.frame(character(0), integer(0))
    names(out) <- c(name, "n")
    return(out)
  }
  tab <- sort(table(x), decreasing = TRUE)
  out <- data.frame(names(tab), as.integer(tab), stringsAsFactors = FALSE)
  names(out) <- c(name, "n")
  out
}

# Last 12 full months, as c(start, end)
last12_window <- function(today = Sys.Date()) {
  end <- as.Date(format(today, "%Y-%m-01")) - 1
  start <- seq(end + 1, by = "-12 months", length.out = 2)[2]
  c(start, end)
}

# Package index of a repository, one row per package (a few packages are
# listed twice, for different platforms)
repo_db <- function(contriburl) {
  db <- utils::available.packages(contriburl = contriburl, filters = list())
  db[!duplicated(db[, "Package"]), , drop = FALSE]
}

cran_db <- function() {
  if (is.null(.memo$cran)) .memo$cran <- repo_db("https://cran.r-project.org/src/contrib")
  .memo$cran
}

bioc_db <- function() {
  if (is.null(.memo$bioc)) .memo$bioc <- repo_db("https://bioconductor.org/packages/release/bioc/src/contrib")
  .memo$bioc
}

# Downloads of every CRAN package over `window`, with ranks
cran_last12 <- function(window) {
  span <- paste(window, collapse = ":")
  cached(sprintf("cran_all_%s_%s.rds", window[1], window[2]), days = 31, function() {
    pkgs <- sort(unique(cran_db()[, "Package"]))
    message("  downloads of all ", length(pkgs), " CRAN packages, ", span, " (for ranks)")
    chunks <- split(pkgs, ceiling(seq_along(pkgs) / 200))
    rows <- lapply(chunks, function(chunk) {
      x <- get_json(sprintf(
        "https://cranlogs.r-pkg.org/downloads/total/%s/%s",
        span, paste(chunk, collapse = ",")
      ))
      Sys.sleep(0.2)
      data.frame(package = x$package, downloads = x$downloads)
    })
    out <- do.call(rbind, rows)
    out <- out[!duplicated(out$package), ]
    out$rank <- rank(-out$downloads, ties.method = "min")
    out[order(out$rank), ]
  })
}

world_bank <- function() {
  x <- cached("worldbank_countries.rds", days = 365, track = FALSE, function() {
    get_json("https://api.worldbank.org/v2/country", query = list(format = "json", per_page = 400))
  })
  d <- x[[2]]
  data.frame(code = d$iso2Code, name = d$name, income = d$incomeLevel$id, stringsAsFactors = FALSE)
}

lmic <- function(codes) {
  wb <- world_bank()
  codes %in% wb$code[wb$income %in% c("LIC", "LMC", "UMC")]
}


# Downloads --------------------------------------------------------------------

section_downloads <- function(with_logs = FALSE) {
  today <- Sys.Date()
  window <- last12_window(today)

  message("  daily downloads of the easystats packages")
  daily <- do.call(rbind, lapply(PACKAGES, function(p) {
    x <- get_json(sprintf("https://cranlogs.r-pkg.org/downloads/daily/2012-10-01:%s/%s", today, p))
    d <- x$downloads[[1]]
    data.frame(package = p, day = as.Date(d$day), downloads = d$downloads)
  }))
  first_day <- min(daily$day[daily$downloads > 0])
  last_day <- max(daily$day[daily$downloads > 0])
  daily <- daily[daily$day >= first_day & daily$day <= last_day, ]
  daily$year <- as.integer(format(daily$day, "%Y"))

  by_year <- stats::aggregate(downloads ~ year, data = daily, FUN = sum)
  names(by_year) <- c("year", "n")
  by_year$partial <- by_year$year == max(by_year$year) & format(last_day, "%m-%d") != "12-31"

  recent <- daily[daily$day > last_day - 90, ]
  per_day <- round(sum(recent$downloads) / length(unique(recent$day)))

  all_cran <- cran_last12(window)
  ranks <- all_cran[match(PACKAGES, all_cran$package), ]
  by_package <- data.frame(
    package = PACKAGES,
    first_day = vapply(PACKAGES, function(p) {
      as.character(min(daily$day[daily$package == p & daily$downloads > 0]))
    }, character(1)),
    total = vapply(PACKAGES, function(p) sum(daily$downloads[daily$package == p]), numeric(1)),
    last12 = ranks$downloads,
    rank = ranks$rank,
    row.names = NULL
  )

  message("  conda-forge")
  conda <- vapply(PACKAGES, function(p) {
    x <- tryCatch(
      get_json(sprintf("https://api.anaconda.org/package/conda-forge/r-%s", tolower(p))),
      error = function(e) NULL
    )
    if (is.null(x$files)) NA_real_ else sum(x$files$ndownloads, na.rm = TRUE)
  }, numeric(1))

  out <- list(
    retrieved = as.character(today),
    source = "cranlogs.r-pkg.org (Posit's CRAN mirror only)",
    first_day = as.character(first_day),
    last_day = as.character(last_day),
    total = sum(daily$downloads),
    per_day_last_90d = per_day,
    by_year = by_year,
    last12_window = as.character(window),
    last12_total = sum(by_package$last12, na.rm = TRUE),
    n_cran_packages = nrow(all_cran),
    by_package = by_package,
    conda_total = sum(conda, na.rm = TRUE)
  )
  if (with_logs) {
    out$week <- cran_log_week(today)
  }
  out
}

# Downloads by country, from one week of the raw logs of Posit's CRAN mirror
# (about 120 MB a day). The logs are published with a lag of a day or two.
cran_log_week <- function(today = Sys.Date(), n_days = 7) {
  end <- today - 2
  monday <- end - ((as.POSIXlt(end)$wday + 6) %% 7) - 7
  days <- monday + seq_len(n_days) - 1
  pattern <- paste0(",\"?(", paste(PACKAGES, collapse = "|"), ")\"?,")
  hits <- list()
  for (i in seq_along(days)) {
    d <- days[i]
    url <- sprintf("http://cran-logs.rstudio.com/%s/%s.csv.gz", format(d, "%Y"), format(d))
    message("  ", url)
    tmp <- tempfile(fileext = ".csv.gz")
    old <- options(timeout = max(1800, getOption("timeout")))
    utils::download.file(url, tmp, mode = "wb", quiet = TRUE)
    options(old)
    con <- gzfile(tmp, "r")
    header <- scan(text = readLines(con, n = 1), what = "", sep = ",", quiet = TRUE)
    repeat {
      lines <- readLines(con, n = 500000)
      if (!length(lines)) break
      lines <- lines[grepl(pattern, lines)]
      if (length(lines)) {
        x <- utils::read.csv(
          text = lines, header = FALSE, col.names = header,
          colClasses = "character", na.strings = character(0)
        )
        hits[[length(hits) + 1]] <- x[x$package %in% PACKAGES, c("package", "country")]
      }
    }
    close(con)
    unlink(tmp)
  }
  hits <- do.call(rbind, hits)
  countries <- count_table(hits$country, "code")
  real <- countries$code[nchar(countries$code) == 2 & !countries$code %in% NOT_COUNTRIES]
  list(
    start = as.character(min(days)),
    end = as.character(max(days)),
    total = nrow(hits),
    n_countries = length(real),
    n_lmic = sum(lmic(real)),
    countries = countries
  )
}


# Reverse dependencies ---------------------------------------------------------

section_revdeps <- function() {
  fields <- c("Package", "Depends", "Imports", "LinkingTo", "Suggests", "Enhances")
  cran <- cran_db()[, fields, drop = FALSE]
  bioc <- bioc_db()[, fields, drop = FALSE]
  bioc <- bioc[!bioc[, "Package"] %in% cran[, "Package"], , drop = FALSE]
  db <- rbind(cran, bioc)
  repository <- c(rep("CRAN", nrow(cran)), rep("Bioconductor", nrow(bioc)))
  names(repository) <- db[, "Package"]

  strong <- c("Depends", "Imports", "LinkingTo")
  weak <- c("Suggests", "Enhances")
  reverse <- function(which, recursive = FALSE) {
    x <- tools::package_dependencies(PACKAGES, db = db, which = which, reverse = TRUE, recursive = recursive)
    setdiff(unique(unlist(x, use.names = FALSE)), PACKAGES)
  }
  direct <- reverse(strong)
  all_strong <- reverse(strong, recursive = TRUE)
  indirect <- setdiff(all_strong, direct)
  suggests_only <- setdiff(reverse(weak), all_strong)

  is_cran <- function(p) repository[p] == "CRAN"

  window <- last12_window()
  all_cran <- cran_last12(window)
  downloads <- all_cran$downloads[match(direct, all_cran$package)]

  deps_of_direct <- tools::package_dependencies(direct, db = db, which = strong)
  uses <- vapply(direct, function(p) {
    paste(sort(intersect(deps_of_direct[[p]], PACKAGES), method = "radix"), collapse = ", ")
  }, character(1))
  top <- data.frame(package = direct, uses = uses, downloads_last12m = downloads, row.names = NULL)
  top <- top[is_cran(top$package), ]
  top <- top[order(-top$downloads_last12m), ]

  cran_strong <- all_strong[is_cran(all_strong)]

  # How each package ranks among all CRAN packages by the number of CRAN
  # packages that depend on it directly, and how many packages it needs itself
  # (recursively, apart from base R)
  cran_rev <- lengths(tools::package_dependencies(cran[, "Package"], db = cran, which = strong, reverse = TRUE))
  cran_rank <- rank(-cran_rev, ties.method = "min")
  base_r <- c(
    "R", "base", "compiler", "datasets", "graphics", "grDevices", "grid", "methods",
    "parallel", "splines", "stats", "stats4", "tcltk", "tools", "utils"
  )
  needs <- tools::package_dependencies(PACKAGES, db = db, which = strong, recursive = TRUE)
  by_package <- data.frame(
    package = PACKAGES,
    revdeps_direct = unname(cran_rev[PACKAGES]),
    revdeps_rank = unname(cran_rank[PACKAGES]),
    needs = vapply(PACKAGES, function(p) length(setdiff(needs[[p]], base_r)), integer(1)),
    needs_outside = vapply(PACKAGES, function(p) length(setdiff(needs[[p]], c(base_r, PACKAGES))), integer(1)),
    row.names = NULL
  )

  list(
    retrieved = as.character(Sys.Date()),
    n_cran_packages = nrow(cran),
    cran_direct = sum(is_cran(direct)),
    cran_indirect = sum(is_cran(indirect)),
    cran_total = length(cran_strong),
    cran_suggests_only = sum(is_cran(suggests_only)),
    bioc_total = sum(!is_cran(all_strong)),
    downstream_downloads_last12m = sum(all_cran$downloads[all_cran$package %in% cran_strong]),
    downloads_window = as.character(window),
    direct_by_package = data.frame(
      package = PACKAGES,
      n = vapply(PACKAGES, function(e) {
        sum(vapply(deps_of_direct[is_cran(direct)], function(d) e %in% d, logical(1)))
      }, integer(1)),
      row.names = NULL
    ),
    by_package = by_package,
    top = utils::head(top, 15)
  )
}


# Citations (OpenAlex) ---------------------------------------------------------

openalex_get <- function(path, query) {
  key <- Sys.getenv("OPENALEX_API_KEY")
  if (nzchar(key)) query$api_key <- key
  x <- get_json(paste0("https://api.openalex.org/", path), query = query, simplify = FALSE)
  Sys.sleep(0.2) # keyless limit: 10 requests per second
  x
}

citing_works <- function(work_id) {
  # Rename the cache files below whenever these fields change
  select <- paste(
    "id", "doi", "display_name", "publication_year", "type", "primary_location",
    "authorships", "primary_topic", "cited_by_count", "citation_normalized_percentile",
    "funders",
    sep = ","
  )
  out <- list()
  page <- 1
  repeat {
    data <- cached(sprintf("openalex/citing_%s_p%03d.rds", work_id, page), function() {
      openalex_get("works", list(
        filter = paste0("cites:", work_id), `per-page` = 100, page = page, select = select
      ))
    })
    results <- data$results
    out <- c(out, results)
    count <- data$meta$count %||% 0
    if (count > 10000) warning(work_id, " has more than 10,000 citations: only the first 10,000 are read.")
    if (page * 100 >= min(count, 10000) || !length(results)) break
    page <- page + 1
  }
  out
}

flatten_work <- function(w) {
  topic <- w$primary_topic
  source <- w$primary_location$source
  insts <- unlist(lapply(w$authorships, function(a) a$institutions), recursive = FALSE)
  inst_name <- vapply(insts, function(i) i$display_name %||% NA_character_, character(1))
  inst_type <- vapply(insts, function(i) i$type %||% NA_character_, character(1))
  pct <- w$citation_normalized_percentile
  list(
    id = sub(".*/", "", w$id),
    doi = w$doi %||% NA_character_,
    title = w$display_name %||% NA_character_,
    year = as.integer(w$publication_year %||% NA_integer_),
    type = w$type %||% NA_character_,
    venue = source$display_name %||% NA_character_,
    domain = topic$domain$display_name %||% NA_character_,
    field = topic$field$display_name %||% NA_character_,
    subfield = topic$subfield$display_name %||% NA_character_,
    cited_by = as.numeric(w$cited_by_count %||% 0),
    top1 = isTRUE(pct$is_in_top_1_percent),
    top10 = isTRUE(pct$is_in_top_10_percent),
    countries = unique(unlist(lapply(w$authorships, function(a) a$countries))),
    companies = unique(inst_name[inst_type %in% "company"]),
    hospitals = unique(inst_name[inst_type %in% "healthcare"]),
    government = unique(inst_name[inst_type %in% "government"]),
    funders = unique(vapply(w$funders, function(f) f$display_name %||% NA_character_, character(1)))
  )
}

company_name <- function(x) {
  x <- trimws(sub("\\s*\\([^)]*\\)\\s*$", "", x))
  for (root in COMPANY_ROOTS) {
    if (grepl(paste0("\\b", root, "\\b"), x, perl = TRUE)) {
      return(if (root == "Siemens") "Siemens Healthineers" else root)
    }
  }
  x
}

section_citations <- function() {
  .memo$used <- as.Date(character(0))
  works <- new.env(hash = TRUE)
  links <- list()
  papers <- list()
  for (label in names(PAPERS)) {
    doi <- PAPERS[[label]]
    w <- cached(sprintf("openalex/paper_%s.rds", gsub("[^A-Za-z0-9]+", "_", doi)), function() {
      openalex_get(paste0("works/doi:", doi), list(
        select = "id,display_name,cited_by_count,fwci,citation_normalized_percentile"
      ))
    })
    if (is.null(w)) {
      warning("DOI ", doi, " (", label, ") was not found in OpenAlex.", call. = FALSE)
      next
    }
    id <- sub(".*/", "", w$id)
    message(sprintf("  %-34s %5d citations", label, w$cited_by_count))
    ids <- character(0)
    for (cw in citing_works(id)) {
      f <- flatten_work(cw)
      assign(f$id, f, envir = works)
      ids <- c(ids, f$id)
    }
    links[[label]] <- data.frame(id = ids, package = rep(sub(" \\|.*", "", label), length(ids)))
    papers[[label]] <- data.frame(
      paper = label, doi = doi, cited_by = w$cited_by_count,
      # field-weighted citation impact: citations relative to the average
      # publication of the same field, year and type
      fwci = as.numeric(w$fwci %||% NA_real_),
      percentile = as.numeric(w$citation_normalized_percentile$value %||% NA_real_)
    )
  }
  links <- unique(do.call(rbind, links))
  papers <- do.call(rbind, c(papers, make.row.names = FALSE))

  # Rank of our papers among all papers of the Journal of Open Source Software
  joss <- cached("openalex/joss_most_cited.rds", function() {
    openalex_get("works", list(
      filter = "primary_location.source.issn:2475-9066", sort = "cited_by_count:desc",
      `per-page` = 200, select = "doi"
    ))
  })
  joss_dois <- vapply(joss$results, function(x) x$doi %||% NA_character_, character(1))
  joss_dois <- tolower(sub("^https://doi.org/", "", joss_dois))
  papers$joss_rank <- match(tolower(papers$doi), joss_dois) # NA if not among the 200 most cited
  W <- mget(ls(works, sorted = FALSE), envir = works)

  chr <- function(field) vapply(W, function(w) w[[field]], character(1), USE.NAMES = FALSE)
  df <- data.frame(
    id = names(W),
    title = chr("title"),
    doi = chr("doi"),
    venue = chr("venue"),
    domain = chr("domain"),
    field = chr("field"),
    subfield = chr("subfield"),
    year = vapply(W, function(w) w$year, integer(1), USE.NAMES = FALSE),
    type = chr("type"),
    cited_by = vapply(W, function(w) w$cited_by, numeric(1), USE.NAMES = FALSE),
    top1 = vapply(W, function(w) w$top1, logical(1), USE.NAMES = FALSE),
    top10 = vapply(W, function(w) w$top10, logical(1), USE.NAMES = FALSE),
    stringsAsFactors = FALSE
  )
  df$packages <- vapply(split(links$package, links$id)[df$id], function(p) {
    paste(sort(unique(p), method = "radix"), collapse = ", ")
  }, character(1))
  listed <- function(field) lapply(W, function(w) w[[field]])

  # Per year (from 2019, when the first package was released)
  this_year <- as.integer(format(Sys.Date(), "%Y"))
  years <- df$year[!is.na(df$year) & df$year >= 2019]
  by_year <- count_table(years, "year")
  by_year$year <- as.integer(by_year$year)
  by_year <- by_year[order(by_year$year), ]
  by_year$partial <- by_year$year == this_year

  # Fields, each work counted in the field of its main topic
  has_field <- !is.na(df$field)
  fields <- count_table(df$field[has_field], "field")
  fields$domain <- vapply(fields$field, function(f) {
    names(which.max(table(df$domain[has_field & df$field == f])))
  }, character(1))
  fields$top_subfields <- vapply(fields$field, function(f) {
    s <- count_table(df$subfield[has_field & df$field == f & !is.na(df$subfield)])
    paste(utils::head(s$name, 3), collapse = "; ")
  }, character(1))

  # Countries of the authors' institutions
  countries <- count_table(unlist(listed("countries")), "code")
  wb <- world_bank()
  countries$name <- wb$name[match(countries$code, wb$code)]
  countries$lmic <- lmic(countries$code)
  real <- countries$code[!countries$code %in% setdiff(NOT_COUNTRIES, "NA")]

  # Flagship journals
  prestige <- !is.na(df$venue) & grepl(PRESTIGE, df$venue, perl = TRUE) & !df$venue %in% NOT_PRESTIGE
  examples <- df[prestige, ]
  examples <- utils::head(examples[order(-examples$cited_by), ], 6)

  # Co-authors outside universities
  companies <- listed("companies")
  hospitals <- listed("hospitals")
  agencies <- lapply(listed("government"), function(g) g[!grepl(RESEARCH_BODY, g, perl = TRUE)])
  company_names <- unlist(lapply(companies, function(x) unique(vapply(x, company_name, character(1)))))

  # Funders acknowledged by the citing works
  funders <- lapply(listed("funders"), function(f) f[!is.na(f)])

  list(
    retrieved = retrieved(),
    source = "OpenAlex (CC0)",
    papers = papers,
    joss_papers = joss$meta$count,
    unique = nrow(df),
    by_year = by_year,
    by_type = count_table(df$type[!is.na(df$type)], "type"),
    by_package = count_table(links$package, "package"),
    second_order = sum(df$cited_by),
    top1 = sum(df$top1),
    top10 = sum(df$top10),
    n_fields = length(unique(df$field[has_field])),
    n_subfields = length(unique(stats::na.omit(df$subfield))),
    fields = fields,
    n_countries = length(real),
    n_lmic = sum(countries$lmic),
    countries = countries,
    prestige_total = sum(prestige),
    prestige_venues = utils::head(count_table(df$venue[prestige], "venue"), 10),
    examples = examples[c("title", "venue", "year", "cited_by", "doi", "packages")],
    works_with_company = sum(lengths(companies) > 0),
    works_with_company_or_hospital = sum(lengths(companies) > 0 | lengths(hospitals) > 0),
    works_with_agency = sum(lengths(agencies) > 0),
    n_companies = length(unique(company_names)),
    companies = count_table(company_names),
    hospitals = utils::head(count_table(unlist(hospitals)), 15),
    agencies = utils::head(count_table(unlist(agencies)), 15),
    works_with_funder = sum(lengths(funders) > 0),
    n_funders = length(unique(unlist(funders))),
    funders = utils::head(count_table(unlist(funders)), 15)
  )
}


# Mentions (Europe PMC) --------------------------------------------------------

epmc_count <- function(query) {
  x <- get_json(
    "https://www.ebi.ac.uk/europepmc/webservices/rest/search",
    query = list(query = query, format = "json", pageSize = 1, resultType = "idlist")
  )
  Sys.sleep(0.1)
  as.integer(x$hitCount)
}

section_mentions <- function() {
  years <- 2015:as.integer(format(Sys.Date(), "%Y"))
  rows <- list()
  for (term in names(TERMS)) {
    n <- vapply(years, function(y) {
      epmc_count(sprintf("(%s) AND PUB_YEAR:%d", TERMS[[term]], y))
    }, integer(1))
    message(sprintf("  %-26s %s", term, paste(n, collapse = " ")))
    rows[[term]] <- data.frame(term = term, year = years, n = n, partial = years == max(years))
  }
  message("  functions, all years")
  functions <- data.frame(
    name = FUNCTIONS,
    n = vapply(FUNCTIONS, function(f) epmc_count(quoted_or(f)), integer(1)),
    row.names = NULL
  )
  list(
    retrieved = as.character(Sys.Date()),
    source = "Europe PMC",
    counts = do.call(rbind, c(rows, make.row.names = FALSE)),
    functions = functions[order(-functions$n), ],
    output_text = OUTPUT_TEXT
  )
}


# GitHub, R-universe and CRAN releases -----------------------------------------

gh_get <- function(path, query = NULL) {
  token <- Sys.getenv("GITHUB_PAT", Sys.getenv("GITHUB_TOKEN"))
  headers <- c(Accept = "application/vnd.github+json", `User-Agent` = "easystats-impact-script")
  if (nzchar(token)) headers["Authorization"] <- paste("Bearer", token)
  http_get(paste0("https://api.github.com", path), query = query, headers = headers)
}

# Number of items in a list, read from the "last" page link with per_page = 1
gh_count <- function(path) {
  r <- gh_get(path, list(per_page = 1))
  link <- httr::headers(r)$link %||% ""
  m <- regmatches(link, regexec("[?&]page=(\\d+)>; rel=\"last\"", link))[[1]]
  if (length(m) == 2) {
    as.integer(m[2])
  } else {
    length(jsonlite::fromJSON(httr::content(r, as = "text", encoding = "UTF-8")))
  }
}

gh_search_count <- function(q) {
  Sys.sleep(6.5) # search API: 10 requests a minute without a token
  r <- gh_get("/search/issues", list(q = q, per_page = 1))
  jsonlite::fromJSON(httr::content(r, as = "text", encoding = "UTF-8"))$total_count
}

# Releases on CRAN: archived versions plus the current one
cran_releases <- function(pkg) {
  r <- http_get(sprintf("https://cran.r-project.org/src/contrib/Archive/%s/", pkg))
  if (is.null(r)) {
    return(list(n = 1L, first = NA_character_))
  }
  html <- httr::content(r, as = "text", encoding = "UTF-8")
  rx <- sprintf("href=\"%s_[^\"]+\\.tar\\.gz\".*?(\\d{4}-\\d{2}-\\d{2})", pkg)
  m <- regmatches(html, gregexpr(rx, html, perl = TRUE))[[1]]
  dates <- sub(".*(\\d{4}-\\d{2}-\\d{2})$", "\\1", m)
  list(n = length(dates) + 1L, first = if (length(dates)) min(dates) else NA_character_)
}

section_github <- function() {
  org <- list()
  page <- 1
  repeat {
    r <- gh_get("/orgs/easystats/repos", list(per_page = 100, type = "public", page = page))
    batch <- jsonlite::fromJSON(httr::content(r, as = "text", encoding = "UTF-8"))
    org[[page]] <- batch[c("name", "fork", "stargazers_count", "forks_count")]
    if (NROW(batch) < 100) break
    page <- page + 1
  }
  org <- do.call(rbind, org)

  contributors <- character(0)
  exports <- character(0)
  rows <- list()
  for (p in PACKAGES) {
    message("  ", p)
    ru <- get_json(sprintf("https://easystats.r-universe.dev/api/packages/%s", p))
    users <- tolower(ru[["_contributors"]]$user %||% character(0))
    contributors <- union(contributors, users[!endsWith(users, "[bot]")])
    exports <- union(exports, ru[["_exports"]] %||% character(0))
    releases <- cran_releases(p)
    rows[[p]] <- data.frame(
      package = p,
      stars = org$stargazers_count[org$name == p],
      commits = gh_count(sprintf("/repos/easystats/%s/commits", p)),
      exported_functions = length(ru[["_exports"]]),
      cran_releases = releases$n,
      first_cran_release = releases$first
    )
  }
  packages <- do.call(rbind, c(rows, make.row.names = FALSE))
  first_release <- min(packages$first_cran_release, na.rm = TRUE)

  # Pull requests merged each year since the first release, bots excluded
  not_bots <- paste0("-author:", BOTS, collapse = " ")
  this_year <- as.integer(format(Sys.Date(), "%Y"))
  years <- seq(as.integer(substr(first_release, 1, 4)), this_year)
  message("  pull requests per year")
  prs_by_year <- data.frame(
    year = years,
    n = vapply(years, function(y) {
      gh_search_count(sprintf("org:easystats is:pr is:merged merged:%d-01-01..%d-12-31 %s", y, y, not_bots))
    }, numeric(1)),
    partial = years == this_year
  )

  list(
    retrieved = as.character(Sys.Date()),
    contributors = length(contributors),
    commits = sum(packages$commits),
    issues_closed = gh_search_count("org:easystats is:issue is:closed"),
    prs_merged = gh_search_count(paste("org:easystats is:pr is:merged", not_bots)),
    prs_by_year = prs_by_year,
    cran_releases = sum(packages$cran_releases),
    first_cran_release = first_release,
    exported_functions = length(exports),
    stars_package_repos = sum(packages$stars),
    stars_all_repos = sum(org$stargazers_count[!org$fork]),
    # from the installed version of insight: update it before running this
    insight_version = as.character(utils::packageVersion("insight")),
    insight_model_classes = length(insight::supported_models()),
    packages = packages
  )
}


# Main -------------------------------------------------------------------------

main <- function(args = commandArgs(trailingOnly = TRUE)) {
  if (!file.exists("DESCRIPTION") || !identical(unname(read.dcf("DESCRIPTION", "Package")[1, 1]), "easystats")) {
    stop("Run this script from the root of the easystats repository.", call. = FALSE)
  }
  for (pkg in c("httr", "jsonlite", "insight")) {
    if (!requireNamespace(pkg, quietly = TRUE)) stop("Please install ", pkg, ".", call. = FALSE)
  }

  only <- sub("^--only=", "", grep("^--only=", args, value = TRUE))
  sections <- if (length(only)) strsplit(only, ",", fixed = TRUE)[[1]] else SECTIONS
  unknown <- setdiff(sections, SECTIONS)
  if (length(unknown)) {
    stop("Unknown section(s): ", toString(unknown), ". Choose from: ", toString(SECTIONS), call. = FALSE)
  }
  with_logs <- "--with-logs" %in% args

  data <- if (file.exists(OUTPUT)) jsonlite::read_json(OUTPUT, simplifyVector = FALSE) else list()
  for (s in SECTIONS[SECTIONS %in% sections]) {
    message("== ", s)
    .memo$used <- as.Date(character(0))
    new <- switch(s,
      downloads = section_downloads(with_logs),
      revdeps = section_revdeps(),
      citations = section_citations(),
      mentions = section_mentions(),
      github = section_github()
    )
    # keep the last download countries when the logs were not read this time
    if (s == "downloads" && is.null(new$week) && !is.null(data$downloads$week)) {
      new$week <- data$downloads$week
    }
    data[[s]] <- new
  }
  data <- c(
    list(updated = as.character(Sys.Date())),
    data[intersect(SECTIONS, names(data))]
  )
  jsonlite::write_json(data, OUTPUT, auto_unbox = TRUE, pretty = TRUE, digits = NA, na = "null")
  message("Written to ", OUTPUT)
  invisible(data)
}

if (sys.nframe() == 0L) {
  main()
}
