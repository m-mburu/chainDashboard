---
name: chain-r-data-validation
description: "Validate CHAIN source records, dictionaries, record keys, joins, query suppression and release tables."
---

# r data validation for CHAIN

Follow [the project guide](../../../dev/guidances/project.md).

State the row unit and expected keys for each source. Check required
columns and types, missing and duplicate identifiers, leading zeros,
dictionary version, site scope, event dates and repeated measurements.
Reuse existing validation functions when their contracts match.

1. Distinguish absent forms, applicable blanks, hidden questions, invalid
   codes and unresolved conditions. Trace one case to the final worklist.
2. Check join cardinality before merging. Compare complete keys, unmatched
   rows and distinct counts afterwards. Require every explicit exception
   key. A Day 21 note must leave the Day 60 case open.
3. Use a synthetic local ID shared by two sites. Check that each record
   matches only its own site. Include a valid empty table and an absent
   source. Keep the last successful output after failed validation.
4. Report expected and observed counts, types and first mismatch. Keep
   sensitive values out of reports. Use the [data.table guide](../chain-data-table/SKILL.md)
   for the implementation.
