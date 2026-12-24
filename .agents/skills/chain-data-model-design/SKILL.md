---
name: chain-data-model-design
description: "Review study row units, composite identifiers, relationships, link tables and aggregation before joining or reshaping records."
---

# Choose record keys and join relationships

Read the [local coding guide](../../../dev/guidances/project.md).
Keep the requested scope and permissions. Use fictional examples.

Sketch the smallest relationship diagram for the question. Confirm
each relationship from the dictionary, study rules and data shape.
Record which fields identify a row in each source and in the result.

1. Check source, site, admission, event, repeat and specimen keys where
   applicable. Keep text IDs and leading zeros. Count missing keys,
   repeated keys and unmatched records on each side.
2. Predict the joined row count and the distinct entities to preserve.
   Decide which unmatched rows remain. Resolve ambiguous matches explicitly.
3. Test one delivery with twins or an admission with two specimens and
   several test results. Count the parent once for a parent measure.
4. Keep the detail needed for filters. Compare selected keys, denominator
   and saved table after grouping. Report the first unexplained change.

Source of the design principles: [MIT OpenCourseWare, 6.830 Schema Design](https://ocw.mit.edu/courses/6-830-database-systems-fall-2010/pages/readings/).
