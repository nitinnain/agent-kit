# AgentKit

Repo-level `AGENTS.md` and `.agents/` customizations extend or override these rules.

## 1. Workflow & Naming
Use `plan` → `build` → `test` → `ship` (or `e2e` to chain these in a single-call
plus `status` and `pr-fix`); use `fix` to work directly on small fixes.

- ID: Sequential `F<NNN>` by default, or the issue-tracker ID (e.g. `ENG-123`, `GH-42`) if mentioned in AGENTS.md
- Feature folder: `features/<ID>-<slug>/` (`brief.md`, `plan.md`, `dev_log.md`)
- Branch/Worktree: `feat/<ID>-<slug>` (or a worktree) off the repo's base branch (`main` or `develop`)
- Commit: `feat(<ID>-<M>.<T>): <short description>` (or `fix(...): ...`)
- PR Title: `[<ID>] <Feature Title>`

## 2. Repo Context
- Before structural, data models, auth, or build/test changes, read the repo's `AGENTS.md` and relevant sections of `CONTEXT.md` (if present) plus any `docs/adr/`.
- If a repo lacks `AGENTS.md`, suggest running `repo-init`.

## 3. Engineering Style and Hard Guardrails
- Simplest viable design first: Avoid speculative abstractions, repository/factory boilerplate, or premature generalizations (e.g. Rule of Three).
- Native & existing first: Prefer language/platform standard libraries and existing project dependencies; ask before adding new packages.
- Keep logic cohesive: Keep related helpers co-located until a file becomes unwieldy.
- Honest Verification: Discover checks from `AGENTS.md`, `CONTEXT.md`, or repo manifests. Report each check as `PASS`, `FAIL`, or `NOT RUN` (with reason). Never imply a skipped or failed check passed.
- Authorization Gates: workflow skills authorize only their documented local checks. Never create/switch/delete branches or worktrees, commit, push, open/update/merge PRs, post PR replies, update tracker tickets, or deploy without explicit user direction.
