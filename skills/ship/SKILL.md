---
name: ship
description: Use when a feature plan is complete and ready to prepare (or open) a pull request; not for deploying to production.
---
# Ship Feature (`ship`)

1. Hygiene Scan:
   - Check `git status`; remove only temporary artifacts generated for this
   feature; preserve and report anything else.
   - Scan `git diff <base>` for leaked secrets/env values, debug prints, or
   `TODO(remove)` markers.

2. Verify Plan & Quality Gate:
   - Confirm all tasks in `features/<ID>-<slug>/plan.md` are `- [x]` and match
   the final implementation.
   - Run `test` skill before drafting the PR.

3. Draft PR:
   - Title: `[<ID>] <Feature Title>` targeting the repo's base branch:
     - Summary: What changed and why (linking `plan.md`).
     - Key Changes:
     - Verification: (`PASS`, `FAIL`, `NOT RUN`, or `N/A` with reasons).

4. Readiness, Capture Lessons, & Cleanup:
   - Open/update the PR only after explicit user confirmation.
   - Ask whether any real gotcha encountered should become a linter/CI rule or
   be added to `AGENTS.md` or `CONTEXT.md` (if the repo uses one). When adding
   to ANGENTS.md check whether stale rule can be removed.
   - When `features/` has reached a multiple of 10 features, ask whether to
   moove completed folder to a separate archive repository or `feature-archive/`
   (.gitignore) folder.
