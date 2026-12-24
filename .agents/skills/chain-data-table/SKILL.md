---
name: chain-data-table
description: Use data.table in R to implement, explain or review CHAIN study filters, joins, reshaping, grouped indicators, worklists and Shiny table calculations. Use when checking duplicate records, missing values, denominators, by-reference changes or slow table operations.
---

# Work with study tables in CHAIN

Read [the repository rules](../../../AGENTS.md) and the
[R style and comment guide](../../../dev/guidances/project.md#mandatory-r-style-and-comments).
Use the installed version of data.table. Check the package DESCRIPTION
and local help before using a new feature. The website can show a newer
development version.

## Start with the result

State the question, one row's meaning, full key, permitted sites, date
field and period. Give a small hand count. Decide which records survive
an operation before choosing the syntax. Trace one record to the next
report or query. Keep the user's scope, including review-only requests.

| Project | Where to work and what to check |
| --- | --- |
| chainDataPrep | Find the owning flat in `dev/config_fusen.yaml`. Reuse existing key, dictionary, query and release helpers. Keep study decisions visible in self-contained notebooks. Check saved keys and types. |
| chainDashboard | Find the owning flat. Check the rule, dataset, grouping, date and filter fields. Preserve public IDs and output order. Compare restricted indicators with independent counts. |
| chainShiny (ProposedShiny) | Trace study settings and rules through the shared card calculation to the screen and CSV. Keep shared releases immutable across users. Check a second site selection after the first. |

Regenerate affected package files from the flat. Use the package's
existing imports and namespace conventions. Inspect the diff for changes
to public types, keys, ordering or documentation.

## Choose the operation

- Use `DT[i, j, by]` in named steps. Filter on authorised sites and
  the correct study date before aggregating. Retain fields needed by
  later filters. Count rows with `.N`, distinct keys with `uniqueN()`
  and stored counts with `sum()`. Exclude stored total rows before pooling.
- For column names supplied as text, validate names before selecting
  with `.SDcols` or `..cols`. Use the documented `env` argument for
  supported expressions. Keep user input out of parsed R code.
- Use `copy()` before `:=`, `setDT()`, `setorder()`, `setkey()` or other
  by-reference changes to shared data. An assignment alone can leave
  two names pointing to the same table. Test that the input stays intact.
- For `x[i, on = ...]`, unmatched rows of `i` remain by default.
  Use `nomatch = NULL` for matches only and `x[!i, on = ...]` for
  rows of x without a match. State the expected relationship. Check
  full keys on both sides first. Missing keys can match one another.
  Keep incomplete keys for review. Investigate extra matches before
  accepting a many-to-many join. Check which table supplies each column.
- For `melt()`, declare identifiers, measures, units and repeat numbers.
  Before `dcast()`, check that each output cell has one value or specify
  the intended aggregation. Verify blanks, types and keys after reshaping.
- Separate an absent form, an applicable blank, an invalid code and an
  unresolved condition. Check the saved dictionary and study schedule.
  Require every requested exception key before suppressing a query.
- For proportions, start with eligible records. Preserve sites with no
  events. Use zero only for a complete source. Keep unavailable sources
  and undefined denominators distinct. Pool counts over disjoint groups.
- For slow operations, measure the actual caller and row counts first.
  Compare a smaller column selection, index or grouped calculation on
  identical inputs. Check equivalence, timing and memory before adoption.

## Worked check with fictional records

Two sites use admission ID 01. Site A has two specimens for one
admission. Count admissions with a specimen and list the missing ones.
Assume a complete register and valid keys in this example.

```r
library(data.table)

# Keep site with the admission ID because each site assigns its own IDs.
admissions <- data.table(
  site = c("A", "A", "B"),
  admission_id = c("01", "02", "01")
)

specimens <- data.table(
  site = c("A", "A"),
  admission_id = c("01", "01"),
  specimen_id = c("S1", "S2")
)

# Count an admission once even when the laboratory received two specimens.
received <- unique(specimens[, .(site, admission_id)])
received[, has_specimen := TRUE]

# Keep every admission so site B contributes to the denominator.
linked <- received[admissions, on = .(site, admission_id)]
linked[is.na(has_specimen), has_specimen := FALSE]

# Keep one row per site for the report and one per missing case for review.
by_site <- linked[
  ,
  .(
    eligible = .N,
    with_specimen = sum(has_specimen)
  ),
  by = site
]

missing_receipts <- admissions[!received, on = .(site, admission_id)]

stopifnot(
  nrow(linked) == 3L,
  by_site[site == "A", with_specimen] == 1L,
  by_site[site == "B", with_specimen] == 0L,
  identical(missing_receipts$site, c("A", "B")),
  identical(missing_receipts$admission_id, c("02", "01"))
)
```

The pooled result is one of three admissions. Counting joined specimen
rows would inflate the numerator. Restricting to B gives zero of one.

## Verify the change

Check one normal case and the boundary that could change the result.
Compare row identities, types, order and counts with the hand calculation.
For shared changes, check both pilots. Run the narrowest relevant test,
then the affected entry point. Report commands, results and gaps.
Apply the mandatory Roxygen and intuitive comment checks to changed R.

## Official data.table references

- [Documentation and vignettes](https://rdatatable.gitlab.io/data.table/)
- [Joins](https://rdatatable.gitlab.io/data.table/articles/datatable-joins.html)
- [Reference semantics](https://rdatatable.gitlab.io/data.table/articles/datatable-reference-semantics.html)
- [Using `.SD` and `.SDcols` for grouped calculations](https://rdatatable.gitlab.io/data.table/articles/datatable-sd-usage.html)
- Programming with column names and expressions
  ([CRAN](https://cran.r-project.org/web/packages/data.table/vignettes/datatable-programming.html)
  or [GitLab](https://rdatatable.gitlab.io/data.table/articles/datatable-programming.html))
- [Reshaping](https://rdatatable.gitlab.io/data.table/articles/datatable-reshape.html)
- [Package imports](https://rdatatable.gitlab.io/data.table/articles/datatable-importing.html)
