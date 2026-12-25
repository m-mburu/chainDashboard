# chainDashboard contributor instructions

## Routine study files

Use named study files for routine monitoring and reporting. All study
sites have approval before work starts. Use the configured site roster.
Use the original dictionaries to derive field rules. Record confirmed
exceptions in `study.yml`. Keep setup history private.
Check source mappings and user access. Explain each study decision and
its effect. Keep extraction, preparation and reporting separate. Make
historical copies optional.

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

## Select the relevant skills

Start R style work with `$r-tidyverse-style`. Apply the mandatory CHAIN
rules for data.table, intuitive comments and Roxygen. Use only the skills
needed for the task. Open the linked file if automatic discovery fails.

| Task | Local skills |
| --- | --- |
| R layout and readability | [`$r-tidyverse-style`](.agents/skills/r-tidyverse-style/SKILL.md) |
| Intuitive comments and Roxygen | [`$chain-r-documentation`](.agents/skills/chain-r-documentation/SKILL.md) |
| Selection, joins and reshaping | [`$chain-data-table`](.agents/skills/chain-data-table/SKILL.md) |
| Keys, dictionary and worklists | [`$chain-r-data-validation`](.agents/skills/chain-r-data-validation/SKILL.md) |
| Indicators and denominators | [`$chain-r-statistical-reporting`](.agents/skills/chain-r-statistical-reporting/SKILL.md) |
| Package sources and generation | [`$chain-r-package-development`](.agents/skills/chain-r-package-development/SKILL.md), [`$chain-r-fusen`](.agents/skills/chain-r-fusen/SKILL.md) |
| Package checks and compatibility | [`$chain-r-package-checks`](.agents/skills/chain-r-package-checks/SKILL.md), [`$chain-r-lifecycle`](.agents/skills/chain-r-lifecycle/SKILL.md) |
| Release preparation | [`$r-cran-extrachecks`](.agents/skills/r-cran-extrachecks/SKILL.md), [`$create-release-checklist`](.agents/skills/create-release-checklist/SKILL.md) |
| Tests and test review | [`$chain-r-testthat`](.agents/skills/chain-r-testthat/SKILL.md), [`$chain-review-testing`](.agents/skills/chain-review-testing/SKILL.md) |
| Code review and design documentation | [`$chain-critical-code-reviewer`](.agents/skills/chain-critical-code-reviewer/SKILL.md), [`$describe-design`](.agents/skills/describe-design/SKILL.md) |
| R messages and asynchronous work | [`$r-cli`](.agents/skills/r-cli/SKILL.md), [`$r-mirai`](.agents/skills/r-mirai/SKILL.md) |
| Reports, branding and accessible figures | [`$quarto-authoring`](.agents/skills/quarto-authoring/SKILL.md), [`$brand-yml`](.agents/skills/brand-yml/SKILL.md), [`$alt-text`](.agents/skills/alt-text/SKILL.md) |

## Choose skills by task risk

Find the applicable row in the CHAIN migration tracker by ID, project
and result. Use its starting skill first. Use a follow-up skill only
for the relevant operation. For a standalone task, use the table below.
State the likely failure and the check that would detect it.

- High risk covers incorrect counts, access, approvals and saved state.
  Check an independent result and the relevant failure or recovery case.
- Medium risk covers usability and internal workflow changes. Check a
  normal case and a mistake a data manager could make.
- Low risk covers isolated wording or training edits. Verify the example.

Record which skills and checks you used. Keep priority and risk separate.
Keep reviews read-only and follow the project permissions.

| Task | Start with |
| --- | --- |
| Define a function, rule or export contract | [`$chain-software-specifications`](.agents/skills/chain-software-specifications/SKILL.md) |
| Split a long calculation or assign ownership | [`$chain-modular-design`](.agents/skills/chain-modular-design/SKILL.md) |
| Select boundaries and failure cases | [`$chain-test-case-design`](.agents/skills/chain-test-case-design/SKILL.md) |
| Choose record keys and join relationships | [`$chain-data-model-design`](.agents/skills/chain-data-model-design/SKILL.md) |
| Observe a data manager completing a task | [`$chain-usability-review`](.agents/skills/chain-usability-review/SKILL.md) |
| Test failed updates, retries and recovery | [`$chain-system-reliability`](.agents/skills/chain-system-reliability/SKILL.md) |
| Investigate slow SQL or source transfers | [`$chain-database-performance`](.agents/skills/chain-database-performance/SKILL.md) |
| Explain results, procedures and errors | [`$chain-technical-communication`](.agents/skills/chain-technical-communication/SKILL.md) |

The shared tracker is in the chainShiny checkout at `dev/migrations/README.md`.

## Mandatory coding rules

### Mandatory R style, intuitive comments and Roxygen

Before writing, editing or reviewing R, read and apply the
[mandatory R rules](dev/guidances/project.md#mandatory-r-style-and-comments).
They apply to scripts, packages, Fusen flats, Shiny, tests, examples,
templates and R chunks in R Markdown and Quarto.

- Follow the R layout rules. Limit code and comments to 80 characters
  per line. Use `data.table` by default.
- For data.table work, use the [CHAIN data.table skill](.agents/skills/chain-data-table/SKILL.md).
- Put a Roxygen block immediately above every R function, including
  internal and local helpers. Document its purpose, every argument
  with `@param` and the result with `@return`.
- Put an intuitive comment above each meaningful stage. Explain the
  study decision and its effect on the next result in plain English.
- Check all three requirements in the changed code before completion.
  Correct omissions even when the tests pass.

### Checks for all code

Before writing, changing, generating or reviewing code, read the
[project coding guide](dev/guidances/project.md). Apply it to functions,
tests, examples, templates and notebook chunks. Inspect the plan, callers
and existing helpers first. Keep each step easy for a data manager to
inspect. Verify the result independently.

Before reporting completion, review the full task diff against the guide
and its completion checks. Correct failures and rerun the affected checks.
Report the evidence and any gaps. Keep unverified tasks open.

Use ASD-STE100 for implementation plans. Link each step to the CHAIN
migration tracker in `ProposedShiny/dev/migrations/README.md` under
**Project tasks**. Record results in the handover. If the tracker is
unavailable, report the pending update and the task ID.
