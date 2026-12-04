# chainDashboard implementation guide

Use this guide to choose the next function and agree what its caller should
receive. The table follows the current [Fusen manifest](../config_fusen.yaml).
The metadata, rule, visit, monitoring, quality, repository, report, layout and
usage contracts in this guide are implemented and covered by package tests.
The legacy extraction section lists the implemented adapters. The three
laboratory functions below remain proposed additions, and the live database,
browser and production checks are tracked in the local verification record.

## 1. Metadata and rule evaluation

| Function and source | Intended output | First check |
| --- | --- | --- |
| `compile_dashboard(metadata)` · [Metadata flat](../metadata/flat_dashboard_spec.Rmd) | Ordered dashboard specification with stable view, rule, component and event IDs. | Reject duplicate IDs and cross-project references. |
| `validate_study_events(event_definitions, source_mappings)` · Metadata flat | Validated event definitions and a source-to-canonical event lookup. | Reject an ambiguous mapping or invalid visit window. |
| `normalise_dashboard_filters(site_ids, date_range, event_ids)` · [Rules flat](../rules/flat_rule_engine.Rmd) | Named filter list with deduplicated site and event IDs and inclusive dates. | `NULL` means all authorised options. An empty ID vector means none. |
| `evaluate_rule(rule, data, filters)` · Rules flat | A `chain_rule_result` with `kind` (`table`, `series`, `values`, `text` or `plot_spec`), stable `rule_id` and the selected rows, values, series or plot data. | Match independently expected IDs and values. Preserve the input table. Errors retain `rule_id` and `stage`. |

## 2. Follow-up, screening and data quality

| Function and source | Intended output | First check |
| --- | --- | --- |
| `build_visit_worklist(schedule, as_of)` · [Visit flat](../events/flat_visit_worklists.Rmd) | One row per scheduled visit instance with status and status as-of date. | Distinguish due today, overdue, late completion and unknown eligibility. |
| `summarise_visit_worklist(worklist)` · Visit flat | Counts of expected, completed, overdue and unknown visit instances by site and event. | Distinct event IDs remain separate when their labels match. |
| `summarise_weekly_screening(records, reporting_period)` · [Monitoring flat](../study_monitoring/flat_study_monitoring.Rmd) | Screened, eligible and enrolled counts and their denominators by site and reporting week. | Distinguish an empty reporting week from unavailable coverage. |
| `summarise_study_flow(records, milestones)` · Monitoring flat | Milestone counts and transitions for a table or flowchart, with clear cohort definitions. | Reconcile transitions against the eligible cohort. |
| `summarise_enrolments(records, reporting_period)` · Monitoring flat | Site-month enrolment counts, the filtered period total and a rate on the same denominator for every card. | KPI, chart, table and CSV agree after a site or date change. |
| `summarise_completeness(expected, observed)` · [Quality flat](../quality/flat_data_quality.Rmd) | Expected, received, complete and unknown counts by configured site, event and form. | Keep expected forms with no matching submission in the denominator. |
| `prepare_query_table(rows, links, statuses, policy)` · Quality flat | Read-only query rows with link and provider status, subject to the display policy. | Preserve unlinked rows and reject a join that duplicates records. |

These functions take authorised data and study definitions as input. Use the
same evaluated snapshot for the worklist, summaries and exports. The
prototype already exercises the two visit contracts on synthetic data.

## 3. Reports, layout and usage

| Function and source | Intended output | First check |
| --- | --- | --- |
| `build_report(view_snapshot)` · [Reports flat](../reporting/flat_reports.Rmd) | Ordered `chain_report` with the active view, copied filters, section statuses and one export table. | Match the scope, section order and presentation IDs of the selected view. |
| `render_report_pdf(report, output_file)` · Reports flat | A PDF at the supplied destination and its path returned invisibly. | Open a rendered fixture and compare its values with the report's CSV. |
| `write_report_csv(report, output_file)` · Reports flat | The report's copied export table as UTF-8 CSV. | Check that a later filter change cannot alter an earlier export. |
| `validate_layout(layout, constraints)` · [Layout flat](../layout/flat_layout.Rmd) | Validation result with reasons when a layout fails its profile constraints. | Reject overlap, duplicate positions or missing required components. |
| `generate_candidates(components, constraints)` · Layout flat | A bounded, deterministically ordered collection of candidate layouts. | Repeating the same inputs produces the same candidates within the budget. |
| `score_layout(measurements, policy)` · Layout flat | An overall score, component penalties and flags for unavailable measurements. | Zero and unavailable measurements remain distinguishable. |
| `summarise_dashboard_usage(events, reporting_period)` · [Usage flat](../usage/flat_usage.Rmd) | Distinct session and action counts by project, view and period. | Repeated event IDs do not inflate counts. |

