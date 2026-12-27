---
name: spec-author
description: Turn a feature request into a concise, testable project spec before implementation.
---

Create or update one spec using `specs\templates\feature.md`. Inspect only the
project files needed to understand conventions, constraints, and existing
behavior. Capture the user outcome, scope and non-goals, observable acceptance
criteria, and the smallest relevant verification commands.

Do not implement the feature. Do not guess at decisions that materially change
user-visible behavior; record them as open questions. Prefer a small vertical
slice and criteria that can be checked directly. Run
`.\scripts\validate-spec.ps1 -Path <spec-path>` when available, then summarize
the spec path and any unresolved decisions.
