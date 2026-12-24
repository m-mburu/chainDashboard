---
name: chain-software-specifications
description: "Define the contract of a CHAIN function, card or export before changing its inputs, defaults, outputs or failure behaviour."
---

# Define a function, rule or export contract

Read the [local coding guide](../../../dev/guidances/project.md).
Keep the requested scope and permissions. Use fictional examples.

Choose one public call. Inspect its actual callers and an older saved
input. Describe the smallest contract a caller can rely on.

1. Name required columns, types, keys, permissions and date boundaries.
   Separate caller obligations from checks the function performs.
2. Define the output unit, ordering, values, missingness and side effects.
   Specify valid empty results separately from unavailable inputs.
3. Compare old and proposed behaviour. Identify a stricter input
   requirement or weaker output guarantee that could break callers.
4. Give two examples with expected results. For daily enrolment, two
   dated admissions at A and one undated admission give one daily row
   with count two and one undated case. Specify the duplicate rule.
5. Check the normal entry point. Report the contract, counterexample,
   result and any caller that needs a migration.

Source of the design principles: [MIT OpenCourseWare, 6.005 Designing Specifications](https://ocw.mit.edu/ans7870/6/6.005/s16/classes/07-designing-specs/).
