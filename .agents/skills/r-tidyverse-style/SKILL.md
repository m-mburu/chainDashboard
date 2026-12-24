---
name: r-tidyverse-style
description: "Review or format R code, notebooks and Fusen flats for CHAIN readability, naming, spacing, comments and Roxygen while preserving data.table behaviour."
metadata:
  upstream: https://github.com/posit-dev/skills/tree/2cacc6651c71834cdfa2055be63642c743669c2a/r-lib/r-tidyverse-style
---

# r tidyverse style for CHAIN

Follow [the project guide](../../../dev/guidances/project.md).

Start with the [mandatory R rules](../../../dev/guidances/project.md#mandatory-r-style-and-comments).
Apply the Posit advice only where it agrees with those rules. For reviews,
report findings without edits. For cleanup, preserve the analytical result.

1. Identify the authored file and one caller. In a Fusen package find the
   flat in `dev/config_fusen.yaml`. For notebooks keep one operation per
   chunk and an inspectable result. Keep study functions self-contained.
2. Use two spaces, 80 characters including comments, `<-`, double quotes,
   `TRUE` and `FALSE`. Use descriptive snake_case. Keep the first parameter
   after `function(` and align the others. Split long calls and summaries
   by argument. Separate analytical stages with blank lines.
3. Keep data.table as the default. Use [CHAIN data.table](../chain-data-table/SKILL.md)
   for keys, scopes and reference semantics. Preserve grouping, ordering,
   missing values, types and mutation behaviour. Avoid automatic conversions
   to pipes or a different manipulation library.
4. Apply [R documentation](../chain-r-documentation/SKILL.md) to each
   function and meaningful stage. Preserve Roxygen, chunk labels and
   comments that explain the study rule.
5. Compare the diff and the same synthetic result before and after.
   For formatting alone compare parsed expressions without source locations.
   Check Roxygen output separately. Flag semantic changes for separate review.

Consult the [Posit guide](posit/guide.md) for the relevant operation.
Resolve its resource paths under `posit/`. Use project rules for style,
scope and permissions. Keep external actions within the user request.
