---
name: r-cli
description: "Write or review R cli messages, structured errors and progress feedback in packages, scripts and scheduled jobs."
metadata:
  upstream: https://github.com/posit-dev/skills/tree/2cacc6651c71834cdfa2055be63642c743669c2a/r-lib/r-cli
---

# r cli for CHAIN

Follow [the project guide](../../../dev/guidances/project.md).

Check existing dependencies and message conventions first. Name the
failed step and field, explain its effect and give a recovery action.
Exclude sensitive values and credentials. Test interactive and plain logs.
Keep Shiny messages suitable for the browser.

Consult the [Posit guide](posit/guide.md) for the relevant operation.
Resolve its resource paths under `posit/`. Use project rules for style,
scope and permissions. Keep external actions within the user request.
