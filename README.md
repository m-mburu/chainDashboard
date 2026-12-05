
<!-- README.md is generated from README.Rmd. Edit README.Rmd. -->

# chainDashboard

[![R-CMD-check](https://github.com/m-mburu/chainDashboard/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/m-mburu/chainDashboard/actions/workflows/R-CMD-check.yaml)

`chainDashboard` prepares results for CHAIN study dashboards. It
validates study settings, evaluates rules against authorised extracts
and produces worklists, monitoring summaries and report tables. The
Shiny application supplies the study data and filters, manages access
and displays the results.

## Follow-up visits

Which visits need attention on the reporting date? The schedule has one
row per scheduled visit. A participant can contribute several visits, so
each row has its own `instance_id`. In this fictional schedule, both
visits are expected and `NA` in `actual_date` means no visit has been
recorded.

``` r
library(chainDashboard)

reporting_date <- as.Date("2026-04-30")
schedule <- data.frame(
  instance_id = c("visit-1", "visit-2"),
  site = "site-a",
  event_id = "day-21",
  event_label = "Day 21",
  is_expected = TRUE,
  window_start = as.Date(c("2026-04-28", "2026-04-25")),
  target_date = as.Date(c("2026-04-30", "2026-04-27")),
  window_end = as.Date(c("2026-05-02", "2026-04-29")),
  actual_date = as.Date(c(NA, NA))
)

worklist <- build_visit_worklist(schedule, reporting_date)
knitr::kable(worklist[, c("instance_id", "status")], format = "pipe")
```

| instance_id | status    |
|:------------|:----------|
| visit-1     | Due today |
| visit-2     | Overdue   |

The first visit is due on 30 April. The second is overdue because its
window closed on 29 April. Summarising the same rows gives a count for
each site and event.

``` r
visit_summary <- summarise_visit_worklist(worklist)
knitr::kable(visit_summary, format = "pipe")
```

| site | event_id | event_label | expected_visits | completed_visits | overdue_visits | unknown_status |
|:---|:---|:---|---:|---:|---:|---:|
| site-a | day-21 | Day 21 | 2 | 0 | 1 | 0 |

There are two expected visits, one overdue and zero completed. Both
visits have known eligibility and usable windows, so neither has unknown
status.

## Package sources

The [Fusen manifest](dev/config_fusen.yaml) maps each flat source under
`dev/` to its generated R and test files.

| Flat directory | What it covers |
|----|----|
| [Metadata](dev/metadata/) | Dashboard configuration and study event definitions |
| [Rules](dev/rules/) | Filters and calculations for dashboard components |
| [Events](dev/events/) | Visit worklists and follow-up counts |
| [Study monitoring](dev/study_monitoring/) | Weekly screening, study flow and enrolment |
| [Quality](dev/quality/) | Form completeness and read-only query tables |
| [Repositories](dev/repositories/) | Rules, processed data and query status readers |
| [Reporting](dev/reporting/) | Report preparation and PDF, PNG and CSV exports |
| [Layout](dev/layout/) | Dashboard layout constraints, candidates and scores |
| [Usage](dev/usage/) | Counts from usage events validated by the app |

See the [implementation guide](dev/guidance/implementation-guide.md) for
function contracts and the [Fusen
workflow](dev/guidance/fusen-workflow.md) for source changes and
regeneration.

## Package checks

To update the GitHub README, run this from the package root with
`pkgload`, `rmarkdown` and Pandoc available.

``` sh
Rscript --vanilla \
  -e 'pkgload::load_all(export_all = FALSE)' \
  -e 'rmarkdown::render("README.Rmd")'
```

Commit both files. On Ubuntu with the release version of R, the
package-check workflow renders the README and checks that it matches the
committed `README.md`. The workflow also builds and checks the package
on Linux, macOS and Windows using synthetic fixtures.

To run the package check locally, use the tarball name printed by the
build.

``` sh
R CMD build .
R CMD check --no-manual chainDashboard_0.0.0.9000.tar.gz
```
