---
name: chain-r-documentation
description: "Write or review Roxygen and intuitive study comments in R scripts, packages, Shiny, Fusen, R Markdown and Quarto."
---

# Check R documentation against the study workflow

Use the [CHAIN R standard](../r-tidyverse-style/SKILL.md#document-the-decision)
to choose Roxygen2 or a short local comment.
Follow the [project guide](../../../dev/guidances/project.md) for local checks.

1. Trace one representative record from input to caller. Check the full
   key, exclusions, visit window, unknowns and denominator where relevant.
2. Check formal documentation against the signature and actual result.
   Verify public examples, exports and generated help. Use `@noRd` for
   internal package functions that do not need a help page.
3. Read each stage from the data manager's perspective. Correct an
   explanation that promises more than the calculation delivers.
4. For comments-only changes compare parsed R expressions, chunk order,
   headers and options. In Fusen, regenerate from the owning flat and
   inspect the help and generated diff. Report unintended changes.

[roxygen2 function documentation](https://roxygen2.r-lib.org/articles/rd.html)
