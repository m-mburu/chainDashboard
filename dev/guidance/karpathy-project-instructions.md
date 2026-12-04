# Karpathy-inspired project guidance

Use this guide when preparing a task brief, update procedure or reusable
agent prompt for the package. It adapts the use of a baseline, bounded
experiments and a consistent evaluator in `autoresearch`. [Andrej Karpathy, autoresearch program](https://github.com/karpathy/autoresearch/blob/master/program.md)

## Establish the starting point

Inspect the requested workflow, the Fusen manifest, its source flat and the
tests that exercise it. Record the current behaviour and the smallest
set of files needed. For example, to add visit status, name the events
flat, identify where a study supplies its dates, and derive the expected
statuses for an independent synthetic fixture before changing code.

## Write bounded stages

State the outcome, allowed files, preserved behaviour and evidence of
completion. For each stage give the input, change, result and acceptance
check. A typical package change has four stages.

1. Capture the baseline and the function contract.
2. Add a test with an independently derived result and check that it
   exposes the targeted gap.
3. Implement in the owning flat file and regenerate.
4. Check the package plus the app entry point when its behaviour changes.

Use simple criteria that a reviewer can repeat. For performance work
record the workload, package versions, input sizes, correct result and
resource measurements. Preserve those checks while testing alternatives.

## Record evidence and recover from failures

Keep a concise record of the command, outcome, relevant file and any
remaining gap. When a gate fails, identify the earliest failing stage and
correct it there. Keep runs bounded and preserve a recoverable starting
point. Report skipped or unavailable checks as such. Keep changes within
the requested scope and follow the environment's permissions.

A good handoff lets someone continue from the named files and verify the
result using the recorded inputs. [MIT 6.005 testing](https://ocw.mit.edu/ans7870/6/6.005/s16/classes/03-testing/)
