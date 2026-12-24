---
name: chain-r-lifecycle
description: Review changes to function names, arguments, defaults and return values in chainDataPrep and chainDashboard. Check compatibility with existing CHAIN studies and app versions.
metadata:
  upstream: https://github.com/posit-dev/skills/tree/2cacc6651c71834cdfa2055be63642c743669c2a/r-lib/r-lifecycle
---

# Check a CHAIN interface change

Use the [Posit lifecycle guide](posit/guide.md) to assess a proposed
transition. Check the [review guide](../../../dev/guidances/project.md)
for evidence requirements.

1. Identify current calls in both packages, study setup and chainShiny.
2. Compare the old and new calls on the same synthetic release.
3. Check omitted arguments, named arguments and returned column types.
4. Check a stored study configuration from before the change.
5. Record which package and app versions must change together.

State the supported replacement and the effect on existing studies.
Do not invent a removal date or add a package dependency during a review.
Flag any case that requires a maintainer decision.
