---
name: chain-r-testthat
description: Write or check testthat 3 tests for CHAIN study and package code. Use for synthetic study fixtures, counts, release checks and rule failures.
metadata:
  upstream: https://github.com/posit-dev/skills/tree/2cacc6651c71834cdfa2055be63642c743669c2a/r-lib/r-testthat
---

# Test a CHAIN package

Use [Posit's testthat guidance](posit/guide.md) with the
[CHAIN verification rules](../../../dev/guidances/project.md).
For a Fusen package, check its manifest before an authorised edit.

1. Select a public entry point and one study decision.
2. Make a small synthetic input. Give the expected keys and counts independently.
3. Include a valid empty selection and a missing required input as separate cases.
4. Check values, column types and any ordering that the caller needs.
5. Run the affected test first when safe. Report skipped checks.

Use disposable copies for saved queries. Keep snapshot files free of
participant data. Inspect changes to expected files before accepting them.
Keep the existing chainShiny script tests in their current format.
