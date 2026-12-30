#' chainDashboard: Study Rules, Indicators and Reporting for CHAIN
#'
#' @description
#' Primary entry points for CHAIN data managers and dashboard authors, grouped
#' by workflow:
#'
#' - **Rule catalogues and generation**: [read_ui_rules()],
#'   [validate_ui_rules()], [chain_build_study_rules()], [add_headline_rule()],
#'   [add_table_rule()], [add_worklist_rule()], [load_prepared_rule_tables()],
#'   [compare_rule_catalogues()],
#'   [prepare_study_rules_view()], [format_study_rules_csv()].
#' - **Rule evaluation and formatting**: [evaluate_rule()],
#'   [resolve_component_result()], [format_dashboard_table()],
#'   [component_display_table()], [write_component_csv()],
#'   [rule_result()], [unavailable_result()], [failed_result()].
#' - **Monitoring and microbiology summaries**: [summarise_study_sites()],
#'   [summarise_enrolment_curve_points()], [summarise_followup_sites()],
#'   [summarise_culture_site_totals()], [summarise_organisms_by_site()],
#'   [monthly_contamination()], [summarise_contamination_monthly()],
#'   [weekly_positivity_chart()], [plot_monthly_contamination()],
#'   [summarise_antibiotic_usage()], [summarise_antibiotic_days()],
#'   [summarise_query_overview()].
#' - **Codebook variable explorers**: [dashboard_codebook_choices()],
#'   [select_codebook_variable_rows()], [select_codebook_checkbox_rows()],
#'   [attach_codebook_split_variable()], [summarise_codebook_numeric()],
#'   [summarise_codebook_categorical()], [summarise_codebook_checkbox()].
#' - **Dashboard scaffolding and launching (requires Suggests: shiny)**:
#'   [chain_initialize_dashboard()], [run_chain_dashboard()].
#'
#' @keywords internal
"_PACKAGE"
