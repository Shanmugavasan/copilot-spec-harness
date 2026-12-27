---
name: Verify Spec
description: Check a diff against one spec and report concrete gaps.
agent: spec-reviewer
---

Review the current changes against this spec: ${input:specPath:Path to the spec}

Report only actionable correctness or acceptance-criteria gaps, ordered by
severity, with file and line references. Do not edit files. State which
relevant checks were run and which were not.
