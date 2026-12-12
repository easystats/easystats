# The impact of easystats

*easystats* started in 2019 as a handful of R packages to help
researchers understand, check, describe and report their statistical
models. Since then, it has become part of the everyday toolkit of
researchers in fields as far apart as ecology, psychology and medicine,
and part of the infrastructure on which many other R packages are built.

This page gathers the numbers that show this reach. They were retrieved
between 8 December 2026 and 11 December 2026 from public sources, listed
[at the end](#sources). Each source misses some uses (for example,
downloads from other CRAN mirrors, or papers that use the packages
without citing them), so **every number below is a lower bound**.

## At a glance

- **45.4 million downloads** from CRAN since March 2019, and **9.4
  million** in the last 12 months alone.
- ***insight* is in the top 1%** of the 25,960 packages on CRAN, six
  *easystats* packages are in the top 2%, and all ten are in the top 5%.
- **253 CRAN packages** (about 1 in 100) depend on *easystats*,
  including *modelsummary*, *marginaleffects*, *ggeffects*, *sjPlot*,
  *MuMIn* and *ggstatsplot*.
- **13,547 publications** cite *easystats*; **293** of them are among
  the 1% most cited publications of their field and year.
- Cited in **all 26 scientific fields** of the OpenAlex classification,
  by authors working in **171 countries**.
- **1,703 citing publications** have co-authors at hospitals or
  companies, and **1,212** at public agencies.

## Downloads

Between 5 March 2019 and 6 December 2026, the ten *easystats* packages
and the *easystats* meta-package were downloaded **45,404,116 times**
from CRAN. In the last three months, they were downloaded about 27,000
times a day, or **once every 3.2 seconds**. These counts come from
Posit’s CRAN mirror only, so they leave out every other CRAN mirror,
r-universe and system package managers. The packages were downloaded
another 2.2 million times from conda-forge.

![Bar chart of CRAN downloads of easystats packages per
year.](impact_files/figure-html/downloads-per-year-1.png)

2019 starts on 5 March, with the first release of *insight*. 2026 runs
to 6 December (lighter bar). Source: cranlogs.

To compare with the rest of CRAN, we ranked all 25,960 CRAN packages by
their downloads over the 12 months from December 2025 to November 2026.
*insight* came 252nd, which puts it in the top 1%. *datawizard*,
*performance*, *bayestestR*, *parameters* and *effectsize* are also in
the top 2%, and each of the ten packages is in the top 5%.

| Package | First release | Downloads (all time) | Downloads (last 12 months) | CRAN rank (last 12 months) | Top % |
|:---|---:|---:|---:|---:|---:|
| *insight* | 2019 | 12,189,177 | 2,244,277 | 252 | 1.0% |
| *datawizard* | 2021 | 8,199,729 | 1,721,093 | 287 | 1.1% |
| *performance* | 2019 | 5,678,767 | 1,319,312 | 333 | 1.3% |
| *bayestestR* | 2019 | 5,475,962 | 1,192,611 | 342 | 1.3% |
| *parameters* | 2019 | 5,400,912 | 1,080,566 | 360 | 1.4% |
| *effectsize* | 2019 | 4,005,686 | 784,264 | 440 | 1.7% |
| *correlation* | 2020 | 1,526,461 | 314,858 | 725 | 2.8% |
| *see* | 2019 | 1,262,111 | 295,601 | 746 | 2.9% |
| *modelbased* | 2020 | 980,460 | 285,842 | 763 | 2.9% |
| *report* | 2021 | 460,052 | 115,468 | 1,269 | 4.9% |
| *easystats* | 2022 | 224,799 | 76,139 | 1,576 | 6.1% |

Ranks are out of 25,960 CRAN packages. The meta-package *easystats*,
which installs all the others, was first released in 2022.

These downloads come from all over the world: in a single week (5 to 11
October 2026), the packages were downloaded **179,795 times from 161
countries**.

## Built into other software

The *easystats* packages are lightweight and have few dependencies,
which makes them safe to build on. Many developers do:

- **96 CRAN packages** import an *easystats* package directly, and **157
  more** depend on those, so **253 CRAN packages** (about 1 in 100) rely
  on *easystats*.
- 51 more CRAN packages suggest it as an optional dependency, and 10
  Bioconductor packages depend on it.
- In the 12 months to November 2026, these 253 packages were downloaded
  **6.0 million times**: many people use *easystats* without ever
  installing it themselves.

*insight*, which gives a single interface to statistical models of any
kind, supports **251 model classes**. The *easystats* packages that
other packages import most often are *insight* (40 packages),
*performance* (24 packages) and *bayestestR* (20 packages). The table
below lists the most downloaded packages that import *easystats*
directly.

