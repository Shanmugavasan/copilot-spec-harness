# Specs

Keep one concise spec per feature or user-visible change. Copy
`templates\feature.md`, replace every placeholder, and keep acceptance
criteria observable and independently checkable.

Validate a spec with:

```powershell
.\scripts\validate-spec.ps1 -Path .\specs\your-feature.md
```

Specs describe the outcome and constraints, not every implementation step.
Record unresolved decisions under **Open questions**; do not silently turn
assumptions into requirements.
