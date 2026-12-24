# <ID>: <Feature Title>

<1–3 sentence summary of scope and user value.>

Date: YYYY-MM-DD
Model: <AI model used for planning>
Add `Depends on: <<ID>` only when it has a real prerequisite; omit for independent features.

**Interface / Contract** (omit if none):
- Key endpoints, flags, messages, types, or permission rules.

**Gotchas** (omit if none):
- Edge cases, migrations, platform constraints, performance notes, or assumptions.

## Milestones & Tasks

### 1: <Plain-English Outcome>

- [ ] <ID>-1.1 [<Tag>]: <Task description>
  - Done when: <1–3 observable acceptance criteria>
  - Evidence: <focused test, build/lint check, or runtime check>
- [ ] <ID>-1.2 [<Tag>]: <Task description>
  - Done when: <1–3 observable acceptance criteria>
  - Evidence: <focused test, build/lint check, or runtime check>
  - Depends on: <ID>-1.1
