# <Project Name>

## Guardrails
- <e.g. Project/Stack specific stuff like Keep business logic in services/ / domain/>

## Commands
```bash
<focused-test-command>        # single file / test target 
<full-test-commain>           # note flags for non-interactive CI runs
<lint-or-typecheck-command>
<build-command>
```

## Invariants and Gotchas
- <Only non-obvious repo-specific rules; genrated files & codegen command,
non-default base branch if not `main`, feature/PR ID override (e.g. `ENG-123`,
or `#123` instead of `F<NNN>`) package manager constraint, or hard
auth/mingration boundaries. Omit section if none.>

## References
- <When to read: `path`>  # e.g. before changing architecture or local service,
respective section of `CONTEXT.md` (omit section if none)
