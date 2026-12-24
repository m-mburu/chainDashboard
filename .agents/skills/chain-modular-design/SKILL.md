---
name: chain-modular-design
description: "Decide where a calculation belongs, split a large R function or review duplicated processing across CHAIN notebooks, packages and Shiny."
---

# Split a long calculation or assign ownership

Read the [local coding guide](../../../dev/guidances/project.md).
Keep the requested scope and permissions. Use fictional examples.

Trace one named result from source to caller. List each step, its
inputs, output and the study decision it implements.

- Keep eligibility and other study choices visible in the self-contained
  notebook. Give selection, linkage, calculation and validation separate
  chunks. Preserve intermediate tables that a data manager can inspect.
- Place repeated, independently testable data operations in chainDataPrep,
  shared card rules in chainDashboard and interactions in chainShiny.
  Use one owner per calculation. Avoid pass-through wrappers.
- Try a second study with a different visit schedule. Identify exactly
  which definitions must change. A change to a visit window should leave
  the shared join and renderer usable.
- Compare the original and revised path on the same records. Check keys,
  totals, types, exclusions and downloads. Show where a reader can inspect
  the result and record any behavioural change.

Source of the design principles: [MIT OpenCourseWare, 6.005 Abstract Data Types](https://ocw.mit.edu/ans7870/6/6.005/s16/classes/12-abstract-data-types/).
