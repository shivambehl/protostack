---
name: proto-smoke
description: Runs one deterministic reality check before marking work done. Use when closing a slice, before handoff, or when the user asks if the proto actually works.
---
# Proto smoke

1. Read `AGENTS.md`; do not declare “done” without passing this smoke step.
2. Identify one deterministic check tied to the current slice (not the whole product).
3. Run build first using the project’s existing command; fix build errors before UI checks.
4. Pick exactly one follow-up probe: HTTP `curl` with expected status/body substring, or one browser click path to a visible outcome.
5. Record the exact commands and expected signal in chat before running them.
6. Run the probe; if it fails, fix once and re-run smoke from step 3.
7. **3-strike circuit breaker**: same failure three times → stop and ask the user.
8. **Failing test first** applies only when fixing a recurring bug: write or run a minimal repro that fails, then fix until smoke passes.
9. For new screens or greenfield slices, do not add tests first; smoke is manual/scripted check only.
10. If no server or build command exists, state what you ran instead and what was verified by inspection.
11. Pass criteria: build succeeded (or N/A with reason) and the one probe matched expectation.
12. On pass, summarize proof in one line; on fail, fix in `proto-slice`, ask the user, or log the exact error in `proto-handoff`.
