---
name: pr-fix
description: Use when addressing unresolved pull request review comments, evaluating reviewer feedback, and preparing fixes and replies.
---
# Address PR Review Feedback (`pr-fix`)

1. Reproduce:
   - Inspect the PRs head/base branches, diff, and unresolved review threads (e.g. via `gh pr view`, `gh pr diff`, and `gh api`).
   - Confirm the working tree is on the PR's head branch (ask before switching branches or creating worktrees).
   - Read the relevant code and any repo `AGENTS.md` / `CONTEXT.md` rules.

2. Evaluate before Editing:
   - Verify every comment against the code, and runtime semantics-don't blindly apply incorrect suggestions. Classify each thread as:
   - Apply: valid issue, edge case, helps clarity etc. (can further categories as major/minor/nit etc.)
   - Reject/Push Back: invalid, incorrect, based on a misread, or conflicts with an invariant.
   - Clarify: ambiguous, scope trade-off, needing user/reviewer input or a repro to evaluate.

3. Fix:
   - Apply items clearly, adding or updating focused tests for behaviour changes.
   - Run the repo's relevant tests, lint, typecheck, and build.
   If two consecutive fix attempts fail without clear progress, stop, preserve
   the failure output and present hypotheses instead of guessing.

4. Draft Replies and Confirm:
   - Present a thread-by-thread summary (action taken, verification results, and drafted replies-highlighting any 'Push back' responses).
   - Wait for explicit user confirmation before committing, pusing, posting replies, or resolving review threads.
