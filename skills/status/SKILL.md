---
name: status
description: Use when checking feature progress, or reviewing WIP and open PR bottlenecks, resuming work, or cleaning up merged worktrees; not for creating or changing its plan.
---
# Status & Flow Check (`status`)

## 1. Active Feature Progress (when on branch `feat/<ID>-*` or targeting a feature)
   1. Read `feat/<ID>-*` (`brief.md`, `plan.md`, `dev_log.md`), `git status`, and recent `git log -n 15 --oneline`.
   2. Cross-check checked/unchecked tasks against the working tree, then report:
      - Completed tasks (with commit SHAs if present)
      - Next ready task(s)
      - Blockers / handoff notes from `dev_log.md`

## 2. WIP and Finish-First check (default overview or when asked for WIP)
Inspect `git worktree list`, local `feat/*` branches, and open PRs (`gh pr list --author @me` and PRs requesting your review.)
   1. In Review: PRs with unresolved review comments (pr-fix) and teammate PRs awaiting your review (review)
   2. In Progress: Active worktree/branches and their next ready tasks (build / e2e)
   3. Done cleanup: Detect merged branches or stale worktrees and offer to remove them
