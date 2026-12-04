# Extracted from test-dashboard_spec.R:87

# setup ------------------------------------------------------------------------
library(testthat)
test_env <- simulate_test_env(package = "chainDashboard", path = "..")
attach(test_env, warn.conflicts = FALSE)

# prequel ----------------------------------------------------------------------
follow_up_component <- list(
  id = "visits",
  type = "table",
  title = "Visits",
  rule_id = "follow_up"
)
totals_component <- list(id = "enrolled", type = "stat", title = "Enrolled")
metadata_fixture <- list(
  project_id = "study_a",
  title = "Study dashboard",
  views = list(
    list(
      id = "follow_up",
      title = "Study visits",
      csv_component = "visits",
      components = list(follow_up_component, totals_component)
    ),
    list(id = "overview", title = "Overview", components = list())
  ),
  rules = list(
    list(id = "follow_up", type = "rows", event_ids = "day_21"),
    list(id = "screening", type = "totals")
  ),
  event_definitions = data.frame(
    event_id = c("day_21", "enrolment"),
    project_id = "study_a"
  ),
  source_mappings = data.frame(
    source_system = "demo",
    arm = "main",
    source_event = "follow_up_1",
    instrument = "visit",
    event_id = "day_21"
  )
)

# test -------------------------------------------------------------------------
invalid <- metadata_fixture
invalid$views[[1L]]$components[[1L]]$type <- "hologram"
testthat::expect_error(
    compile_dashboard(invalid),
    "unsupported renderer.*hologram",
    class = "chain_metadata_error"
  )
testthat::expect_s3_class(compile_dashboard(metadata_fixture), "list")
