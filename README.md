
<!-- Render README.Rmd to update README.md. -->

# chainDashboard

An internal Fusen scaffold for reusable CHAIN study rules and report
specifications. Open `chainDashboard.Rproj` in RStudio or work from this
directory in a terminal.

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

Each topic has a flat source under `dev/`. Fusen generates grouped R and
test files in the standard package directories. The
[manifest](dev/config_fusen.yaml) links the two.

| Flat directory | Responsibility |
|----|----|
| `dev/metadata/` | Compile dashboard metadata and validate study event definitions. |
| `dev/rules/` | Normalise filters and evaluate compiled rules. |
| `dev/events/` | Build and summarise visit worklists. |
| `dev/study_monitoring/` | Weekly screening and study flow summaries. |
| `dev/quality/` | Form completeness and read-only query tables. |
| `dev/repositories/` | Read authorised project rules, query settings and provider statuses. |
| `dev/reporting/` | Report specifications and PDF rendering. |
| `dev/layout/` | Validate, generate and score layout candidates. |
| `dev/usage/` | Summarise usage events collected and validated by the app. |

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
