# Code review guidance

Review against the intended behaviour of the caller. Start with the relevant
change and trace one realistic input through its normal entry point. Check
the flat code, tests and generated result together when a change affects
Fusen output. Use the following three dimensions. [MIT 6.005 code review](https://ocw.mit.edu/ans7870/6/6.005/s16/classes/04-code-review/) · [Google engineering review guidance](https://google.github.io/eng-practices/review/reviewer/looking-for.html)

## Safe from bugs

Check input and output contracts, identity, missing values, empty input and
boundary cases. Independently verify expected counts, denominators, group
membership and ordering. A visit test should distinguish due today from
overdue and preserve visits with the same label and different IDs. Check
that reading or exporting a query table preserves its saved links. For
write paths, check failures, retries and concurrent edits.

Check that shared state and cache keys respect effective permissions and
versions. Follow the same record set through the Shiny view and downloads.
Use synthetic fixtures for these checks.

## Easy to understand

Read the function as a caller. Look for names that hide units, ambiguous
defaults and unexpected side effects. Check that substantial inputs are
prepared as named objects, the policy decision has an obvious owner and
comments explain consequential assumptions. Prefer small corrections over
formatting churn.

## Ready for change

Walk through a plausible change such as a second study with a different
visit schedule or a new status provider. Name the places that would need
editing and identify repeated rules that could drift. Check package and
app boundaries so callers rely on declared inputs and outputs. Use
dependency injection for data sources whose implementations may change.

Report the highest-impact findings first. Give a file and location, the
input or workflow that exposes the issue, the observable effect, and the
smallest adequate remedy or acceptance check. State which behaviours were
run and which were inspected. A review request authorises findings. Apply
fixes once requested.
