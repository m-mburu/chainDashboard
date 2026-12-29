---
name: r-tidyverse-style
description: "Write or review readable CHAIN R code in packages, scripts, Shiny, tests and notebooks. Apply the shared rules for intent, layout, helper documentation and verifiable results."
metadata:
  upstream: https://github.com/posit-dev/skills/tree/2cacc6651c71834cdfa2055be63642c743669c2a/r-lib/r-tidyverse-style
---

# Write R for the next CHAIN researcher

A researcher should be able to explain the reasoning without the original
developer or an LLM. Start with the study question, one input and its caller.
What does one row mean? Which decision changes the result? Who uses it next?

Use this standard for new and changed R in all CHAIN projects, including
future packages such as chainStats, examples, templates and notebook chunks.
Read the [project guide](../../../dev/guidances/project.md) for study rules.
In Fusen packages, find the owning flat in `dev/config_fusen.yaml` first.

The maintained copy is `chainShiny/.agents/skills/r-tidyverse-style/SKILL.md`.
Keep the tracked copies identical. Put local rules in the project guide.

## Make the reasoning visible

- Give each function one job. Keep related steps together. Name intermediate
  results where a reader can inspect a selection, link or calculation.
  Use `eligible_participants` or `validated_specimens` only after that check.
- Use descriptive `snake_case`. Reserve short names for clear mathematical
  notation or a small local expression. Preserve public names and source IDs.
- Pass dependencies explicitly. Keep a helper local when only its
  enclosing function needs it. Share it when callers need the same behaviour.
  Avoid pass-through wrappers, global state and deeply nested branches.
- Keep extraction, preparation, analysis and presentation distinct. Use
  self-contained notebooks with named chunks and inspectable results.
  Put the research question and longer reasoning in notebook prose.

## Document the decision

For public and reusable functions, put Roxygen2 directly above the definition.
Give a short title and explain the purpose in the workflow. Document each
argument, including `...`, with `@param`. Use `@return` for the result's type,
shape and meaning. Describe relevant keys, units, assumptions, empty results,
failures and side effects. Add examples when they clarify a choice.

For a small internal or nested helper, prefer a short local comment about
its purpose or failure behaviour. Use formal documentation when callers
depend on a reusable contract or package tooling requires it. Preserve
existing help, exports and generation directives.

Above each non-obvious stage, explain the study rule and its consequence
in plain British English. State which records survive a join, why a visit
is due or how unknown answers affect the denominator. Skip syntax narration.
Check the rationale against a source. Flag an unknown reason instead of
inventing one. Use the [documentation checks](../chain-r-documentation/SKILL.md)
for comments and generated help.

## Layout

- Use two spaces, one statement per line and at most 80 characters per line.
  Use `<-`, double quotes, `TRUE` and `FALSE`. Space operators and commas.
- Name arguments where their roles matter. Open braces on the statement
  line. Align closing braces with the statement. Separate logical stages
  with blank lines.
- Load packages explicitly. Qualify calls when ownership is unclear.
  Use `here()` or `file.path()` for project paths.
- Prefer [data.table](../chain-data-table/SKILL.md). Copy shared tables
  before changing them by reference. Keep filters, grouping, order and
  missing-value rules visible. Preserve clear existing pipelines.

### Wrap long R lines

Keep short expressions on one line. Break a long line at a meaningful
boundary, even when the whole expression just fits within 80 characters.

- Keep the first parameter beside `function(`. Align the others below it.
- In a call, keep the first argument beside `(` when it fits. Break after
  a comma. Align each continuation under the first argument of that call.
  Apply the same rule inside nested calls. Close the call on the last
  argument line.
- Break long conditions after `||`, `&&`, `|` or `&`. Align the next test
  under the first test. Preserve the original operator and parentheses.
- If a nested expression leaves too little space, name the intermediate
  result. For a block or a long first argument, start the arguments on
  the next line and indent them by two spaces.

These excerpts from `validate_research_extract()` show the alignment.

```r
# Require an explicit field list before checking the export.
if (!is.character(permitted_fields) ||
    length(permitted_fields) == 0L) {
  stop("Supply permitted_fields as a non-empty character vector.",
       call. = FALSE)
}

# Identify columns outside the keys and permitted fields.
extra_fields <- setdiff(cols,
                        unique(c(key_cols,
                                 permitted_fields)))

# Flag missing dates and records outside the approved period.
out_of_range <- which(is.na(dvals) |
                      dvals < date_range[1L] |
                      dvals > date_range[2L])
```

## Isolate a card failure

Use a validated rule and authorised inputs. Keep access checks outside
this handler. Preserve the rule ID and a safe failure message. Keep raw
errors and participant values out of error messages and logs.
Stop a dependent calculation if a required source fails.

```r
#' Calculate one dashboard card for the selected records
#'
#' Keep other cards available if this lookup or calculation fails.
#'
#' @param rule A validated dashboard rule with a stable ID.
#' @param data Authorised records or a lookup function that accepts the rule.
#' @param filters The user's current dashboard selections.
#' @return A chain_rule_result with the value or a failure for this card.
package_evaluate_rule <- function(rule,
                                  data,
                                  filters) {
  # Identify the affected card without exposing the lookup error.
  report_card_failure <- function(error) {
    chainDashboard::failed_result(
      rule_id = as.character(rule[["id"]]),
      message = "This result could not be calculated."
    )
  }

  tryCatch(
    {
      # Fetch only this rule's records when the caller defers the lookup.
      if (is.function(data)) {
        data <- data(rule)
      }

      # Apply the current selection each time the user changes a filter.
      chainDashboard::evaluate_rule(
        rule = rule,
        data = data,
        filters = filters
      )
    },
    error = report_card_failure
  )
}
```

## Count children separately from registrations

```r
#' Count registered children and repeat cultures at each site
#'
#' Use one row per eligible registration after checking registration keys.
#'
#' @param registrations A data.table with text site_code and child_id fields.
#' @return One row per observed site with child and repeat counts. An empty
#'   input gives no rows. Invalid input or incomplete keys stop the count.
summarise_culture_registrations <- function(registrations) {
  # Require a study table so grouping cannot use data.frame indexing.
  if (!data.table::is.data.table(registrations)) {
    stop("Supply registrations as a data.table.")
  }

  # An incomplete key can combine unrelated children in the same count.
  for (field in c("site_code", "child_id")) {
    identifiers <- registrations[[field]]

    if (!is.character(identifiers) || anyNA(identifiers) ||
        any(trimws(identifiers) == "")) {
      stop("Check the registration field ", field, ".")
    }
  }

  # A child ID can recur at another site. Count later registrations
  # separately so they cannot increase the number of children.
  registrations[
    ,
    {
      children <- data.table::uniqueN(child_id)
      .(
        registered_children = children,
        repeat_registrations = .N - children
      )
    },
    by = site_code
  ]
}
```

## Check the result

Check execution and scientific meaning separately. Compare one ordinary case
and one boundary or failure case with independent expectations. Two records
for child 01 at A and one for 01 at B give one child at each site and one
repeat at A. A failed lookup must leave a second card usable.

For style-only edits, compare parsed expressions when applicable and verify
unchanged keys, types, order, exclusions, warnings and results. In reviews,
report existing violations in scope with the location, effect and smallest
correction. Keep reviews read-only. Avoid unrelated cleanup and new style
dependencies. Use the [Posit guide](posit/guide.md) for compatible details.
