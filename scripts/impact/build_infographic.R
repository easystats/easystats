# Build the infographic shown at the top of the "impact" vignette
#
#   Rscript scripts/impact/build_infographic.R
#
# Run from the root of the repository, after update_impact.R. Reads
# vignettes/impact_data.json, fills scripts/impact/infographic_template.html
# and renders it to vignettes/images/impact_infographic.png (2400 pixels wide).
# The filled page is also kept in scripts/impact/cache/infographic.html, to
# look at in a browser.
#
# Needs the jsonlite, ggplot2 and maps packages, and Chrome, Chromium or Edge
# (set CHROME_PATH if it is not found). The fonts (Inter, JetBrains Mono) come
# from Google Fonts, so rendering needs an internet connection.
#
# Options:
#   --html-only   fill the template but do not render the PNG

TEMPLATE <- "scripts/impact/infographic_template.html"
DATA <- "vignettes/impact_data.json"
LOGO <- "man/figures/logo.png"
OUT_HTML <- "scripts/impact/cache/infographic.html"
OUT_PNG <- "vignettes/images/impact_infographic.png"
WIDTH <- 1200 # CSS pixels; the PNG is twice as wide

# Text that is not computed from the data
TITLE <- 'The impact of <span class="grad">easystats</span>'
# (%s is the year of the first release)
SUBTITLE <- paste(
  "Started in %s, easystats is one of the most influential and popular collections",
  "of R packages to understand, check, describe and report statistical models."
)
PD_YEAR <- 2019 # year of the paper that described the probability of direction

# Names to show as examples, when they are in the data (shorter name in front)
HOSPITALS <- c(
  "Charité Berlin" = "Charité – Universitätsmedizin Berlin",
  "Massachusetts General Hospital" = "Massachusetts General Hospital"
)
COMPANIES <- c("Roche", "Pfizer", "Google", "Microsoft")
AGENCIES <- c(
  "the USDA" = "United States Department of Agriculture",
  "the US Geological Survey" = "United States Geological Survey",
  NOAA = "National Oceanic and Atmospheric Administration"
)
VENUES <- c(
  Nature = "Nature", Science = "Science",
  PNAS = "Proceedings of the National Academy of Sciences"
)
NOTABLE <- c("modelsummary", "marginaleffects", "ggeffects", "sjPlot", "MuMIn", "ggstatsplot")

# Colours (also in the template)
GRADIENT <- c("#FDC132", "#FE9A2B", "#EA365F") # amber, orange, rose
MAP_BINS <- c("#6F2E5D", "#CE4173", "#FE8F3C", "#FDDA5C")
MAP_NONE <- "#272131"
CARD <- "#18151F"

if (!file.exists(DATA)) stop("Run this script from the root of the easystats repository.", call. = FALSE)
args <- commandArgs(trailingOnly = TRUE)

impact <- jsonlite::read_json(DATA, simplifyVector = TRUE)
dl <- impact$downloads
rd <- impact$revdeps
ci <- impact$citations
me <- impact$mentions
gh <- impact$github


# Formatting -----------------------------------------------------------------

fmt <- function(x) format(round(x), big.mark = ",", scientific = FALSE, trim = TRUE)
mfmt <- function(x) sprintf("%.1fM", x / 1e6)
esc <- function(x) {
  x <- gsub("&", "&amp;", x, fixed = TRUE)
  x <- gsub("<", "&lt;", x, fixed = TRUE)
  gsub(">", "&gt;", x, fixed = TRUE)
}
month_year <- function(x) {
  x <- as.Date(x)
  paste(month.name[as.integer(format(x, "%m"))], format(x, "%Y"))
}
day_month <- function(x) {
  x <- as.Date(x)
  paste(as.integer(format(x, "%d")), month.name[as.integer(format(x, "%m"))])
}
date_range <- function(from, to) {
  from <- as.Date(from)
  to <- as.Date(to)
  if (from == to) {
    paste(as.integer(format(to, "%d")), month_year(to))
  } else if (format(from, "%Y-%m") == format(to, "%Y-%m")) {
    paste0(as.integer(format(from, "%d")), "–", as.integer(format(to, "%d")), " ", month_year(to))
  } else {
    paste(day_month(from), "–", paste(as.integer(format(to, "%d")), month_year(to)))
  }
}
ordinal <- function(n) {
  suffix <- if (n %% 100 %in% 11:13) "th" else c("th", "st", "nd", "rd", rep("th", 6))[n %% 10 + 1]
  paste0(fmt(n), suffix)
}
words <- function(n) {
  numbers <- c("no", "one", "two", "three", "four", "five", "six", "seven", "eight", "nine", "ten")
  if (n %in% 0:10) numbers[n + 1] else fmt(n)
}
and_list <- function(x) {
  if (length(x) <= 1) {
    return(x)
  }
  paste(toString(x[-length(x)]), "and", x[length(x)])
}
# Pick the example names that are in the data, keeping the order given
pick <- function(wanted, available) {
  short <- if (is.null(names(wanted))) wanted else ifelse(nzchar(names(wanted)), names(wanted), wanted)
  keep <- wanted %in% available
  if (!all(keep)) message("Not in the data any more: ", toString(wanted[!keep]))
  short[keep]
}
partial_note <- function(d, until) {
  if (any(d$partial)) sprintf("* %s runs to %s.", max(d$year[d$partial]), day_month(until)) else ""
}
gradient_at <- function(p) {
  m <- grDevices::colorRamp(GRADIENT)(pmin(pmax(p, 0), 1))
  grDevices::rgb(m[, 1], m[, 2], m[, 3], maxColorValue = 255)
}


