# Fusen development workflow

Work from the package root. Install development tools through the usual R
dependency setup. Fusen 0.7.2 was used to initialise this scaffold.

## Edit the source

Use `dev/config_fusen.yaml` to locate the owning flat file. Keep each
function, its Roxygen contract, example and tests together. Use
`function-my_function`, `examples-my_function` and `tests-my_function` as
chunk labels. Fusen recognises the prefixes and uses the shared suffix.
Functions in one topic use the same `@filename` to group generated code and
tests. Edit the flat source before replacing generated files in `R/`,
`man/` and `tests/testthat/`. [Fusen configuration and file registration](https://thinkr-open.github.io/fusen/articles/register-files-in-config.html)

Place reusable helpers at the beginning of the flat file, each in its own
`function-` chunk. Define a helper used by one function inside that function's
body, in the same chunk. [R code and comments](r-code-and-comments.md#function-contracts-and-comments)

For an internal function with an Rd help page, put this plain R comment before
the Roxygen block in its function chunk.

```r
# Fusen needs the @export text here to keep this internal help page.
```

Fusen 0.7.2 checks for the `@export` text before inserting `@noRd`.
Roxygen treats the plain comment as ordinary source text. Use the Roxygen
`@export` tag when making a function public.

Write a synthetic example with enough context to interpret its output.
When completing a starter, replace its unfinished-behaviour test with
tests of the real contract. Match the expected rows or counts to an
independently derived answer. Include appropriate edge cases, such as an
empty filter, duplicate keys, invalid dates and dates at a window boundary.

## Regenerate and check

Register each new flat once. Replace the example path with the new source
path. Fusen records the resulting paths and regeneration parameters.

```r
new_flat <- "dev/events/flat_visit_worklists.Rmd"

fusen::inflate(
  flat_file = new_flat,
  vignette_name = NA,
  open_vignette = FALSE,
  check = FALSE,
  document = TRUE,
  overwrite = "yes",
  clean = "no"
)
```

For registered sources, regenerate, run the tests and check the built
package. Review generated diffs and the manifest when a function changes
name or moves.

```sh
Rscript --vanilla -e 'fusen::inflate_all(check = FALSE, document = TRUE)'
Rscript --vanilla -e 'testthat::test_local()'
R CMD build .
R CMD check --no-manual chainDashboard_0.0.0.9000.tar.gz
```

Adjust the tarball version after a version change. Keep production access,
files and credentials out of package tests. Distinguish an installed package
check from an app integration test or browser test. [Fusen inflate_all workflow](https://thinkr-open.github.io/fusen/articles/inflate-all-your-flat-files.html) · [R Core, building and checking packages](https://cran.r-project.org/doc/manuals/r-release/R-exts.html#Checking-and-building-packages)
