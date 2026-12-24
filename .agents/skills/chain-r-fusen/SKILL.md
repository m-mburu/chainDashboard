---
name: chain-r-fusen
description: "Edit or review Fusen package flats and verify the generated R, testthat, documentation and namespace changes."
---

# r fusen for CHAIN

Follow [the project guide](../../../dev/guidances/project.md).

Find the function and its owning flat in `dev/config_fusen.yaml`.
Check the package's development instructions and existing inflation call.
Record the current diff to protect unrelated generated work.

1. Trace the public caller and expected output. In a review, inspect
   the source and generated files without regenerating them.
2. For implementation, edit the owning flat. Keep the function, Roxygen,
   example and test chunks aligned. Preserve chunk names and registration.
3. Use the project's inflation procedure for that flat in a private
   checkout. Check overwrite and deletion settings before running it.
4. Compare generated functions, exports, help pages, examples, tests
   and manifest entries with the intended change. Investigate unrelated
   deletions before staging. Run the affected test and verify the caller.

[Fusen inflation reference](https://thinkr-open.github.io/fusen/reference/inflate.html)