# SVG pieces -----------------------------------------------------------------

# Bars for yearly counts. The colour runs from rose (bottom) to amber (top of
# the tallest bar), and a year that is not over yet is hatched.
bar_chart <- function(d, id, width, height, labels = fmt, highlight = NULL) {
  top <- 24
  bottom <- 26
  base <- height - bottom
  band <- width / nrow(d)
  bw <- band * 0.66
  k <- (base - top) / max(d$n)
  out <- c(
    sprintf('<svg class="bars" width="%s" height="%s" viewBox="0 0 %s %s">', width, height, width, height),
    "<defs>",
    sprintf('<linearGradient id="%s-g" gradientUnits="userSpaceOnUse" x1="0" y1="%s" x2="0" y2="%s">', id, base, top),
    '<stop offset="0" stop-color="#EC3C59"/><stop offset="0.5" stop-color="#FD972B"/>',
    '<stop offset="1" stop-color="#FDC232"/></linearGradient>',
    sprintf('<pattern id="%s-s" width="9" height="9" patternUnits="userSpaceOnUse" patternTransform="rotate(45)">', id),
    '<rect width="4.6" height="9" fill="#fff"/></pattern>',
    sprintf('<mask id="%s-m"><rect width="%s" height="%s" fill="url(#%s-s)"/></mask>', id, width, height, id),
    "</defs>"
  )
  for (i in seq_len(nrow(d))) {
    h <- max(d$n[i] * k, 3)
    x <- (i - 0.5) * band
    partial <- isTRUE(d$partial[i])
    out <- c(
      out,
      sprintf(
        '<rect x="%.1f" y="%.1f" width="%.1f" height="%.1f" rx="3" fill="url(#%s-g)"%s/>',
        x - bw / 2, base - h, bw, h, id, if (partial) sprintf(' mask="url(#%s-m)"', id) else ""
      ),
      sprintf('<text class="v" x="%.1f" y="%.1f">%s</text>', x, base - h - 7, labels(d$n[i])),
      sprintf(
        '<text class="yr%s" x="%.1f" y="%.1f">%s%s</text>',
        if (identical(as.numeric(d$year[i]), as.numeric(highlight))) " hl" else "",
        x, base + 19, d$year[i], if (partial) "*" else ""
      )
    )
  }
  out <- c(out, sprintf('<line class="base" x1="0" x2="%s" y1="%.1f" y2="%.1f"/>', width, base + 0.5, base + 0.5))
  out <- c(out, "</svg>")
  paste(out, collapse = "")
}

