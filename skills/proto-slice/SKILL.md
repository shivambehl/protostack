---
name: proto-slice
description: Builds one vertical slice at a time with no premature abstraction. Use when implementing after proto-scope, adding the next flow, or when the user names a single slice to ship.
---
# Proto slice

1. Confirm an accepted `proto-scope` contract exists; if not, run `proto-scope` first.
2. Take only the current slice from line 10 of the contract (or user-named slice).
3. List in ≤5 bullets what this slice must demonstrate end-to-end.
4. Use mock data first; stub externals before wiring real APIs.
5. Implement the thinnest path: UI → handler → in-memory or file mock — no layers “for later.”
6. Reuse existing project patterns; do not introduce frameworks, shared libs, or config files unless required for this slice.
7. Zero premature abstractions: no generic helpers, base classes, or “utility” modules until a second slice repeats the same shape.
8. **Diff gate**: run `git diff --stat` before smoke; revert any unrequested refactor, dead code, or extra file outside this slice.
9. Once the slice is wired end-to-end, run `proto-smoke`; fix once, then retry.
10. **3-strike circuit breaker**: on the same failure, count attempts; at 3, stop coding, summarize what failed, and ask the user.
11. Do not start the next slice or add tests/docs unless the user asks.
12. Close the slice by stating what works, what is mocked, and the next slice name; update line 10 of the contract if it changed.