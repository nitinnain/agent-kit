# <Project Name> Context

On demand reference for details that do not fit in `AGENTS.md`.
Include only section with non-obvious, repo-specific facts; omit empty sections
and do not repeat commads, invariats, or links already in `AGENTS.md`.

## Local Setup & Services
- Local run / dev server: `<command and URL/device>`
- Required env / services: `<e.g., docker compose up -d, Redis, .env.example, simulator target>`

## Boundaries & Contracts
- Non-obvious module boundaries or generated paths: `<only surprises, not a generic file tree>`
- API / schema contract workflow: `<schema source, codegen command, error contract>`
- Architecture decisions: Check `<path to docs/adr/ if present`

## 3. UI & Client Conventions (omit if backend/CLI only)
- Navigation / State: `<key patterns>`
- Visual & Accessibility checks: `<e.g., Compose Preview, Xcode Previews, Playwright MCP>`

## 4. Test Harnessses and UI verifications
- Fixtures / mocks / DB setup: `<non-obvious test helpers or seed steps>`
- UI / client checks: `<e.g., Playwright target, Compose/XCode Previews>`
