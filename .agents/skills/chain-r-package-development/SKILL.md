---
name: chain-r-package-development
description: Maintain chainDataPrep and chainDashboard as Fusen R packages. Check source files, generated documentation, public functions and chainShiny callers.
metadata:
  upstream: https://github.com/posit-dev/skills/tree/2cacc6651c71834cdfa2055be63642c743669c2a/r-lib/r-package-development
---

# Check the source of a CHAIN package change

Read the package instructions and its `dev/config_fusen.yaml`. Use the
[Posit package guide](posit/guide.md) for applicable checks. Follow the
package's generation procedure for authorised changes.

1. Locate the source in the manifest. Make authorised edits in that source.
2. Trace the affected function to its callers in the study project or chainShiny.
3. Export only entry points used by study workflows or sibling packages; mark
   internal helpers `@noRd` and decompose functions longer than 120 lines into
   named stages. Never hardcode downstream folder names (`ProposedShiny`, `v2`
   suffixes) or require UI runtimes in lower-tier package logic.
4. Check names, defaults, return types, documentation and tests together.
5. Compare generated output with its source and reinstall into active R
   libraries so `chainShiny` and study scripts load the updated version.

Do not regenerate files during a review. Preserve the shared R library.
Check the other pilot for a shared change. Use the
[review guide](../../../dev/guidances/project.md) to record the result.
