---
name: chain-r-documentation
description: "Write or review Roxygen and intuitive study comments in R scripts, packages, Shiny, Fusen, R Markdown and Quarto."
---

# r documentation for CHAIN

Follow [the project guide](../../../dev/guidances/project.md).

Trace one representative record from input to caller before writing.
Check the [local style](../../../dev/guidances/project.md#mandatory-r-style-and-comments).

- Put a Roxygen block immediately above every function, including local
  and nested helpers. State the question and purpose. Give each argument,
  including dots, an `@param`. Use `@return` for shape, units, key, ordering,
  special values and side effects. Use `@noRd` for internal package helpers
  that need no help page. Verify public examples and exports.
- Above each meaningful stage, use one or two sentences. Start with a
  direct verb. Explain the decision and how the next step uses the result.
  Example: "Keep the site with the admission ID. Two sites can use the
  same number, so a match on ID alone can attach the wrong specimen."
- Check exclusions, time windows, unknowns and denominators against
  the actual code. Keep longer explanations in notebook prose.
- For comments-only changes compare parsed R expressions, retaining chunk
  order and options. In Fusen, regenerate from the flat and inspect the
  help and generated diff. Report unintended executable changes.

[roxygen2 function documentation](https://roxygen2.r-lib.org/articles/rd.html)
