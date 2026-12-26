---
name: proto-scope
description: Locks a 10-line prototype contract before any build. Use when starting a new prototype, rescoping work, or when requirements feel fuzzy.
---
# Proto scope

1. Read `AGENTS.md` and apply its defaults for this session.
2. Ask only questions that unblock the contract; skip nice-to-haves.
3. Draft exactly 10 lines (no blank lines) in this order:
   - Line 1 — one-sentence goal (user outcome, not tech).
   - Lines 2–4 — three must-have flows (verb + object each).
   - Lines 5–7 — explicit non-goals (what we will not build now).
   - Line 8 — mock-data-first rule (what is faked vs real).
   - Line 9 — success signal (how we know the proto works).
   - Line 10 — first slice name (single vertical slice to build next).
4. Show the contract to the user; edit until they accept or give a one-line override.
5. Do not write implementation code until the contract is accepted.
6. Save the contract in chat as the source of truth until a project doc exists.