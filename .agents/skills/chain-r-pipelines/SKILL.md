---
name: chain-r-pipelines
description: Prefer native R pipes when writing or editing Quarto and R Markdown analysis or data-management workflows, and when writing R package functions, if the calls form a clear sequence and support the pipe.
---

# Use native R pipes in CHAIN

Prefer `|>` for related calls that pass a result to the next call. Keep
the existing package APIs and use `data.table` for study tables.

## Write and check a pipeline

1. Check the argument that receives the previous result. The native pipe
   supplies this result as the first argument by default.
2. Put one call on each line. Keep `|>` at the end of the preceding line.
   Indent continuation calls by two spaces. Name the other arguments
   when the names explain their purpose.
3. Assign a result at each point where a reader needs to check keys, row
   counts, exclusions or site scope. Keep independent inputs, joins with
   complex conditions, and file writes in distinct steps when that makes
   the workflow clearer.
4. Copy shared tables before a by-reference operation. A pipe does not
   copy its input. Preserve the returned type, keys, order, missing
   values and side effects. Compare an ordinary case and a relevant edge
   case with independent expectations.

## Quarto and R Markdown

Keep each chunk focused on one result. Use a short pipeline when all calls
serve that result. Keep chunk labels, options and useful printed checks.
Put an intuitive comment above each meaningful stage.

This dashboard builder example uses the supplied API. Check the installed
exports and signatures before using it in a notebook. Build the input
draft from its source before you rerun the chunk.

```r
# Keep the treatment summary and its follow-up worklist in one draft.
draft <- draft |>
  chainDashboard::add_table_rule(
    section = "Clinical Reports|Treatment",
    view_id = "admission_treatment",
    card_id = "antibiotic_usage_card",
    card_title = "Admission antibiotics",
    dataset = "admission_drug_summary"
  ) |>
  chainDashboard::add_worklist_rule(
    section = "Clinical Queries|Treatment",
    view_id = "treatment_queries",
    card_id = "treatment_form_worklist_card",
    card_title = "Selected drug without treatment day",
    dataset = "treatment_form_worklist"
  )
```

## R package functions

Check the package's minimum supported R version. Base `|>` requires
R 4.1 or later. Keep compatible direct calls in packages that support an
older version. If the previous result belongs in a different argument,
use a named intermediate result and a direct call unless a supported
pipe form is clearer.

Keep public arguments, return values and imports stable. Put Roxygen
immediately above each function, including helpers. For Fusen packages,
change the owning flat and regenerate the package files.

```r
#' Prepare field names from a study dictionary
#'
#' Remove surrounding spaces before checking distinct field names.
#'
#' @param fields A character vector of field names.
#' @return A character vector in first-occurrence order.
#' @noRd
prepare_field_names <- function(fields) {
  # Compare field names after trimming spaces from the dictionary.
  fields |>
    trimws() |>
    unique()
}
```