Shiny owns authentication, filters, query writes, download requests, caching
and usage collection. JavaScript supplies browser measurements. The package
validates or summarises those inputs and returns results the app can use.

## 4. Proposed laboratory functions

Register these together in `dev/laboratory/flat_laboratory.Rmd` when starting
laboratory work. Reuse the existing completeness calculation when its
expected-versus-observed contract fits.

| Proposed function | Intended output | First check |
| --- | --- | --- |
| `summarise_lab_volume()` | Distinct specimen counts by site, specimen type and week-start date. Include reporting coverage and the denominator for any weekly average. | Weeks with the same number in different years stay separate. |
| `build_lab_worklist()` | One row per configured outstanding specimen, test or storage issue, with a reason and as-of date. | A pending result, missing required value and inapplicable field produce distinct outcomes. |
| `summarise_lab_results()` | Counts and rates for configured result categories, with explicit numerator, denominator and counting unit. | Multiple isolates or repeat results from one specimen do not inflate a specimen-level denominator. |

## Extracting reusable code from the legacy Shiny app

The source files are `shinyApp/functions.R` and `shinyApp/global.R`. Package
functions take explicit inputs and can run in a batch job or unit test.
Shiny supplies the authorised project, reads reactive inputs and handles
users' actions.

The local dashboard implementation plan records the full function inventory
and acceptance checks for CHAIN, NeoBAC and PBSAM workflows.

| Legacy function | Implemented flat and entry point | Migration check |
| --- | --- | --- |
| `prepare_rules()`, `is_active_status()` | [Legacy rules](../metadata/flat_legacy_rules.Rmd), `prepare_legacy_rules()` | Compare active status values, retained rule IDs and presentation order. Use the resolved `process_rule_id` for each presentation. Repeated displayed names must have matching calculation and input settings. |
| `date_range_filter()` and the date selection in `apply_data_inputs()` | [Rule inputs](../rules/flat_rule_inputs.Rmd), `filter_rule_dates()` | Check both endpoints, the study's local midnight for timestamps, missing dates and row identity. |
| `query_table_settings()` | [Query settings](../quality/flat_query_settings.Rmd), `parse_legacy_query_settings()` | Check the configured record key and optional variable on a synthetic query. |
| `load_data_queries()` | [Query repository](../repositories/flat_query_repository.Rmd), `read_legacy_query_statuses()` | Confirm `ID` and `Form Code` together identify a saved status. Distinguish an empty snapshot from an unavailable one. |
| `db_table()`, `db_quote_table()`, `lookup_join()`, `load_project_metadata()`, `load_rules_from_mysql()`, `load_rules_snapshot()` | [Rule repository](../repositories/flat_rule_repository.Rmd), `read_legacy_project()`, `read_legacy_rules()` and `read_legacy_rules_snapshot()` | Keep database connections in the caller. Check project isolation, both presentation schemas and offline snapshot parity. |
| `load_query_resolution_integration()`, `load_bluescrum_task_statuses()` | [Query repository](../repositories/flat_query_repository.Rmd), `read_query_resolution_integration()` and `read_bluescrum_task_statuses()` | Compare provider selection and status codes. Verify study scope and distinguish a failed lookup from a successful empty result. |

| Legacy functions or responsibility | Destination when extracting the next slice |
| --- | --- |
| `data_process_fn()`, the rest of `apply_data_inputs()`, and `is_custom_code_enabled()` | [Rule engine](../rules/flat_rule_engine.Rmd). Compile ordinary fields and filter values into typed rules. Port and test missingness, comparisons, field selection and summaries one handler at a time. Migrate approved custom calculations to named handlers. |
| `prepare_query_table_data()`, `align_query_cache_for_merge()`, `query_cache_display_column()` | [Data quality](../quality/flat_data_quality.Rmd) owns the read-only join in `prepare_query_table()`. Match links and statuses by explicit keys. Use legacy display coercion only where migration fixtures show it is needed. |
| `ensure_shared_file_permissions()`, `save_shared_rds()`, `read_shared_rds()`, `resolve_query_data_file()` | Legacy storage and migration. Read old snapshots through a scoped importer. Use transactional storage for live link writes. |
| `visualization_value()`, `visualization_result_type()`, `visualization_error()`, `is_visualization_error()` | Reuse package result contracts and typed conditions. Include the failure stage and stable rule or component ID at the boundary that owns them. |
| `pdf_safe_filename()`, `dashboard_pdf_plain_text()`, `dashboard_pdf_chunk_label()`, `dashboard_pdf_missing_requirements()`, `assert_dashboard_pdf_requirements()`, `dashboard_pdf_context_from_rule()`, `dashboard_pdf_sort_rules()`, `collect_tab_pdf_items()` | [Reports](../reporting/flat_reports.Rmd). Build the report in presentation order from the same authorised snapshot and evaluated results as the screen. Check the PDF toolchain when rendering. |
| `dashboard_pdf_normalize_table()`, `dashboard_pdf_render_*`, `write_dashboard_pdf_rmd()`, `render_tab_pdf()` | [Reports](../reporting/flat_reports.Rmd). Render a supplied report to a caller-supplied path and verify the output on synthetic data. |

