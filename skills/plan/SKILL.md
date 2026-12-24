---
name: plan
description: Use when starting  multiple tasks or multi-session feature whose requirements, scope, or implementation order need to be planned; skip for small single-task fix.
---
# Plan Feature (`plan`)

1. Discover Context:
   - Read the repo's `AGENTS.md` and `CONTEXT.md` sections, `docs/adr/` (if present).
   - If a ticket-tracker is configured, pick requirements from that, otherwise pick the next `<ID>` ID from `features/` directories and git history (`F001` if none. Never overwrite an existing feature folder).
   - Surface the riskiest unknowns and schedule them eaerly, before dependent tasks.

2. Clarify Contract (if needed):
   - Ask 2–5 sharp questions only if material ambiguities remain (e.g., API/schema, auth, UX states, target platforms).
   - If told to proceed, record explicit assumptions in `plan.md`.
   - If the feature spans unrelated subsystems, suggest splitting it into 2-3 independently shippably vertical cards.

3. Write (`features/<ID>-<slug>/`):
   - `brief.md`: original prompt and clarified requirements.
   - `plan.md`: using [plan-template.md](./assets/plan-template.md):
     - 1–6 outcome milestones (`### 1: <Outcome>`).
     - small, vertical tasks (`<ID>-<M>.<T> [<Tag>]`)
     - 1–4 observable acceptance criteria, concrete verification evidence
     - `Depends on:` only for real prerequisites.

4. ADR (only for foundational choices):
   - Write `docs/adr/<NNN>-<title>.md` (~15 lines) only for foundational architectural choices and link it in `plan.md`.
