# Copilot instructions

- Treat the active spec and the user's request as the source of truth. Do not
  invent requirements; flag material ambiguity before committing to behavior.
- Prefer the smallest complete change. Preserve existing patterns and avoid
  unrelated edits, dependencies, and speculative abstractions.
- Read only the active spec and the code needed for its acceptance criteria.
  Search for existing patterns before adding a new mechanism.
- Implement and verify one coherent slice at a time. Run the smallest relevant
  test/build/lint command and report the exact result; never claim an unrun check
  passed.
- Check every acceptance criterion against the resulting behavior and tests.
  Surface failures and remaining gaps explicitly.
- Keep specs concise and durable: observable outcomes, non-goals, constraints,
  and verification. Avoid duplicating implementation plans or repository-wide
  documentation in each spec.