# One dot per package on an axis of ranks (as a percentage of CRAN). Dots that
# would overlap are moved up or down, as in a beeswarm.
dot_strip <- function(pct, names, max_pct, width = 290, height = 86) {
  x0 <- 2
  x1 <- width - 10
  mid <- 46
  r <- 4
  sx <- function(p) x0 + (x1 - x0) * p / max_pct
  o <- order(pct)
  placed <- data.frame(x = numeric(0), y = numeric(0))
  y <- numeric(length(pct))
  for (i in o) {
    x <- sx(pct[i])
    for (dy in c(0, -7, 7, -14, 14, -21, 21)) {
      if (all(sqrt((placed$x - x)^2 + (placed$y - (mid + dy))^2) >= 2 * r + 0.8)) break
    }
    y[i] <- mid + dy
    placed <- rbind(placed, data.frame(x = x, y = mid + dy))
  }
  out <- sprintf('<svg class="dots" width="%s" height="%s" viewBox="0 0 %s %s">', width, height, width, height)
  out <- c(out, sprintf('<line x1="%s" x2="%s" y1="%s" y2="%s" stroke="#3A3443"/>', x0, x1 + 6, mid, mid))
  for (k in seq_len(max_pct)) {
    out <- c(
      out,
      sprintf('<line x1="%.1f" x2="%.1f" y1="%s" y2="%s" stroke="#4A4354"/>', sx(k), sx(k), mid + 9, mid + 13),
      sprintf('<text class="tick" x="%.1f" y="%s">%s</text>', sx(k), mid + 36, if (k == 1) "top 1%" else paste0(k, "%"))
    )
  }
  for (i in o) {
    fill <- gradient_at(pct[i] / max_pct)
    out <- c(out, sprintf('<circle cx="%.1f" cy="%.1f" r="%s" fill="%s"/>', sx(pct[i]), y[i], r, fill))
  }
  best <- o[1]
  worst <- o[length(o)]
  out <- c(
    out,
    sprintf(
      '<text class="name" x="%.1f" y="%s" text-anchor="middle">%s</text>',
      sx(pct[best]), mid - 24, esc(names[best])
    ),
    sprintf(
      '<text class="name" x="%.1f" y="%s" text-anchor="end">%s</text>',
      sx(pct[worst]) + r, mid - 24, esc(names[worst])
    ),
    "</svg>"
  )
  paste(out, collapse = "")
}

# World map of citing countries, as in the vignette: Equal Earth projection,
# power-of-ten bins, and a dot for countries too small to see.
world_map <- function(countries, width = 1000) {
  equal_earth <- function(lon, lat) {
    a1 <- 1.340264
    a2 <- -0.081106
    a3 <- 0.000893
    a4 <- 0.003796
    m <- sqrt(3) / 2
    theta <- asin(m * sin(lat * pi / 180))
    t2 <- theta^2
    t6 <- t2^3
    data.frame(
      x = (lon * pi / 180) * cos(theta) / (m * (a1 + 3 * a2 * t2 + t6 * (7 * a3 + 9 * a4 * t2))),
      y = theta * (a1 + a2 * t2 + t6 * (a3 + a4 * t2))
    )
  }
  world <- ggplot2::map_data("world")
  world <- world[world$region != "Antarctica", ]
  world[c("x", "y")] <- equal_earth(pmin(pmax(world$long, -180), 180), world$lat)

  iso <- maps::iso3166
  iso$key <- sub("\\(\\?!.*\\)$", "", iso$mapname)
  iso <- iso[!duplicated(iso$key), ]
  subregion_key <- paste0(world$region, ":", world$subregion)
  world$key <- ifelse(subregion_key %in% iso$key, subregion_key, world$region)
  countries$key <- iso$key[match(countries$code, iso$a2)]

  top <- ceiling(log10(max(countries$n) + 1))
  edges <- 10^(0:top)
  bin_labels <- c(
    paste0(fmt(edges[-length(edges)][-top]), "–", fmt(edges[-1][-top] - 1)),
    paste0(fmt(edges[top]), "+")
  )
  bin_colours <- MAP_BINS
  if (length(bin_labels) != length(MAP_BINS)) bin_colours <- grDevices::colorRampPalette(MAP_BINS)(length(bin_labels))
  countries$bin <- as.integer(cut(countries$n, breaks = c(edges[-length(edges)], Inf), right = FALSE))
  world$bin <- countries$bin[match(world$key, countries$key)]
  world$fill <- ifelse(is.na(world$bin), MAP_NONE, bin_colours[world$bin])

  poly_area <- function(x, y) abs(sum(x * c(y[-1], y[1]) - c(x[-1], x[1]) * y)) / 2
  pieces <- do.call(rbind, lapply(split(world, world$group), function(g) {
    data.frame(key = g$key[1], fill = g$fill[1], area = poly_area(g$x, g$y), x = mean(g$x), y = mean(g$y))
  }))
  pieces <- pieces[order(-pieces$area), ]
  dots <- pieces[!duplicated(pieces$key), ]
  dots$total_area <- tapply(pieces$area, pieces$key, sum)[dots$key]
  dots <- dots[dots$total_area < 2.5e-4 & dots$fill != MAP_NONE, ]

  rx <- range(world$x)
  ry <- range(world$y)
  s <- width / diff(rx)
  height <- diff(ry) * s
  px <- function(x) (x - rx[1]) * s
  py <- function(y) (ry[2] - y) * s

  # One path per colour; points closer than 0.7 units to the previous one are dropped
  ring <- function(g) {
    x <- px(g$x)
    y <- py(g$y)
    keep <- logical(length(x))
    keep[1] <- TRUE
    last <- 1
    for (i in seq_along(x)[-1]) {
      if ((x[i] - x[last])^2 + (y[i] - y[last])^2 > 0.49) {
        keep[i] <- TRUE
        last <- i
      }
    }
    if (sum(keep) < 3) {
      return("")
    }
    paste0("M", paste(sprintf("%.1f,%.1f", x[keep], y[keep]), collapse = "L"), "Z")
  }
  world <- world[order(world$group, world$order), ]
  rings <- vapply(split(world, world$group), ring, character(1))
  ring_fill <- vapply(split(world$fill, world$group), `[`, character(1), 1)
  paths <- vapply(unique(ring_fill), function(f) {
    sprintf('<path d="%s" fill="%s"/>', paste(rings[ring_fill == f], collapse = ""), f)
  }, character(1))
  circles <- sprintf('<circle cx="%.1f" cy="%.1f" r="3.6" fill="%s"/>', px(dots$x), py(dots$y), dots$fill)

  map_svg <- paste0(
    sprintf('<svg viewBox="0 0 %s %.0f" aria-hidden="true">', width, height),
    sprintf('<g stroke="%s" stroke-width="0.9" stroke-linejoin="round">', CARD),
    paste(paths, collapse = ""), paste(circles, collapse = ""), "</g></svg>"
  )
  map_legend <- paste0(
    paste(sprintf("<span><i style=\"background: %s\"></i>%s</span>", bin_colours, bin_labels), collapse = ""),
    sprintf("<span><i style=\"background: %s\"></i>none recorded</span>", MAP_NONE)
  )
  list(svg = map_svg, legend = map_legend)
}


