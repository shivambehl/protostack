---
name: proto-handoff
description: Writes a strict sub-300-token handoff file for session changes. Use when stopping work, switching agents, opening a PR, or when the user asks for a handoff summary.
---
# Proto handoff

1. If the slice is working and you have quota, run `proto-smoke` first. If handing off mid-error or low on quota, skip smoke and log the exact error.
2. Create or overwrite `.handoff.md` at the project root (not committed unless the user asks).
3. Keep the entire file under 300 tokens: short bullets, no code blocks, no stack traces longer than one line.
4. Use exactly these four headings in order; leave a section empty with `- none` if needed:

## Working

## Broken / Exact Error

## Locked Decisions

## Next Step

5. Under **Working**, list only behaviors verified by the latest smoke check.
6. Under **Broken / Exact Error**, paste the exact error string or say `- none`.
7. Under **Locked Decisions**, record scope contract lines, mocks, and anything the next session must not relitigate.
8. Under **Next Step**, one imperative line: the next slice name or the single fix to attempt.
9. Do not add sections, preamble, or metadata beyond the four headings.
10. Show the file path and full contents to the user after writing.
