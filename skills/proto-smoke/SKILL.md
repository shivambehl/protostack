---
name: proto-smoke
description: Runs one deterministic reality check before marking work done. Use when closing a slice, before handoff, or when the user asks if the proto actually works.
---
# Proto smoke

1. Read `AGENTS.md`; do not declare “done” without passing this smoke step.
2. From the project root, run `skills/proto-smoke/scripts/smoke.sh` (or the symlinked skill path) with URL + substring when the slice serves HTTP; omit URL when build-only.
3. Record the exact args in chat before running; do not invent ad-hoc test commands unless `smoke.sh` cannot apply (then state why).
4. If the probe fails, fix once and re-run `smoke.sh` from step 2.
5. **3-strike circuit breaker**: same failure three times → stop and ask the user.
6. **Failing test first** applies only when fixing a recurring bug: write or run a minimal repro that fails, then fix until `smoke.sh` passes.
7. For new screens or greenfield slices, do not add test suites first; extend `smoke.sh` args or do one manual browser click only when curl cannot reach the UI.
8. Pass criteria: `smoke.sh` exits 0 (build ran or N/A; curl matched or skipped intentionally).
9. On pass, summarize proof in one line; on fail, fix in `proto-slice`, ask the user, or log the exact error in `proto-handoff`.