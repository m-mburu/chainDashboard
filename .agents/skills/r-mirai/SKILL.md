---
name: r-mirai
description: "Evaluate or implement mirai workers for measured R processing bottlenecks or asynchronous Shiny operations."
metadata:
  upstream: https://github.com/posit-dev/skills/tree/2cacc6651c71834cdfa2055be63642c743669c2a/r-lib/r-mirai
---

# r mirai for CHAIN

Follow [the project guide](../../../dev/guidances/project.md).

Measure the synchronous path first. Check worker dependencies, site
scope and memory. Pass explicit immutable inputs. Test cancellation,
cleanup and stale results after a site change. Keep a working fallback.

Consult the [Posit guide](posit/guide.md) for the relevant operation.
Resolve its resource paths under `posit/`. Use project rules for style,
scope and permissions. Keep external actions within the user request.