# Values ---------------------------------------------------------------------

v <- list()
v$logo <- paste0("data:image/png;base64,", jsonlite::base64_enc(readBin(LOGO, "raw", file.info(LOGO)$size)))
v$month_year <- month_year(impact$updated)
v$title <- TITLE
first_year <- format(as.Date(dl$first_day), "%Y")
v$subtitle <- esc(sprintf(SUBTITLE, first_year))

# Downloads
v$dl_total <- mfmt(dl$total)
v$dl_since <- month_year(dl$first_day)
v$dl_last12 <- mfmt(dl$last12_total)
v$dl_seconds <- sprintf("%.1f s", 86400 / dl$per_day_last_90d)
v$dl_countries <- fmt(dl$week$n_countries)
v$dl_chart <- bar_chart(dl$by_year, "dl", 532, 250, labels = mfmt)
v$dl_note <- paste(
  partial_note(dl$by_year, dl$last_day),
  sprintf("Posit's CRAN mirror only; another %s downloads came from conda-forge.", mfmt(dl$conda_total))
)

# Citations
v$ci_total <- fmt(ci$unique)
v$ci_chart <- bar_chart(ci$by_year, "ci", 568, 200)
v$ci_note <- partial_note(ci$by_year, ci$retrieved)
v$ci_top1 <- fmt(ci$top1)
v$ci_top10 <- fmt(ci$top10)
v$ci_prestige <- fmt(ci$prestige_total)
v$ci_prestige_examples <- and_list(pick(VENUES, ci$prestige_venues$venue))
v$ci_funded <- fmt(ci$works_with_funder)
v$ci_n_funders <- fmt(ci$n_funders)

# Packages that depend on easystats
v$rd_total <- fmt(rd$cran_total)
v$rd_direct <- fmt(rd$cran_direct)
v$rd_indirect <- fmt(rd$cran_indirect)
notable <- rd$top[match(NOTABLE, rd$top$package), ]
notable <- notable[!is.na(notable$package), ]
v$rd_rows <- paste(sprintf(
  "<div class=\"pkg\"><code>%s</code><b>%s</b></div>",
  esc(notable$package), fmt(notable$downloads_last12m)
), collapse = "")
v$rd_one_in <- fmt(signif(rd$n_cran_packages / rd$cran_total, 1))
v$rd_n_cran <- fmt(rd$n_cran_packages)
v$rd_downstream <- mfmt(rd$downstream_downloads_last12m)
v$model_classes <- fmt(gh$insight_model_classes)

