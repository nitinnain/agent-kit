# AgentKit

**Agent skills for lean workflows** — a stack-agnostic AI-DLC plugin for small software teams working across different technologies.

## Usage

Setup: On a new repo, run `repo-init`

I. 4-stage core workflow: `(plan → build → test → ship)`
II. Or chain it with `e2e`
III. Some one off skills like `fix` `status` `repo-init`.

Skills mapped to Flow:
Ready -> `plan`
In Progress -> `e2e` or `build all` or `build` or `fix`
In Review -> `test` -> `ship` `pr-fix` (author / same dev) or `review` (others code)
Done -> `status` (do a WIP check + cleanup of wt/branches if needed)

## What's Included

### Skills
| Skill | Purpose |
|---|---|
| `repo-init` | Inspect a codebase to scaffold a lean `AGENTS.md` (and optional `CONTEXT.md` for complex repos), or audit and prune existing context files |
| `e2e` | Run plan → build → test → ship end-to-end in a single call with two human checkpoints |
| `plan` | Clarify contract and create `features/<ID>-<slug>/brief.md` + `plan.md` |
| `build` | Implement and verify the next unchecked task (or `build all` for all remembering tasks) in `plan.md` |
| `test` | Audit `git diff` against `plan.md` and run the repo's applicable quality gate |
| `ship` | Verify completion, clean temporary artifacts, check 50-feature archival, and prepare a PR description |
| `pr-fix` | Evaluate unresolved PR review comments againts code, apply agreed fixes with tests, and draft replies |
| `status` | Summarize feature progress from `plan.md`, `dev_log.md`, and git history |
| `review` | Review any branch or PR diff using the read-only `diff-auditor` agent |
| `fix` | Lean bug-fix loop (reproduce → diagnose & fix → verify) without feature-plan ceremony |

### Agents
- **`diff-auditor`** (`agents/diff-auditor.md`): Read-only subagent used by
`test` and `review` to audit diffs against `plan.md`, `AGENTS.md`, and `CONTEXT.md`
without bloating the main context window.

### Global Rules (`rules/AGENTS.md`)
Minimal cross-repo workflow conventions and hard guardrails:
- Git-native naming (`feat/<ID>-slug` or worktrees, commmit and PR formats; `F<NNN>` defaults or repo issue-tracker IDs)
- Dependency and Authorization gates (ask before adding packages; skills authorize local checks only - branches, worktrees, commits, pushes, PRs, replies, and deploys require explicit user direction)
- Honest verification (report every check as `PASS`, `FAIL`, or `NOT RUN` with reason)

## Installation

Place or symlink `agent-kit` into `~/.agents/config/plugins/agent-kit`, then register `~/.agents/config/plugins` in `~/.gemini/config/plugins.json` (if not already registered):

```json
{
  "entries": [
    { "path": "~/.agents/config/plugins" }
  ]
}
```

Install globally for coding harnesses by symlinking or copying into `~/.agents/config/plugins/agent-kit`:

```bash
mkdir -p ~/.agents/config/plugins
ln -s agent-kit ~/.agents/config/plugins/agent-kit
```

## Note to Users
Workspace customizations (`.agents/` and repo-level `AGENTS.md`) take precedence over global plugins, so any repository can override or specialize a skill or rule as needed.
