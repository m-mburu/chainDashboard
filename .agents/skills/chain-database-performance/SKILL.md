---
name: chain-database-performance
description: "Investigate slow database reads, repeated SQL, join expansion and unnecessary transfers in CHAIN extraction or dashboard refreshes."
---

# Investigate slow SQL or source transfers

Read the [local coding guide](../../../dev/guidances/project.md).
Keep the requested scope and permissions. Use fictional examples.

Trace the slow action to its actual data source. Separate connection,
query, transfer, R preparation and rendering times. If the input is a
saved table, measure loading and filtering before investigating SQL.

- Fix site scope, period, source revision and expected keys. Record
  query count, row counts, elapsed time and memory when available.
- On an authorised development copy, inspect the read plan, projected
  columns, filters and joins. Use RMySQL for KIDMS. Keep credentials,
  raw rows and sensitive plans out of reports.
- Change one factor at a time. Repeat comparable runs. Compare the full
  key set, missing values, group counts and restricted result before
  accepting a speed improvement. Label cold and warm runs separately.
- Record proposed index or schema changes for the maintainer. Avoid
  live writes, changes to grants and unapproved extraction runs.

Source of the design principles: [MIT OpenCourseWare, 6.830 Database Systems](https://ocw.mit.edu/courses/6-830-database-systems-fall-2010/pages/readings/).
