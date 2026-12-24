---
name: repo-init
description: Use when setting up AgentKit in a repository without AGENTS.md or when trimming bloated repo context files.
---
# Initialize Repo Context (`repo-init`)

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

2. Extract the Repo Contract:
   - Stack & Entry Points: Language, framework, app/service entry points, and module layout.
   - Verification Commands: Exact focused test, full test, lint/format, typecheck, and build commands.
   - Invariants & Guardrails: Auth/security boundaries, DB/migration rules, UI preview/browser rules, or platform-specific constraints.

3. Scaffold Files:
   - Create or update `AGENTS.md` using [agents-template.md](./references/agents-template.md) (keep under ~80 lines).
   - Conditionally scaffold `CONTEXT.md` (optional) using [context-template.md](./references/context-template.md)
     only when at least one of these coditions holds:
     1. Running or testing requires local services, env config, or device/simulator targets (e.g. docker-compose.yml), XCode simulator()
     2. Repo has non-obvious cross-module boundaries, custom harnesses/fixtures.
     3. Has API/schema contract workflows that would push `AGENTS.md` past ~50 lines.

4. Verify:
   - Confirm every file path and command written into `AGENTS.md` (and `CONTEXT.md`, if created) exists in the repo.
   - Summarize what was created, why CONTEXT.md was created or skipped, and any commands that could not be inferred automatically.
