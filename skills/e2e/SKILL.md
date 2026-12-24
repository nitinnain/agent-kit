---
name: e2e
description: Use when delivering a multi-task feature end-to-end in a single call instead of stepping manually through plan, build, test, and ship.
---
# End-to-End Feature Delivery (`e2e`)

Runs `plan`, -> `build` (all tasks), -> `test` -> `ship` with two mandatory human checkpoints. Resumable if an active `features/<ID>-<slug>/plan.md` already exists; start from its first unchecked task.

1. Plan & Checkpoint 1 (Approve scope + Workspace):
   - If no plan exists, run `plan` to create `plan.md` and `brief.md`.
   - Pause for explicit approval of the plan before proceeding to implement tasks.
   - If on base branch (develop/main), ask at this checkpoint whether to create a dedicated worktree or switch `feat/<ID>-slug`
   - Do not ask for blanket upgront permissions to push or open PR, that's in final review/checkpoint 

2. Autonomous Build Loop (`build all`):
   - Run build in 'build all' mode across all unchecked tasks in `plan.md` (dependency order, test-first loop, updating, `plan.md` and `dev_log.md` per task without pausing between tasks).
   - Honor build's stop early rules (two failed attempts without clear progress, new external dependency, or ambiguous/conflicting requirements).

3. Auto-verify and Bounded Fix (`test`)
   - Run `test` (including `diff-auditor` for multi-file diffs).
   - Fix any Blockers and re-run affected checks, capped at 2 fix iterations; if blocker remiains, stop and present them.

4. Checkpoint 2 and Ship (Approve PR):
   - Run `ship`'s hygine scan, 50-feature archive check, and PR draft.
   - Pause for explicit confirmation with the diff summary and verification results table before committing, pushing or opening/updating the PR, and ask about folding any real gotchas into `AGENTS.md`.
