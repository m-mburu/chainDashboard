---
name: chain-r-statistical-reporting
description: "Verify indicators, percentages, denominators, follow-up, specimen counts and agreement across reports, cards and downloads."
---

# r statistical reporting for CHAIN

Follow [the project guide](../../../dev/guidances/project.md).

Define the population, row unit, identifier, period, status date and
permitted sites. Trace the numerator and denominator separately from source
records. Check inclusion, repeat rules, missing values and rounding.

- Count a returning child once for a child measure and twice for two
  admissions. Count a repeat culture separately from the child indicator.
- Use a due-visit denominator for attendance. Keep future visits out.
  Show missing outcomes separately and identify the denominator used.
- For a proportion, check numerator membership. Start with all eligible
  groups. With complete event data, A has one event among two participants
  and B has none among three. Expect 50%, 0% and 20% overall. A missing
  source or zero denominator requires an explicit unavailable result.
- Compare matching inputs across prepared tables, screen, CSV and report.
  Reconcile keys before totals. Explain any difference in date basis
  or scope. Record independent expected values and what actually ran.
