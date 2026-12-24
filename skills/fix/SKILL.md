---
name: fix
description: Runs a lean bug-fix loop for small, well-scoped bugs without creating feature-planning files.
---
# Lean Bug Fix (`fix`)

1. Reproduce:
   - Read the relevant code and any repo `AGENTS.md` / `CONTEXT.md` rules.
   - Reproduce the bug first—ideally with a focused failing test (or a minimal reproducible command if a test is not practical).

2. Fix:
   - Apply the minimal root cause fix without speculative refactoring or unrelated edits.
   - Commit as `fix: `
   - if fix belongs to an active feature addd one Log line in plan.md
   - If two consecutive fix attempts fail without clear progress, stop, preserve the failure output and present hypotheses instead of guessing.

3. Verify & Report:
   - Re-run the reproduction test plus the repo's relevant lint, typecheck, and targeted test suite.
   - Summarize the root cause, the fix, and check results (`PASS`, `FAIL`, or `NOT RUN`).
   - Ask before committing (`fix: <short description>`).
