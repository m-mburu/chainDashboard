# R code and comments

## Structure and naming

Use descriptive `snake_case` for variables, arguments and functions we define.
Keep names required by external APIs. Use two spaces, `<-` for assignment and
`=` for named arguments. Use one statement per line and aim for 80 characters.
Separate meaningful stages with blank lines.

Build substantial vectors, lists, tables, callbacks and expressions in named
objects before passing them into a function. Use a name that explains the
object's purpose. Keep short arguments inline. Use a named function for a
callback with substantial logic. [Google Python Style Guide, readable expressions](https://google.github.io/styleguide/pyguide.html#27-comprehensions--generator-expressions) · [Google R Style Guide, formatting](https://web.stanford.edu/class/cs109l/unrestricted/resources/google-style.html)

```r
selected_sites <- c("site_a", "site_b")
reporting_dates <- as.Date(c("2026-11-01", "2026-11-30"))

dashboard_filters <- normalise_dashboard_filters(
  site_ids = selected_sites,
  date_range = reporting_dates
)
```

## Choosing between a for loop and the apply family

Start by asking what one iteration produces and how the next step uses it.
The metadata compiler takes views such as follow-up and overview. Each view
can be compiled independently, and the caller needs a list of all the views
in configuration order.

| What one iteration does | Use | What to check |
| --- | --- | --- |
| Returns an independent result for each input, such as one compiled view. | `lapply()` | Keep input order and names. Combine nested results in a separate step if the caller needs a flat list. |
| Returns a value with a known type and length, such as one character ID. | `vapply()` | Declare the result with `FUN.VALUE`. Confirm that empty input returns the expected type. |
| Validates and raises an error, carries state forward, writes data, or needs `break` or `next`. | `for` | Make the order, state changes and exit conditions visible. Use `seq_along()` for positional loops, including on empty inputs. |

Use `data.table` grouping or a vectorised operation for a calculation across
whole rows or columns when it expresses the job directly. Use `apply()` for
matrix margins. Use an explicit result type when downstream code depends
on shape, since `sapply()` simplifies results according to the input.

Before changing an existing loop, compare a small valid example and the
relevant empty and invalid cases. Check output names, order and type, the
first error reported, and any input mutation or other side effects. Comment
on the consequence that matters to the caller, such as keeping component
IDs independent of their view names. Measure performance if speed motivates
the change. [Metadata compiler](../metadata/flat_dashboard_spec.Rmd)

## Data operations and ownership

Use `data.table` by default for filtering, joins, reshaping and grouping.
Prefer direct predicates in `i` and `.N` or `sum()` in `j` with `by`. Use
base `Reduce()` for a variable number of conditions or missingness checks.
Define missing-value handling and preserve the expected order, keys and
types. Explain any use of a different representation when it preserves
class-specific behaviour or materially simplifies the calculation.

Validate columns, identifiers and join cardinality at the input boundary.
Use `setDT()`, `:=` and other by-reference operations on data the function
owns. Treat caller input and cached tables as read-only. Copy the needed
working set before mutating it. Avoid whole-table conversions in repeated
rules. Profile the normal dashboard path before adding native code.
[data.table reference semantics](https://rdatatable.gitlab.io/data.table/articles/datatable-reference-semantics.html) · [data.table grouped optimisation](https://rdatatable.gitlab.io/data.table/reference/datatable-optimize.html) · [R Core profiling guidance](https://cran.r-project.org/doc/manuals/r-release/R-exts.html#Tidying-and-profiling-R-code)

## Function contracts and comments

Put helpers shared by several top-level functions in a shared section at
the start of the owning flat file, before the functions that call them.
If all uses belong to one function, define the helper inside the smallest
function that contains those uses, before its main steps. This also applies
to callbacks and helpers called several times within the same function.

Place a Roxygen block immediately above each top-level function in its flat
source. Give the purpose, each argument, return value and consequential
errors. State the unit of analysis, keys, order, dates, missingness, side
effects and ownership where they matter. Generate an Rd help page for every
important function, including internal functions whose contracts callers rely
on.
Reserve `@noRd` for small internal helpers whose source documentation is
sufficient. Document local helpers with ordinary comments above their
definitions, since Roxygen may attach indented documentation tags to the
parent help page. Export functions that have an agreed contract and a caller.

Give expected input errors a stable condition class where Shiny or another
caller needs to handle them. Document the class and any fields in Roxygen.
Test the class and the location or value that identifies the problem.

Use comments immediately above non-obvious decisions. Explain why a window
boundary is inclusive, why an unknown status remains visible, or why an
export uses a snapshot. Ordinary operations can stand on their names.
Attribute a published method to its source, describe study rules as approved
configuration and describe safeguards as application behaviour. Preserve
input state and report denominators explicitly. [Roxygen2 function documentation](https://roxygen2.r-lib.org/articles/rd.html) · [MIT 6.005 specifications](https://ocw.mit.edu/ans7870/6/6.005/s16/classes/07-designing-specs/)

### Write comments from the reader's point of view

Start the function description with the whole job: which dashboard question
it answers, what one input row represents, what it returns, and which view or
export uses the result. Then trace one fictional record through the main
stages. At each consequential step, ask what happens to that record and how
the next step uses it. Check the explanation against the code, its caller and
the input shape before writing it as a fact.

Put a short comment directly above each meaningful stage. Begin with the
study action, such as "Keep", "Match", "Count" or "Classify". Explain the
rule or assumption, then the effect on a worklist, count or display. Name
the fields that make a match safe, the unit being counted, the denominator
of a rate, and the treatment of missing or unknown values where these
change the meaning. Explain a check by saying which misleading result or
failure it prevents. One comment can cover several related lines; do not
translate every R expression into English.

For example, a scheduled visit recorded on 1 May should still be outstanding
in a worklist dated 30 April. The comment in
[the visit worklist flat](../events/flat_visit_worklists.Rmd) explains that
reporting rule and when the visit becomes completed:

```r
# Count a visit as completed only if it was recorded on or before the
# reporting date. A visit recorded on 1 May is not counted on 30 April and
# only becomes "Completed late" once the reporting date reaches 1 May.
observed <- is.finite(visits$actual_date) & visits$actual_date <= as_of
```

For a summary, make the change in unit explicit: the worklist has one row
per visit instance, while the summary has one row per site and event. A
participant with several expected events contributes several visit counts;
an unknown eligibility stays out of `expected_visits` but remains visible in
`unknown_status`. These facts let a data manager interpret the displayed
counts without having to reconstruct the grouping code.

## Complete function example

`weighted_midrank()` in `recursive_partitioning_paper/RDC_l_index_analysis.Rmd`
explains where the ranks are used, why tied observations share a midpoint and
which order the caller receives. The dashboard example below follows the same
pattern. It reports completion among expected visits with known outcomes and
shows how many visits have an unknown outcome at each site.

```r
#' Summarise visit completion by site
#'
#' Prepare counts and a completion proportion for display. The caller supplies
#' one row per expected visit instance in the reporting period and resolves
#' eligibility and visit identity before calling this function.
#'
#' @param visits A data.table with a non-blank character `site_id` and a logical
#'   `completed` column. Use `TRUE` for completed visits, `FALSE` for known
#'   incomplete visits and `NA` for visits whose completion is unknown.
#' @param required_columns A character vector of column names that must be
#'   present in `visits`. The default is `c("site_id", "completed")`.
#' @return A data.table with one row per site, ordered by `site_id`. It contains
#'   expected, assessed, completed and unknown visit counts. `completion_rate`
#'   is completed visits divided by assessed visits, on the 0 to 1 scale. It
#'   is `NA_real_` when a site has no assessed visits. Empty input with the
#'   required columns returns a zero-row summary. The result is a new table.
#' @details Raises an error for a wrong input type, missing required columns,
#'   missing or blank site IDs, or a non-logical completion column.
summarise_visit_completion_by_site <- function(visits, required_columns = c("site_id", "completed")) {
  if (!data.table::is.data.table(visits)) {
    stop("`visits` must be a data.table.", call. = FALSE)
  }


  missing_columns <- setdiff(required_columns, names(visits))

  if (length(missing_columns) > 0L) {
    stop(
      "`visits` is missing required columns: ",
      paste(missing_columns, collapse = ", "),
      call. = FALSE
    )
  }

  # Each visit needs a site so its counts can be attributed to that site.
  site_ids <- visits$site_id
  if (!is.character(site_ids) || anyNA(site_ids) ||
    any(!nzchar(trimws(site_ids)))) {
    stop("`site_id` must contain non-blank character IDs.", call. = FALSE)
  }

  if (!is.logical(visits$completed)) {
    stop("`completed` must be a logical column.", call. = FALSE)
  }

  # Keep unknown outcomes in the expected count so the dashboard can show
  # how much of the reporting population contributes to each site's rate.
  site_summary <- visits[
    ,
    .(
      expected_visits = .N,
      assessed_visits = sum(!is.na(completed)),
      completed_visits = sum(completed, na.rm = TRUE),
      unknown_visits = sum(is.na(completed))
    ),
    by = site_id
  ]

  # A site with no known outcomes has no denominator for a completion rate.
  site_summary[, completion_rate := NA_real_]
  site_summary[
    assessed_visits > 0L,
    completion_rate := completed_visits / assessed_visits
  ]
  data.table::setorder(site_summary, site_id)

  site_summary
}

example_visits <- data.table::data.table(
  site_id = c("site_b", "site_a", "site_a", "site_a"),
  completed = c(NA, TRUE, FALSE, NA)
)

summarise_visit_completion_by_site(example_visits)
```

Site A has one completed visit among two assessed visits, giving a completion
rate of 0.5. One further visit has an unknown outcome. Site B has one expected
visit and zero assessed visits, so its completion rate is `NA`.
