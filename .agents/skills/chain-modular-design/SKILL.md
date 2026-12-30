---
name: chain-modular-design
description: "Decide where a calculation belongs, split a large R function or review duplicated processing across CHAIN notebooks, packages and Shiny."
---

# Split a long calculation or assign ownership

Read the [local coding guide](../../../dev/guidances/project.md).
Keep the requested scope and permissions. Use fictional examples.

Trace one named result from source to caller. List each step, its
inputs, output and the study decision it implements.

- Keep eligibility and other study choices visible in `02_prepare_data.Rmd`.
  Give selection, linkage, calculation and validation separate chunks with
  inspectable intermediate tables. Put study-specific preparation adapters in
  `R/study_adapters.R` and report adapters in `R/report_adapters.R`, never in
  `archive/` or inline helper blocks that push execution thousands of lines down.
- Place repeated, independently testable data operations in `chainDataPrep`,
  shared indicator and card rules in `chainDashboard`, and reactive UI wiring
  in `chainShiny`. Use one owner per calculation. Avoid pass-through wrappers.
- Export only public entry points called by study workflows or sibling packages;
  mark internal package helpers `@noRd`. Split functions exceeding 120 lines
  into named stage helpers when they mix selection, linkage, counting and IO.
- Never hardcode downstream application folder names (`ProposedShiny`,
  `neobac2v2`) inside lower-tier packages (`chainDataPrep`, `chainDashboard`).
- Try a second study with a different visit schedule. Identify which
  definitions change while leaving shared joins and renderers unchanged.
- Compare the original and revised path on the same records. Check keys,
  totals, types, exclusions and downloads.

Source of the design principles: [MIT OpenCourseWare, 6.005 Abstract Data Types](https://ocw.mit.edu/ans7870/6/6.005/s16/classes/12-abstract-data-types/).
