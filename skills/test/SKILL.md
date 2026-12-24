---
name: test
description: Use before shipping a planned feature or when explicitly asked to verify an implementation againt `plan.md`; not for implementing fixes.
---
# Verify Quality Gate (`test`)

1. Scope Checks:
   - Determine base branch (`AGENTS.md` or git defaults).
   - Identify repo's applicable checks for changed files.

2. Audit Diff against Plan:
   - For multi-file or non-trivial diffs, delegate the diff audit to the `diff-auditor` subagent (`git diff <base>` against `features/<ID>-<slug>/plan.md` and `brief.md`) to keep large diffs out of the main context. For tiny diffs, audit directly.
   - Confirm every checked task has concrete verification evidence and surface any Blockers.

3. Run Quality Checks:
   - Run targeted tests, lint/format, typecheck/build, and schema/migration checks relevant to changed files.
   - Run the UI/preview checks only when UI/client files changed.

4. Report:
   - Output a `PASS` / `FAIL` verdict, listing each check (`PASS`, `FAIL`, or `NOT RUN` with reason) and any issues to fix.
