---
name: chain-system-reliability
description: "Assess CHAIN extraction, background jobs, approvals, release publication and recovery after partial failure, concurrent runs or retries."
---

# Test failed updates, retries and recovery

Read the [local coding guide](../../../dev/guidances/project.md).
Keep the requested scope and permissions. Use fictional examples.

Identify the last good state, candidate and activation step. Map which
files, permissions, query history and release IDs must agree. Rehearse
only on disposable synthetic copies.

1. Record baseline keys and the release a user sees. Interrupt a write
   before activation. Verify the previous release remains readable and
   the UI shows its actual cut-off.
2. Try a second writer and a retry. Check that an older run cannot replace
   newer data or duplicate a query. Recheck approval against the exact
   candidate and scope before activation.
3. Test recovery of configuration and data together. Confirm a new session
   sees one consistent result. Check the screen, report and export.
4. Record the failing stage, visible effect, recovery evidence and residual
   risk. Leave production switching to the maintainer.

Source of the design principles: [MIT OpenCourseWare, 6.033 Computer System Engineering](https://ocw.mit.edu/courses/6-033-computer-system-engineering-spring-2018/).
