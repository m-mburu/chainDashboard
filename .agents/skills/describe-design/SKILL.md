---
name: describe-design
description: "Trace a CHAIN feature or study result across files and explain its design with Mermaid and verified source references."
metadata:
  upstream: https://github.com/posit-dev/skills/tree/2cacc6651c71834cdfa2055be63642c743669c2a/posit-dev/describe-design
---

# describe design for CHAIN

Follow [the project guide](../../../dev/guidances/project.md).

Start with one user action. Follow the actual entry point through each
owner to the output. Show stable file and function links, input keys,
decisions, errors and evidence gaps. Draw a Mermaid diagram for the
observed path. Label proposed changes and identify unverified links.
Use the existing tracker for any requested plan.

Consult the [Posit guide](posit/guide.md) for the relevant operation.
Resolve its resource paths under `posit/`. Use project rules for style,
scope and permissions. Keep external actions within the user request.
