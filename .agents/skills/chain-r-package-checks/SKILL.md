---
name: chain-r-package-checks
description: "Build, check and verify CHAIN R packages, including dependencies, imports, documentation, examples and installed callers."
---

# r package checks for CHAIN

Follow [the project guide](../../../dev/guidances/project.md).

Inspect DESCRIPTION, NAMESPACE, .Rbuildignore and the Fusen manifest.
Identify the package and library path actually loaded. Check for stale
installations and accidental dependencies on personal libraries.

- Use a private workspace and synthetic inputs. Run the affected test
  first. For release verification run `R CMD build` on the package and
  `R CMD check --no-manual` on the resulting archive. Keep all outputs
  inside the authorised tree. Check optional dependencies explicitly.
- Inspect the archive for omitted templates and accidental private files.
  Check undefined symbols against the owning flat, data.table imports,
  help entries and examples. Fix the cause of each warning.
- Test the built package in an isolated library with one downstream caller.
  Report versions, commands, exit codes, errors, warnings, notes and
  skipped checks. Keep the managed server library under maintainer control.

[Writing R Extensions](https://cran.r-project.org/doc/manuals/R-exts.html)
