# Copilot Spec Harness

A small, reusable GitHub Copilot workflow for turning a clear spec into a
verified change. It is designed to keep the always-loaded instructions short,
load only the active task's context, and check acceptance criteria instead of
relying on a vague "looks good."

## Use it

### New project

Create a GitHub repository from this folder's contents (or copy these contents
to a new repository), then open that repository in VS Code with GitHub Copilot.
The instructions, agents, prompts, spec template, and validator are ready to
use.

### Existing project

From PowerShell, install the harness files into the project:

```powershell
.\install.ps1 -TargetPath 'C:\path\to\your\project'
```

The installer adds only the harness files. It never overwrites a different
existing file; identical files are left in place. Resolve any reported path
conflicts yourself, then run the installer again.

## Typical workflow

1. Use **Create Spec** in Copilot Chat to define one small, reviewable outcome.
   Keep requirements and acceptance criteria concrete; record assumptions and
   non-goals instead of silently expanding scope.
2. Review the spec. Resolve open questions that materially affect behavior.
3. Run `.\scripts\validate-spec.ps1 -Path .\specs\your-feature.md`.
4. Use **Implement Spec** and point Copilot at that spec. Implement one vertical
   slice, run the smallest relevant checks, and report any unmet criteria.
5. Review the diff against the spec, then run **Verify Spec**.

Start with one spec per feature. Avoid loading unrelated specs, agents, and
documentation into every task. Don't write a spec for a typo-sized change; the
workflow should remove uncertainty, not add ceremony.

## Contents

- `.github\copilot-instructions.md`: short, repository-wide Copilot rules.
- `.github\agents\`: optional focused spec-writing, implementation, and review
  agents.
- `.github\prompts\`: reusable Create Spec, Implement Spec, and Verify Spec
  chat prompts.
- `specs\templates\feature.md`: concise feature-spec starter.
- `scripts\validate-spec.ps1`: dependency-free structural spec check.
- `install.ps1`: non-destructive installer for existing repositories.

The harness is a workflow, not a framework lock-in. Add project-specific build
and test commands to the active spec; keep implementation details and
acceptance criteria in the project repo.