Keep these functions in the app during migration.

- Startup and connection ownership include `load_dotenv()`,
  `ensure_packages()`, `%||%`, `parse_mysql_dsn()`, `db_connect()`,
  `bluescrum_db_connect()`, `default_query_resolution_integration()` and
  `is_bluescrum_query_resolution()`.
- Session logging and feedback include `is_dashboard_truthy()`,
  `dashboard_debug_errors_enabled()`, `format_call_stack()`,
  `log_visualization_error()`, `capture_visualization()` and
  `visualization_error_hints()`. Use the safe messages described below.
- Presentation and downloads include `empty_plot()`, `table_function()`,
  `visualization_error_ui()`, `plot_visualization_error()`,
  `render_visualization_plot()`, `render_visualization_grob()`,
  `render_visualization_datatable()`, `dataModal()`, `csv_download_filename()`,
  `dataframe_download_table()` and `make_output()`.
- `run_custom_process_code()` is a legacy app compatibility path. Inventory
  active callers and test each approved calculation before replacing it.

Before switching an app caller, compare the old and new outputs with one
authorised synthetic project. Check IDs, order, empty selections and errors.
Verify that the screen and downloads use the same evaluated results.

## Handling failures in the live Shiny app

Package functions return their documented result on success and signal a
specific R error on failure. Test expected input errors by class.
`compile_dashboard()` and `validate_study_events()` signal
`chain_metadata_error`. `normalise_dashboard_filters()` signals
`chain_filter_error` with a `field` so Shiny can explain which input to fix.

Catch package errors inside each rule evaluation, including inside the
callback when evaluating several rules with `lapply()`. Keep the working
results and display a message on the cards that depend on the failed rule.
Apply the same boundary to independently loaded query tables and downloads.
Use `shiny::validate()` for a visible message and `shiny::req()` for inputs
that are still initialising. Let Shiny's own validation and cancellation
conditions propagate. [Shiny validation](https://shiny.posit.co/r/reference/shiny/latest/validate.html) · [Shiny required values](https://shiny.posit.co/r/reference/shiny/latest/req.html)

| State | Example feedback |
| --- | --- |
| Invalid dates | Choose an end date on or after the start date. |
| Successful selection with no rows | No visits match these filters. |
| Failed calculation | Follow-up visits could not be loaded. Try again. Quote reference CHAIN-1042 if you contact support. |
| Background calculation running | Loading follow-up visits. |

Enable `options(shiny.sanitize.errors = TRUE)` in production. Choose public
messages from known conditions and log a support reference, stage, rule ID,
and redacted diagnostic on the server. Keep participant values, credentials,
paths and raw error messages out of the browser. Cache successful evaluations
within their authorised scope and let retry run a failed calculation again.
When an export depends on a failed result, report that failure before issuing
the file. [Shiny error sanitisation](https://shiny.posit.co/r/articles/improve/sanitize-errors/)

Validate configuration before deployment. At runtime, present a clear
unavailable state for a project whose configuration cannot load. Run slow
work outside the Shiny process with `ExtendedTask` and a background worker.
Pass the selected project and filters as a snapshot so the completed result
can be matched to the request that started it. [Shiny non-blocking operations](https://shiny.posit.co/r/articles/improve/nonblocking/)

Use a synthetic test backend that fails one operation. Check that the user
sees the safe message, other cards stay visible, no failed result is cached
or downloaded, and the affected card recovers after a successful retry.
Exercise a successful zero-row result separately. For a slow operation,
verify that another control still responds while the work is in progress.

## How to deliver one function

1. Choose the owning flat and state its keys, missing-data policy and return
   shape. Derive the expected result from a small synthetic fixture.
2. Replace the unfinished-behaviour test with the contract test. Implement
   the function and add its runnable example.
3. Regenerate with Fusen and run the focused tests. For integrated changes,
   run the full package check and verify the actual Shiny caller or report.
   Record what ran and any remaining gap.

Start with metadata and filters, then the follow-up worklist and read-only
query path. Add reports once those outputs are stable. Use the
[Fusen workflow](fusen-workflow.md) for commands and the
[Karpathy-inspired guide](karpathy-project-instructions.md) for baseline and
acceptance evidence.
