# chainDashboard

An internal Fusen scaffold for reusable CHAIN study rules and report
specifications. Open `chainDashboard.Rproj` in RStudio or work from this
directory in a terminal.

Each topic has a flat source under `dev/`. Fusen generates grouped R and test
files in the standard package directories. The
[manifest](dev/config_fusen.yaml) links the two.

| Flat directory | Responsibility |
| --- | --- |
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
export, enrolment summaries, visit worklists, weekly screening, study flow,
layout scoring and usage summaries are implemented and exported. `compile_legacy_dashboard()`
builds dashboard metadata from prepared legacy rule tables.
`evaluate_rule()` returns a typed `chain_rule_result` with a stable rule ID.
The
[legacy extraction guide](dev/guidance/implementation-guide.md#extracting-reusable-code-from-the-legacy-shiny-app)
lists the implemented adapters. Package checks use synthetic fixtures.


Start with [AGENTS.md](AGENTS.md) and the
[Fusen workflow](dev/guidance/fusen-workflow.md). See
[development checks](dev/0-dev_history.Rmd) for the standard GitHub
workflow and the local R package check. The maintainer address in
`DESCRIPTION` is a placeholder. Confirm the maintainer and distribution terms
before release.
