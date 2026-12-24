---
name: review
description: Use when reviewing a branch, working tree diff, or pull request outside a feature plan.
---
# Review Diff (`review`)

Read-only unless the user explicitly ask to fix findings; doesn't need a `features/` folder.

1. Determine Diff Scope: Identify the target diff from the user's request (e.g., `git diff <base>...HEAD`, `gh pr diff <num>`, or working-tree changes).  Locate the repo's `AGENTS.md` and `CONTEXT.md` (if present).

2. Run Read-Only Audit: Invoke the `diff-auditor` subagent with the diff command/target and context paths (`AGENTS.md` etc.).

3. Present Findings: Report the `diff-auditor` verdict (`PASS` / `NEEDS FIX`) with `file:line` citations, grouped into Blockers, Warnings, and Verification Gaps, and offer to fix specific blockers if the user wants.