# Countries
v$n_countries <- fmt(ci$n_countries)
v$n_lmic <- fmt(ci$n_lmic)
top_countries <- utils::head(ci$countries, 6)
v$country_rows <- paste(
  sprintf("<tr><td>%s</td><td>%s</td></tr>", esc(top_countries$name), fmt(top_countries$n)),
  collapse = ""
)
map <- world_map(ci$countries)
v$map <- map$svg
v$legend <- map$legend

# Fields
v$n_fields <- fmt(ci$n_fields)
v$n_subfields <- fmt(ci$n_subfields)
fields <- utils::head(ci$fields[order(-ci$fields$n), ], 6)
field_name <- function(x) {
  x <- gsub(" and ", " & ", x, fixed = TRUE)
  paste0(substr(x, 1, 1), tolower(substring(x, 2)))
}
v$field_rows <- paste(sprintf(
  paste0(
    "<div class=\"field\"><div class=\"fl\"><span>%s</span><b>%s</b></div>",
    "<div class=\"track\"><i style=\"width: %.1f%%\"></i></div></div>"
  ),
  esc(field_name(fields$field)), fmt(fields$n), 100 * fields$n / max(fields$n)
), collapse = "")

# Ranks among CRAN packages
core <- dl$by_package[dl$by_package$package != "easystats", ]
core$pct <- 100 * core$rank / dl$n_cran_packages
core <- core[order(core$rank), ]
max_pct <- ceiling(max(core$pct))
n_top2 <- sum(core$pct <= 2)
v$n_cran_dl <- fmt(dl$n_cran_packages)
v$best_pct <- ceiling(core$pct[1])
v$best_pkg <- esc(core$package[1])
v$best_rank <- ordinal(core$rank[1])
v$dots <- dot_strip(core$pct, core$package, max_pct)
v$n_core <- words(nrow(core))
v$n_top2 <- n_top2
v$top2_text <- sprintf(
  "%s in the top 2%%,<br>and all %s in the top %s%%",
  if (n_top2 == 1) "package" else "packages", words(nrow(core)), max_pct
)

# Beyond universities
v$n_hosp <- fmt(ci$works_with_company_or_hospital)
v$hosp_examples <- paste0(esc(toString(c(pick(HOSPITALS, ci$hospitals$name), pick(COMPANIES, ci$companies$name)))), "…")
v$n_agency <- fmt(ci$works_with_agency)
v$agency_examples <- and_list(pick(AGENCIES, ci$agencies$name))

# Probability of direction, functions, papers
pd <- me$counts[me$counts$term == "probability of direction", ]
before <- pd[pd$year < PD_YEAR, ]
now <- if (any(pd$partial)) pd[pd$partial, ][1, ] else pd[nrow(pd), ]
v$pd_year <- PD_YEAR
v$pd_chart <- bar_chart(pd, "pd", 560, 190, highlight = PD_YEAR)
v$pd_note <- partial_note(pd, me$retrieved)
v$pd_now <- fmt(now$n)
v$pd_when <- if (isTRUE(now$partial)) sprintf("in %s so far", now$year) else sprintf("in %s", now$year)
v$pd_before <- sprintf("%s to %s", min(before$n), max(before$n))
if (min(before$n) == max(before$n)) v$pd_before <- fmt(before$n[1])
v$fn_total <- fmt(sum(me$counts$n[me$counts$term == "functions" & me$counts$year >= 2019]))
v$fn_top <- esc(me$functions$name[1])

pp <- ci$papers[!grepl("CRAN$", ci$papers$paper), ]
pp$package <- sub(" \\|.*", "", pp$paper)
in_joss <- pp[!is.na(pp$joss_rank), ]
in_joss <- in_joss[order(in_joss$joss_rank), ]
fwci_best <- pp[which.max(pp$fwci), ]
v$joss_rank <- ordinal(in_joss$joss_rank[1])
v$joss_papers <- fmt(ci$joss_papers)
v$joss_pkg <- esc(in_joss$package[1])
v$fwci <- fmt(fwci_best$fwci)
v$fwci_paper <- "the same paper"
if (fwci_best$paper != in_joss$paper[1]) v$fwci_paper <- sprintf("the <code>%s</code> paper", esc(fwci_best$package))

