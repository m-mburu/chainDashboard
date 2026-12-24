---
name: chain-test-case-design
description: "Choose independent test cases for study rules, boundary dates, duplicate records, filters and error recovery before writing tests."
---

# Select boundaries and failure cases

Read the [local coding guide](../../../dev/guidances/project.md).
Keep the requested scope and permissions. Use fictional examples.

Start from the caller's contract. Partition inputs by outcomes that can
differ. Select a representative from each group and test either side of
each boundary. Add a combination when two conditions interact.

For a visit rule, compare yesterday, today and tomorrow at the same
status date. Add a completed visit and a missing due date. For joins,
check no match, one match, several matches and the same ID at two sites.

Write a small table of input, expected keys, expected value and defect
caught. Calculate expectations by hand. Reverse the row order to expose
an accidental first-row rule. Remove redundant cases only if they detect
the same fault. Use the existing test harness. Report actual outcomes
and missing coverage separately.

Source of the design principles: [MIT OpenCourseWare, 6.005 Testing](https://ocw.mit.edu/ans7870/6/6.005/s16/classes/03-testing/).
