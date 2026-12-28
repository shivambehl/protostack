---
name: proto-smoke
description: Runs one deterministic reality check before marking work done. Use when closing a slice, before handoff, or when the user asks if the proto actually works.
---
# Proto smoke

1. Read `AGENTS.md`; do not declare “done” without passing this smoke step.
2. Check for `.proto-verify` at project root. If present, reuse it; if missing, create a 4-line `.proto-verify` (`Launch`, `Ready signal`, `Check`, `Cleanup`) and keep it untracked.
3. Run `scripts/smoke.sh` first (or the project’s build command); fix build errors before UI or endpoint checks.
4. Test the real user path for the current slice—not internal helper functions.
5. Record the exact command/action and expected signal in chat before running it.
6. Run the check and capture proof of both the **action** and the **resulting state** (visible UI change, HTTP response body, or file written).
7. On failure, fix once and re-run from step 3; **3-strike circuit breaker**: same failure 3 times → stop and ask the user.
8. **Failing test first** applies only when fixing a recurring bug: write or run a minimal repro that fails, then fix until smoke passes.
9. For new screens or greenfield slices, do not add tests first; smoke is manual/scripted check only.
10. Always run the `Cleanup` step (stop dev servers or temp processes) before finishing.
11. Pass criteria: build succeeded (or N/A with reason) and the real-path check proved the expected state.
12. On pass, summarize proof in one line; on fail, fix in `proto-slice`, ask the user, or log the exact error in `proto-handoff`.