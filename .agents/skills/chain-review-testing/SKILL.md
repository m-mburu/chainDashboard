---
name: chain-review-testing
description: Audit the quality and coverage of CHAIN tests, including Shiny scripts, migration comparisons and package tests. Use for test reviews and missing regression cases.
metadata:
  upstream: https://github.com/posit-dev/skills/tree/2cacc6651c71834cdfa2055be63642c743669c2a/posit-dev/review-testing
---

# Check whether a test can detect the defect

Use the [Posit test review](posit/guide.md) and the examples in the
[review guide](../../../dev/guidances/project.md). Keep a review read-only.

1. Identify the user result that the test must protect.
2. Select a plausible error, such as a join that drops participants without specimens.
3. Find the assertion that would fail. Check that the test reaches it with non-empty inputs.
4. Compare the expectation with a hand count. Check for expectations from the same function under test.
5. Inspect skips, conditional assertions, shared state and cleanup after failure.

Distinguish browser evidence from server tests. Check what happens if two
sessions use the same filters with different site permissions. Report the
smallest missing example and its expected result. Use the local
`chain-r-testthat` guidance for package tests. Keep feedback in the report.