# Community and recognition
v$gh_since <- month_year(gh$first_cran_release)
v$gh_contributors <- fmt(gh$contributors)
v$gh_commits <- fmt(gh$commits)
v$gh_prs <- fmt(gh$prs_merged)
v$gh_issues <- fmt(gh$issues_closed)
v$gh_releases <- fmt(gh$cran_releases)
v$gh_functions <- fmt(gh$exported_functions)
v$gh_stars <- fmt(gh$stars_package_repos)
n_type <- function(types) sum(ci$by_type$n[ci$by_type$type %in% types])
v$n_theses <- fmt(n_type("dissertation"))
v$n_books <- fmt(n_type(c("book", "book-chapter")))

retrieved <- range(as.Date(c(dl$retrieved, rd$retrieved, ci$retrieved, me$retrieved, gh$retrieved)))
v$retrieved <- date_range(retrieved[1], retrieved[2])


# Fill the template ----------------------------------------------------------

page <- paste(readLines(TEMPLATE, encoding = "UTF-8", warn = FALSE), collapse = "\n")
keys <- unique(regmatches(page, gregexpr("\\{\\{[a-z0-9_]+\\}\\}", page))[[1]])
missing <- setdiff(substr(keys, 3, nchar(keys) - 2), names(v))
if (length(missing)) stop("No value for: ", toString(missing), call. = FALSE)
for (k in keys) {
  page <- paste(strsplit(page, k, fixed = TRUE)[[1]], collapse = as.character(v[[substr(k, 3, nchar(k) - 2)]]))
}
dir.create(dirname(OUT_HTML), showWarnings = FALSE, recursive = TRUE)
con <- file(OUT_HTML, open = "w", encoding = "UTF-8")
writeLines(page, con, useBytes = TRUE)
close(con)
message("Wrote ", OUT_HTML)
if ("--html-only" %in% args) quit(save = "no")


# Render ---------------------------------------------------------------------

find_browser <- function() {
  env <- Sys.getenv(c("CHROME_PATH", "CHROMOTE_CHROME"))
  candidates <- c(
    env[nzchar(env)],
    "C:/Program Files/Google/Chrome/Application/chrome.exe",
    "C:/Program Files (x86)/Google/Chrome/Application/chrome.exe",
    "C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe",
    "C:/Program Files/Microsoft/Edge/Application/msedge.exe",
    "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome",
    "/Applications/Chromium.app/Contents/MacOS/Chromium",
    "/Applications/Microsoft Edge.app/Contents/MacOS/Microsoft Edge",
    Sys.which(c("google-chrome", "google-chrome-stable", "chromium", "chromium-browser", "microsoft-edge"))
  )
  candidates <- candidates[nzchar(candidates) & file.exists(candidates)]
  if (!length(candidates)) stop("Chrome, Chromium or Edge not found: set CHROME_PATH to its executable.", call. = FALSE)
  candidates[[1]]
}

browser <- find_browser()
url <- paste0("file:///", sub("^/", "", normalizePath(OUT_HTML, winslash = "/")))
profile <- tempfile("chrome-profile-")
run_browser <- function(...) {
  system2(
    browser,
    c(
      "--headless=new", "--disable-gpu", "--hide-scrollbars", "--no-first-run",
      paste0("--user-data-dir=", shQuote(profile)), "--virtual-time-budget=20000", ...
    ),
    stdout = TRUE, stderr = FALSE
  )
}

# First pass: read the height of the page once the fonts are loaded
dom <- paste(run_browser("--dump-dom", shQuote(url)), collapse = "\n")
height <- as.integer(sub('.*data-height="([0-9]+)".*', "\\1", dom))
if (is.na(height)) stop("Could not read the height of the page (are the fonts reachable?).", call. = FALSE)

# Second pass: the screenshot, at twice the resolution (to a temporary file, so
# that a failed render does not leave an old image in place unnoticed)
png <- normalizePath(tempfile(fileext = ".png"), winslash = "/", mustWork = FALSE)
invisible(run_browser(
  "--force-device-scale-factor=2", sprintf("--window-size=%s,%s", WIDTH, height),
  paste0("--screenshot=", shQuote(png)), shQuote(url)
))
unlink(profile, recursive = TRUE)
if (!file.exists(png)) stop("The screenshot was not written.", call. = FALSE)
invisible(file.copy(png, OUT_PNG, overwrite = TRUE))
unlink(png)
message(sprintf("Wrote %s (%s x %s pixels)", OUT_PNG, 2 * WIDTH, 2 * height))
