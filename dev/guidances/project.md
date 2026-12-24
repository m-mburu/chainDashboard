# Coding guide for chainDashboard

## chainDashboard

Use the [Fusen manifest](../config_fusen.yaml) to find the owning flat.
Regenerate the affected functions, help, exports, examples and tests.
Check generated starters when a public rule or setting changes.

Trace each rule from its prepared table through the site and date filters
to its result. Check the actual caller in chainShiny for current studies
and the legacy caller for older contracts. Preserve card IDs, column order,
labels and the declared row unit. Filter before grouping. Check that a
stored total cannot enter the sum twice. Compare restricted results and
exports against a hand tally. Keep browser behaviour in chainShiny.
Use the [existing package guides](../../AGENTS.md) for the detailed workflow.

## Before editing

Read the applicable local instructions, implementation plan and task entry.
Record the expected result and how to check it. Inspect the caller, current
output, existing helpers and working changes. Preserve unrelated edits.
Apply these rules to code, tests, examples, templates and notebook chunks.
If guidance is missing or conflicts with an explicit user instruction,
report the gap or follow the user instruction and explain the difference.

## Make each step easy to inspect

- Start with the study question. Name the input, row unit, key, date,
  site scope and missing-value rule. Explain why the selection matters.
  Give the data manager a way to check the result and correct an error.
- Use descriptive `snake_case`, two spaces, `<-`, double quotes and
  `TRUE` or `FALSE`. Limit lines to 80 characters. Use one statement per line.
  Use blank lines between steps. Build complex arguments as named objects.
- Prefer `data.table`. Copy shared inputs before changing them by reference.
  Keep a simple selection visible. Give each function one job. Extract a
  helper when it prevents a repeated error, removes duplication or makes
  the caller easier to read. Check that its inputs and result are clear
  and that a study rule can change without rewriting unrelated steps.
- Split a function that selects, links, counts and saves records. Give
  each step a named result and an independent check. Avoid chains of
  wrappers that hide the study rule.
- Use the dictionary for labels, codes, required fields and supported
  conditions. Keep eligibility, keys, dates and denominators explicit.
  Preserve identifiers as text when leading zeros matter.
- Before a join, check the full key, missing values, duplicates and the
  expected relationship. Compare rows and distinct keys before and after.
  Account for unmatched records and explain each change in the count.
- Define the numerator and denominator. Distinguish rows from distinct
  records, missing data from zero, and an empty selection from a failed
  source. Verify one ordinary case and one boundary case by hand.
- Write short comments about decisions and consequences. Explain the
  analytical reasoning in notebook prose. Use plain British English and
  ASD-STE100 for technical instructions and implementation plans.

## Mandatory R style and comments

Apply these rules to every R function and meaningful stage you write or
change. When reviewing existing code, report violations in the reviewed
scope. Preserve analytical meaning and leave unrelated code alone.

### R layout

- Use two spaces per level and descriptive `snake_case` names. Use `<-`
  for assignment, `=` for named arguments, double quotes for strings and
  `TRUE` or `FALSE` for logical values. Use spaces around operators and
  after commas. Keep each line within 80 characters, including comments.
- Use one statement per line. Keep related lines together. Separate
  stages with a blank line. Keep the first parameter after `function(`.
  Align later parameters under the first. Give each important argument,
  list element or grouped calculation its own line in a long expression.
- Use `data.table` by default. Convert inputs explicitly. Use `copy()`
  before modifying a shared table by reference. Use `i` to filter, `j`
  to select or calculate and `by` to group. Use `.N` for rows and
  `uniqueN()` for distinct values. Explain exclusions before using
  `na.rm = TRUE`. Check missing keys and required fields before counting.
- Load packages explicitly. Qualify ambiguous calls. Build project paths
  with `here()` or `file.path()`. Give chunks informative names. State
  the population, units, outcome, reference group and denominator where
  relevant. Keep important warnings visible.

### Intuitive comments

Trace one representative record from input to the next report, query or
card. Write one or two sentences immediately above each meaningful stage.
Start with a direct verb such as Keep, Join, Count or Flag. Explain what
happens in study terms and why it matters. Let routine syntax speak for
itself. Use plain British English.

- For joins, name the full key, the records retained and the effect of
  a missing or repeated match. Explain when a site must be part of the key.
- For summaries, state what one row means, who contributes and how
  missing or unknown answers affect the total or denominator.
- For a visit window, limit or exception, identify the study rule or
  source. Explain the effect of a fallback on the next calculation.
- Put longer reasoning in notebook prose. Check each claim against the
  code, its caller and a representative result.

### Roxygen for every function

Put a `#'` block immediately above each function definition, including
internal helpers, nested functions and functions in scripts and notebooks.
Give a short title and a description of the purpose. Document every
argument with `@param`, including `...` when present. Use `@return` to
describe the type, shape, row unit and any special result. Document keys,
units, assumptions, missing values and side effects where they affect use.
Use `@noRd` for an internal package helper that needs no separate help
page. Preserve public exports and generated documentation.

### Example of an internal package helper

```r
#' Count missing answers and affected admissions by site
#'
#' Show how many answers need review and how many admissions they affect.
#'
#' @param cases A data.table with one row per missing answer and complete
#'   site_code and admission_id fields. Admission IDs are local to a site.
#' @return A data.table with one row per site with a case, the number of
#'   missing answers and the number of affected admissions.
#' @noRd
count_missing_answers <- function(cases) {
  # Count two missing answers on one admission as two queries. Count the
  # admission once so the site team can see how many records to open.
  cases[
    ,
    .(
      missing_answers = .N,
      affected_admissions = data.table::uniqueN(admission_id)
    ),
    by = site_code
  ]
}
```

## Completion checks

Review the full task diff against the plan and this guide. Check each
applicable item. Correct failures within scope and repeat the check.

- [ ] Check R layout, names, spacing and the 80-character limit.
- [ ] Check each changed function's Roxygen title, purpose, parameters
      and return value against its signature and actual behaviour.
- [ ] Trace one record through each changed calculation. Check that the
      comments explain the decision and its effect on the result.
- [ ] Each function and chunk has one purpose. Intermediate results have
      useful names. The study decisions are visible.
- [ ] Existing helpers, IDs, input types, callers and older data still
      work except where the agreed change requires a new result.
- [ ] Keys, joins, exclusions, missing values, empty inputs, denominators
      and site permissions agree with independent expectations.
- [ ] The normal entry point and affected tests pass on synthetic data.
      Render affected notebooks. Check generated files and examples.
- [ ] A data manager can trace the result and identify the next action.
      Distinguish an observed user exercise from a source review.
- [ ] Documentation matches the behaviour. Update the relevant tracked
      task with evidence, any remaining gap and the next check.

Report changed files, decisions, guidance checked, commands, results,
departures and outstanding checks. Mark a check inapplicable only when
it falls outside the change. Keep a task open if a required check fails
or remains unverified. Distinguish local checks, server rehearsal and
release. Keep participant records and credentials out of evidence.
