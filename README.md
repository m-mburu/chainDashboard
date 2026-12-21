
<!-- Render README.Rmd to update README.md. -->

# chainDashboard

[![R-CMD-check](https://github.com/m-mburu/chainDashboard/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/m-mburu/chainDashboard/actions/workflows/R-CMD-check.yaml)

`chainDashboard` helps data managers add a study to the shared CHAIN
Shiny app. It reads the study rules, applies site and date filters and
supplies results for tables, charts and downloads. Start by [creating a
study dashboard](#create-a-study-dashboard), then [preview the
example](#preview-the-example) and [connect a published
release](#connect-a-published-release).

## Create a study dashboard

Use R 4.1 or later. Install the package from your local checkout with
`R CMD INSTALL .` after installing its dependencies, or see
[Installation](#installation) for a shared server. You also need a local
copy of [chainShiny](https://github.com/m-mburu/chainShiny) and its app
dependencies. Here the checkout is called `chainShiny`.

In a fresh R session, point `app_dir` to the directory containing
`app.R` and `shared/`. Use the same lower-case study ID you chose in
[chainDataPrep](https://github.com/m-mburu/chainDataPrep#create-a-study-project).

``` r
library(chainDashboard)

app_dir <- path.expand("~/CHAIN/chainShiny")
study <- chain_initialize_dashboard(
  app_dir = app_dir,
  study_id = "newstudy",
  title = "New Study"
)

cards <- chain_validate_dashboard(study)
cards$card_id
# "daily_enrolment"
```

The initialiser creates `chainShiny/studies/newstudy/` once. It leaves
the shared app and existing studies unchanged. On subsequent visits, use
`study <- file.path(app_dir, "studies", "newstudy")` and run the
validator again.

| File                                           | What it controls                                            |
|------------------------------------------------|-------------------------------------------------------------|
| `README.Rmd` and `settings.yml`                | Team exercise and display name                              |
| `rules.csv`                                    | Which table, date field and columns each card uses          |
| `filters.csv`                                  | Which card fields each selector filters                     |
| `R/custom-cards.R` and `R/custom-flow.R`       | Optional calculations and flow diagrams                     |
| `tests/example.R` and `tests/test-dashboard.R` | Synthetic counts and checks of the filters and CSV download |

## Preview the example

The preview uses the same daily counts as the chainDataPrep starter. The
synthetic example runs without a processing project. From a terminal in
the chainShiny root, run the generated test.

``` sh
Rscript --vanilla studies/newstudy/tests/test-dashboard.R
```

Return to R and start the app. Stop it when you finish the exercise.

``` r
Sys.setenv(NEWSTUDY_DEMO = "true")
run_chain_dashboard("newstudy", app_dir = app_dir)
Sys.unsetenv("NEWSTUDY_DEMO")
```

| Site | Enrolment date  | Admissions |
|------|-----------------|-----------:|
| A    | 1 December 2026 |          2 |
| A    | 2 December 2026 |          1 |
| B    | 1 December 2026 |          4 |

The three rows represent **seven admissions**. Select site A and 1
December. The screen and downloaded CSV should both show two admissions.
Select site B and 2 December. An empty table means there is no row for
that selection. It cannot establish whether the site recorded zero
admissions.

## Connect a published release

1.  Start a fresh session with `NEWSTUDY_DEMO` unset. Install
    `chainDataPrep` to read the published release. Check that
    `release.csv` identifies `newstudy` and compare `rules.csv` with the
    published `tables.csv`.
2.  The starter expects dated tables with `site_code`. Keep `where`
    empty. To check the actual columns, pass the authorised release
    tables to
    `chain_validate_dashboard(study, tables = release$tables)`. Without
    tables, the validator checks the modules and catalogue only.
3.  Use `studies/newstudy/data/current` under the app root or set
    `NEWSTUDY_RELEASE_DIR` to the published directory. Set
    `NEWSTUDY_SITES` to the approved comma-separated site codes. The
    default requests all sites. Restrict access on the host.
4.  Run
    `chainDashboard::run_chain_dashboard("newstudy", app_dir = app_dir)`
    or set `CHAIN_STUDY=newstudy` on the server. Check the release ID
    and compare a filtered download with an independent count before
    sharing.

## Why this package exists

After `chainDataPrep` publishes prepared tables, the Shiny app needs to
know which table supplies each number and how to apply the selected site
and dates. In NeoBAC 2, the `screened_total` card uses
`screening_by_day`, its `screening_date` field and the `screened_n`
count. The study records these choices in `rules.csv`, where they can be
checked against its definitions.

`chainDashboard` reads the study catalogue, checks its structure,
compiles the views and evaluates each rule against the prepared rows. It
returns results that the Shiny app can display or export. The shared
rule and result code serves more than one CHAIN study, while each study
keeps its own catalogue and reporting definitions. A change to common
evaluation logic can then be made in one package instead of copied
across study apps.

## Installation

The development version is available from
[GitHub](https://github.com/m-mburu/chainDashboard). On RStudio Server,
the package maintainer can install it into the shared site library. Use
R 4.1.0 or later and an account with write access to that library.

``` r
site_library <- .Library.site[[1L]]

install.packages("remotes", lib = site_library)

remotes::install_github(
  "m-mburu/chainDashboard",
  lib = site_library,
  upgrade = "never"
)

find.package("chainDashboard", lib.loc = site_library)
```

If the shared library is outside R’s default site paths, configure
`R_LIBS_SITE` before starting R.

## Development and checks

Each topic has a flat source under `dev/`. Fusen generates grouped R and
test files in the standard package directories. The
[manifest](dev/config_fusen.yaml) links the two.

| Flat directory          | Responsibility                                                       |
|-------------------------|----------------------------------------------------------------------|
| `dev/metadata/`         | Compile dashboard metadata and validate study event definitions.     |
| `dev/rules/`            | Normalise filters and evaluate compiled rules.                       |
| `dev/events/`           | Build and summarise visit worklists.                                 |
| `dev/study_monitoring/` | Weekly screening and study flow summaries.                           |
| `dev/quality/`          | Form completeness and read-only query tables.                        |
| `dev/repositories/`     | Read authorised project rules, query settings and provider statuses. |
| `dev/reporting/`        | Report specifications and PDF rendering.                             |
| `dev/layout/`           | Validate, generate and score layout candidates.                      |
| `dev/usage/`            | Summarise usage events collected and validated by the app.           |

Dashboard compilation, rule evaluation, report preparation and PDF/CSV
export, enrolment summaries, visit worklists, weekly screening, study
flow, layout scoring and usage summaries are implemented and exported.
`compile_legacy_dashboard()` builds dashboard metadata from prepared
legacy rule tables. `evaluate_rule()` returns a typed
`chain_rule_result` with a stable rule ID. The [legacy extraction
guide](dev/guidance/implementation-guide.md#extracting-reusable-code-from-the-legacy-shiny-app)
lists the implemented adapters. Package checks use synthetic fixtures.

Start with [AGENTS.md](AGENTS.md) and the [Fusen
workflow](dev/guidance/fusen-workflow.md). See [development
checks](dev/0-dev_history.Rmd) for the standard GitHub workflow and the
local R package check. The maintainer address in `DESCRIPTION` is a
placeholder. Confirm the maintainer and distribution terms before
release.
