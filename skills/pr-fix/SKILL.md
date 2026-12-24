---
name: pr-fix
description: Use when addressing unresolved pull request review comments, evaluating reviewer feedback, and preparing fixes and replies.
---
# Address PR Review Feedback (`pr-fix`)

1. Reproduce:
   - Inspect the PRs head/base branches, diff, and unresolved review threads (e.g. via `gh pr view`, `gh pr diff`, and `gh api`).
   - Confirm the local branch / working tree is on the PR's head branch - ask before switching branches or creating worktrees.

2. Evaluate before Editing:
   Don't blindly apply incorrect suggestions - verify against code and runtime semantics.
   Classify each thread as:
   - Apply: valid issue, edge case, helps clarity etc. (can further categories as major/minor/nit etc.)
   - Push Back/Invalid/Reject: invalid, incorrect, based on a misread, or conflicts with an invariant.
   - Clarify: ambiguous, scope trade-off, needing user/reviewer input or a repro to evaluate.
   Present a summary along with a tabular quickview `Reviewer | comment | Assessment | Recommendation` and wait for explicit user confirmation before proceeding.

3. Fix:
   - Add or Update focused tests for behaviour changes, especially major ones, can skip for minor/nitpicks.
   - Develop fix and run the repo's checks -relevant tests, lint, typecheck, etc.
   - If two consecutive fix attempts fail without clear progress, stop, preserve
     the failure output and present hypotheses instead of guessing.

4. Draft Replies and Confirm:
   - Present a thread-by-thread summary (action taken, verification results, and drafted replies).
   - Wait for explicit user confirmation before committing, pausing, posting replies, or resolving review threads.
