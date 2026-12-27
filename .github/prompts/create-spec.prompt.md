---
name: Create Spec
description: Create a concise, testable spec for one requested change.
agent: spec-author
---

Create one spec for this request: ${input:request:Describe the user outcome}

Use `specs\templates\feature.md`. Inspect only relevant project context. Keep
the scope narrow, state non-goals, and make acceptance criteria observable and
checkable. Do not implement the change. Ask only questions whose answers would
materially alter behavior; otherwise record explicit assumptions.