| Package | Uses | Downloads (last 12 months) |
|:---|:---|---:|
| *effects* | insight | 503,971 |
| *modelsummary* | insight, parameters, performance | 460,732 |
| *marginaleffects* | insight | 427,624 |
| *ggeffects* | datawizard, insight | 404,935 |
| *sjlabelled* | datawizard, insight | 337,007 |
| *sjmisc* | datawizard, insight | 301,233 |
| *sjPlot* | bayestestR, datawizard, insight, parameters, performance | 297,962 |
| *MuMIn* | insight | 264,924 |
| *sjstats* | datawizard, effectsize, insight, parameters, performance | 239,445 |
| *ggstatsplot* | correlation, datawizard, insight, parameters, performance | 116,429 |
| *statsExpressions* | bayestestR, correlation, datawizard, effectsize, insight, parameters, performance | 107,945 |
| *dotwhisker* | parameters, performance | 63,400 |

## Cited across the sciences

[OpenAlex](https://openalex.org/) lists **13,547 publications** that
cite the *easystats* papers or packages (a publication that cites
several packages is counted once). Their number has grown every year:

![Bar chart of publications citing easystats per
year.](impact_files/figure-html/citations-per-year-1.png)

2026 runs to 8 December (lighter bar). Source: OpenAlex.

The most cited packages are *performance* (7,477 citing publications),
*effectsize* (2,552) and *bayestestR* (2,449), followed by *parameters*
(646) and *correlation* (580).

These are not obscure papers:

- **293** of them are among the **1% most cited** publications of their
  field and year, and **2,509** are in the top 10% (OpenAlex’s
  field-normalised percentiles).
- Together, they have been cited **134,738 times** themselves.
- **371** appeared in flagship journals, such as *eLife* (86), *Nature
  Communications* (69), *PNAS* (36), *Science* (25), *Nature Ecology &
  Evolution* (22), *Science Advances* (22), *Nature Human Behaviour*
  (20), *Nature* (18), *Cell Reports* (7) and *PNAS Nexus* (7).

Some of the most cited examples:

- *Bayesian Analysis Reporting Guidelines*, Nature Human Behaviour, 2021
  (cites *bayestestR*). <https://doi.org/10.1038/s41562-021-01177-7>
- *Trust in scientists and their role in society across 68 countries*,
  Nature Human Behaviour, 2025 (cites *datawizard*).
  <https://doi.org/10.1038/s41562-024-02090-5>
- *Behavioural nudges increase COVID-19 vaccinations*, Nature, 2021
  (cites *effectsize*). <https://doi.org/10.1038/s41586-021-03843-2>
- *Ecological memory of recurrent drought modifies soil processes via
  changes in soil microbial community*, Nature Communications, 2021
  (cites *effectsize*). <https://doi.org/10.1038/s41467-021-25675-4>
- *Inferring and perturbing cell fate regulomes in human brain
  organoids*, Nature, 2022 (cites *bayestestR*).
  <https://doi.org/10.1038/s41586-022-05279-8>
- *A canonical trajectory of executive function maturation from
  adolescence to adulthood*, Nature Communications, 2023 (cites
  *performance*). <https://doi.org/10.1038/s41467-023-42540-8>

## From ecology to medicine

*easystats* is cited in **all 26 scientific fields** of the OpenAlex
classification, and in 216 of their subfields. The largest group is
**agricultural and biological sciences** (2,974 publications, many of
them in ecology, evolution, behavior and systematics), followed by
environmental science, psychology, medicine and neuroscience.

![Horizontal bar chart of the 15 scientific fields with the most
publications citing easystats.](impact_files/figure-html/fields-1.png)

The 15 fields with the most citing publications (out of 26). Each
publication is assigned to the field of its main topic. Source:
OpenAlex.

## Around the world

The authors of the citing publications work in **171 countries**, 92 of
which are low- or middle-income economies (World Bank classification).
The countries with the most citing publications are the United States
(3,991), Germany (2,122), the United Kingdom (1,832), Canada (1,142),
France (978) and Australia (963).

![World map of the countries where the authors of publications citing
easystats work, shaded by the number of
publications.](impact_files/figure-html/map-1.png)

Countries of the institutions of the authors of citing publications. A
publication counts once for each country among its authors. Dots mark
countries too small to see. Source: OpenAlex; map outlines from the
`maps` package.

## Beyond universities

Many of the citing publications have co-authors outside universities.
**1,703** involve hospitals or companies, and **1,212** involve public
agencies. The most frequent are:

- **Hospitals:** University Medical Center Hamburg-Eppendorf; Charité –
  Universitätsmedizin Berlin; Vanderbilt University Medical Center;
  Universitäre Psychiatrische Kliniken Basel; Central Institute of
  Mental Health; Massachusetts General Hospital; Amsterdam UMC.
- **Companies** (210 in total), for example: Roche, Boehringer
  Ingelheim, Google, Pfizer, Siemens Healthineers, Syngenta, BASF,
  Bayer, Corteva, Medtronic, Microsoft, GlaxoSmithKline, Johnson &
  Johnson.
- **Public agencies:** Agricultural Research Service; United States
  Department of Agriculture; United States Geological Survey; United
  States Fish and Wildlife Service; US Forest Service; National Park
  Service; Fisheries and Oceans Canada; Environment and Climate Change
  Canada; National Oceanic and Atmospheric Administration.

## Changing how results are reported

*easystats* does not only make existing methods easier to use: it also
encourages better reporting practices. One example is the **probability
of direction** (*pd*), an index of effect existence for Bayesian models
described by [Makowski et
al. (2019)](https://doi.org/10.3389/fpsyg.2019.02767) and computed by
[`bayestestR::p_direction()`](https://easystats.github.io/bayestestR/reference/p_direction.html).
Before 2019, the term appeared in 2 to 5 publications a year in the
Europe PMC full-text database. It appeared in 141 in 2025, and in 187 in
2026 by 8 December.

![Bar chart of publications mentioning the probability of direction per
year.](impact_files/figure-html/pd-per-year-1.png)

Europe PMC searches the full text of open-access papers in the life
sciences only, so these counts are a lower bound. 2026 runs to 8
December (lighter bar).

The reporting guidelines for Bayesian analyses published in *Nature
Human Behaviour* ([Kruschke,
2021](https://doi.org/10.1038/s41562-021-01177-7)) also cite
*bayestestR*.

## Taught and recognised

- Andy Field’s *Discovering Statistics Using R and RStudio* (SAGE, 2nd
  edition, 2026), a standard statistics textbook, builds its R workflow
  on *easystats*. Its companion tutorial package,
  [*discovr*](https://github.com/profandyfield/discovr), loads
  *easystats* by default and teaches with seven of the ten packages.
- In *Learning Analytics Methods and Tutorials* (Springer, 2024), the
  chapter by Tikka and colleagues teaches introductory statistics to
  education researchers with *report*, *correlation*, *performance* and
  *see*.
- The Society for the Improvement of Psychological Science (SIPS) gave
  the *easystats* collection its **Mission Award** in 2023, and a
  **Commendation** to *bayestestR* in 2020.
- Wikipedia has articles on
  [*easystats*](https://en.wikipedia.org/wiki/Easystats) and on the
  [probability of
  direction](https://en.wikipedia.org/wiki/Probability_of_direction).

## Built by a community

*easystats* is developed in the open on
[GitHub](https://github.com/easystats) by an international team. Since
March 2019:

- **100 people** have contributed to the packages;
- **27,668 commits**, **3,797 merged pull requests** and **3,900 closed
  issues**;
- **415 releases** on CRAN;
- **893 exported functions** across the packages;
- **6,871 GitHub stars** on the package repositories.

Development is busier than ever: by 11 December, **729 pull requests**
had been merged in 2026, more than in any previous year.

![Bar chart of pull requests merged into the easystats repositories per
year.](impact_files/figure-html/prs-per-year-1.png)

Pull requests merged in the repositories of the *easystats* GitHub
organization, not counting those opened by bots. 2026 runs to 11
December (lighter bar). Source: GitHub.

Thank you to everyone who has used, cited, taught, reported bugs in, or
contributed to *easystats*! If it helped your work, please [cite
it](https://easystats.github.io/easystats/articles/citation.html): it is
what makes this page possible.

## Sources and method

- **Downloads** (retrieved 8 December 2026): daily CRAN downloads from
  [cranlogs](https://cranlogs.r-pkg.org/), which only covers Posit’s
  CRAN mirror. Ranks compare the downloads of all 25,960 CRAN packages
  over the last 12 full months. The countries come from one week (5 to
  11 October 2026) of the raw logs of the same mirror. conda-forge
  downloads come from anaconda.org.
- **Dependencies** (retrieved 8 December 2026): the CRAN and
  Bioconductor package indexes (`Depends`, `Imports` and `LinkingTo`
  fields, followed recursively).
- **Citations** (retrieved 8 December 2026):
  [OpenAlex](https://openalex.org/) (CC0), for the 19 publications that
  describe the packages: papers in the Journal of Open Source Software,
  Frontiers in Psychology and Behavior Research Methods, and the DOIs
  that CRAN gives each package. Each citing publication is counted once.
  Fields, author countries and citation percentiles are OpenAlex’s;
  income groups come from the World Bank.
- **Mentions** (retrieved 8 December 2026): [Europe
  PMC](https://europepmc.org/) full-text search.
- **Development** (retrieved 11 December 2026): the GitHub and
  [R-universe](https://easystats.r-universe.dev/) APIs, and the CRAN
  archive for releases. Pull requests opened by bots (Dependabot, GitHub
  Actions and Copilot) are not counted.

The data are in
[`vignettes/impact_data.json`](https://github.com/easystats/easystats/blob/main/vignettes/impact_data.json),
and the script that collects them is
[`scripts/impact/update_impact.R`](https://github.com/easystats/easystats/blob/main/scripts/impact/update_impact.R).
