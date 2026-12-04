# chainDashboard contributor instructions

`chainDashboard` provides study rules and prepared dashboard results. Study
event schedules and thresholds come from validated metadata. The Shiny app
owns authentication, reactive inputs, downloads and browser behaviour.

- Edit the owning flat file under [dev](dev/). Use
  [the Fusen manifest](dev/config_fusen.yaml) to find it. Regenerate the
  corresponding functions, examples and tests.
- Use the [implementation guide](dev/guidance/implementation-guide.md) for
  the function contracts, intended outputs and acceptance checks.
- Before writing or changing a function, inspect its caller in
  [the Shiny app](../shinyApp/) and the relevant study files in
  `../shinyApp/processed_data/` and `../shinyApp/queries_data/`. Check the
  function against the saved data shapes and record which inputs and caller
  paths were verified. Use read-only checks for study files and synthetic
  fixtures for committed tests.
- Handle live dashboard failures at the relevant Shiny operation. Follow
  [Live Shiny failures](dev/guidance/implementation-guide.md#handling-failures-in-the-live-shiny-app)
  for safe messages, recovery and fault-injection tests.
- Use descriptive `snake_case`, staged expressions and Roxygen contracts.
  Build substantial arguments in named objects before passing them to a
  function. Use `data.table` by default for tabular work.
  [R code and comments](dev/guidance/r-code-and-comments.md)
- State the intended behaviour, write or extend a focused contract test, and
  record what passed. Use synthetic fixtures. Keep credentials and participant
  records out of the repository, examples and logs.
  [Development workflow](dev/guidance/fusen-workflow.md)
- For implementation briefs or multi-stage work, define a baseline, permitted
  changes and independent acceptance checks before editing.
  [Karpathy-inspired project guidance](dev/guidance/karpathy-project-instructions.md)
- Review changed behaviour through real callers, with priority on correctness,
  clarity and ease of change. Report concrete failures and verification.
  [Code review guidance](dev/guidance/code-review-guidance.md)

Follow the local guides and use their references for more detail. Run the
relevant checks from the package root.
