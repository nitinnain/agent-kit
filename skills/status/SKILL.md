---
name: status
description: Use when asked for feature status or when resuming an existing feature; not for creating or changing its plan.
---
# Feature Status (`status`)

1. Locate the active feature folder in `features/<ID>-<slug>/` (or match the current branch `feat/<ID>-*`).
2. Read `brief.md`, `plan.md`, and `dev_log.md` (if present).
3. Check `git status` and recent `git log -n 15 --oneline` for `<ID>` commits.
4. Cross-check checked/unchecked tasks against the working tree, then report:
   - Completed tasks (with commit SHAs if present)
   - Next ready task(s)
   - Blockers / open notes`
