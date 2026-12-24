---
name: build
description: Use when a feature plan has an unchecked task ready to implement; not for planning a new feature or shipping a PR.
---
# Build Next Task (`build`)

1. Pick Next Task & Contract:
   - Pick the next unchecked `- [ ] <ID>-<M>.<T>` from `features/<ID>-<slug>/plan.md` whose `Depends on:` prerequisites are complete.
   - Read the repo's `AGENTS.md` and relevant `CONTEXT.md` sections (if present) to get exact test, lint, and build commands.
   - If on base branch, ask before editing whether to create a dedicated worktree or switch to `feat/<ID>-<slug>`

2. Test-First Implementation Loop:
   - Red: For behavior changes, write or update a focused failing test first and confirm it fails for the expected reason. (Purely visual changes may use preview/browser evidence.)
   - Green: Implement the minimal change satisfying the task's acceptance criteria.
   - Verify: Re-run the focused test plus applicable lint, format, typecheck, migration, or UI checks for the changed files.

**Failure & anti-spinning rule:** If a test, build, or check fails unexpectedly,
stop feature work, preserve the failure output, fix the root cause, and re-verify
before marking the task complete. If two consecutive fix attempts fail without
clear progress, stop, preserve the failure output and present hypotheses instead of guessing.

3. Record Progress:
   - Mark `- [x]` in `plan.md` (with `(commit: <short-sha>)` if committed), record any non-obvious gotchas in `features/<ID>-<slug>/dev_log.md`, and summarize.
   - Commit with `feat(<ID>-<M>.<T>): <short description>` and continue if user asked for implementing whole milestone, or wait for user confirmation before commit/starting next task.
