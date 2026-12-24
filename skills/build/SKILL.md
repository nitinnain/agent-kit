---
name: build
description: Use when a feature plan has one or multiple unchecked tasks ready to implement; not for planning a new feature or shipping a PR.
---
# Build Planned Tasks (`build`)

Single task: Implement the next unchecked ready task and pause.
Build all: (`build all`/ asked to build all remaining tasks): run all unchecked tasks in dependency order, without pausing between tasks.

1. Select Task & Workspace:
   - Open `features/<ID>-<slug>/plan.md` and pick the next unchecked `- [ ] <ID>-<M>.<T>` whose `Depends on:` prerequisites are complete.
   - Read the repo's `AGENTS.md` and relevant `CONTEXT.md` sections (if present) to get exact test, lint, and build commands.
   - If on base branch, ask before editing whether to create a dedicated worktree or switch to `feat/<ID>-<slug>`

2. Test-First Implementation Loop:
   - Red: For behavior changes, write or update a focused failing test first and confirm it fails for the expected reason. (Purely visual changes may use preview/browser evidence.)
   - Green: Implement the minimal change satisfying the task's acceptance criteria.
   - Verify: Re-run the focused test plus applicable lint, format, typecheck, migration, or UI checks for the changed files.

**Failure & stop early rule:** On any unexpected  test or build failure, stop feature work, diagnose the root cause before editing, and re-verify before marking the task complete. Stop early and report to the user if:
- two consecutive fix attempts fail without clear progress (preserve the failure output and present hypotheses instead of guessing), or
- a new external dependency is required, or
requirements conflict or turn out to be ambiguous

3. Record & Continue / Pause:
   - Mark `- [x]` in `plan.md` (with `(commit: <short-sha>)` if committed), record any non-obvious gotchas in `dev_log.md`, and summarize.
   - Single task: report what changed and each check result, then wait for user confirmation before committing and starting the next task (include `<ID>-<M>.<T>` in the commit message)
   - Build all: continue to the next ready task, until all tasks are `- [x]` (or a stop early rule triggers), then report a summary of completed tasks and check results (PASS/FAIL/NOT RUN) and wait for user confirmation before committing.
