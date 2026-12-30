---
name: chain-critical-code-reviewer
description: Review changes in CHAIN studies, chainShiny, chainDataPrep or chainDashboard. Trace a study result across package boundaries, permissions and downloads for a CHAIN review or migration audit.
metadata:
  upstream: https://github.com/posit-dev/skills/tree/2cacc6651c71834cdfa2055be63642c743669c2a/posit-dev/critical-code-reviewer
---

# Review one CHAIN result

Start with the user action in [the review guide](../../../dev/guidances/project.md).
Identify the requested change and the base version. For an audit, name the
workflows that you inspected.

1. Derive the expected result from a small synthetic case.
2. Check the prepared keys, the rule placement and the permitted rows in the file.
3. Flag active imports from `archive/`, unapproved protocol assumptions in
   `config/study.yml`, unnecessary `@export` tags, or downstream paths inside
   shared packages.
4. Use the [Posit review checks](posit/guide.md) for the affected areas, locate
   the first difference and verify whether the change introduced it.
5. Report the effect, file, line, test case and smallest safe correction.

Group related symptoms. Give priority to disclosure and incorrect counts.
Separate inspection from executed checks. Keep reviews read-only. Do not
publish findings or create a pending GitHub review without authorisation.
