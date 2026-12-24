---
name: repo-init
description: Use when setting up AgentKit in a repository without AGENTS.md or when auditng and pruning repo context files.
---
# Initialize or Audit Repo Context (`repo-init`)

Scaffold or prune the smallest context set an AI Agent actually needs-only verified commands and non-obvious, repo-specific facts that cannot be inferred from a manifest read.

1. Inspect the Repository:
   - Run `bash <dir>/scripts/probe.sh` (read-only; defaults to the current
   directory's git root) to detect the base branch, existing agent
   context files (with line counts and nested `AGENTS.md`), toolchain pins,
   lockfiles/package managers, task runners, stack manifests, task runners/CI,
   local service/env files, generated-path hints,  and scripts/Make/just targets.
   - Read the detected manifest/runner files to extract exact verification commands
   and spot quirks (e.g. watch-mode defaults, non-default package managers, required codegen scripts).
   - If `AGENTS.md`, `CONTEXT.md` already exist, never overwrite existing project
   rules without confirming. Instead audit and suggest improvements, if warranted.
   - Ask whether the team wants default sequntial `FNNN>` feature IDs or to use the repo's issue tracker IDs (e.g. `#123` or `ENG-123`) for feature branches and PRs.

2. Audit and Prune Mode (AGENTS.md / CONTEXT.md already exist):
   - Never overwrite existing project rules without confirming. Instead audit and against live repo and give improvements, if warranted:
       - Remove stale entries (paths, scripts, commands that no longer work).
       - Move mechanical rules to tooling: flag style/formatting/boundary prose that belong to linter, formatter, CI checks.
       - Cut redundancy: Generic SWE platitudes, manifest defaults, items duplicated in `AGENTS.md`, `CONTEXT.md` or `docs/adr/`.
       - Add missing essenials: non-obvious commands/quirks, issue tracker etc..
   - Suggest pruning any non-obvious facts that are no longer relevant or cannot be verified automatically.

3. Scaffold Files:
   - Create or update `AGENTS.md` using [agents-template.md](./references/agents-template.md) (keep under ~80 lines).
      1. Stack & Entry Points: Language, framework, app/service entry points, and module layout (keep minimal, skip details that are commonly understood for the language or framework)
      2. Commands: Exact verified commands, focused test, full test, lint/format, typecheck, and build commands.
      3. Invariants & Guardrails: only concrete repo-specific facts not enforced by linters or obvious from filenames. Auth/security boundaries, DB/migration rules, UI preview/browser rules, or platform-specific constraints (again only special cases, no need to note down well-known attributes/artifacts/filetrees etc.) Omit if none exists

   - Conditionally scaffold `CONTEXT.md` (optional) using [context-template.md](./references/context-template.md)
     only when at least one of these coditions holds:
     1. Running or testing requires local services, env config, or device/simulator targets (e.g. docker-compose.yml), XCode simulator()
     2. Repo has non-obvious cross-module boundaries, custom harnesses/fixtures.
     3. Has API/schema contract workflows that would push `AGENTS.md` past ~50 lines.

4. Verify:
   - Confirm every file path and command written into `AGENTS.md` (and `CONTEXT.md`, if created) exists in the repo.
   - Summarize what was created, why CONTEXT.md was created or skipped, and any commands that could not be inferred automatically.
