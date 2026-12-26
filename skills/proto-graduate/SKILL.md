---
name: proto-graduate
description: Scans a prototype repo and produces a production graduation checklist. Use only when explicitly invoked to graduate a prototype to production.
---
# Proto graduate

1. Confirm the user explicitly asked to graduate; do not run during normal prototyping.
2. Read the accepted proto-scope contract and list the three must-have flows still covered after graduation work.
3. Search the repo (read-only) for prototype shortcuts and note file paths:
   - Mock or fixture data presented as live (`mock`, `fake`, `lorem`, `TODO`, `FIXME`, hardcoded JSON arrays).
   - Hardcoded secrets, API keys, tokens, or environment-specific URLs (`localhost`, `127.0.0.1`, `example.com`, inline `http://`).
   - Missing or swallowed error handling (empty `catch`, `console.log` only, bare `except: pass`).
   - Inline `<script>` / `<style>` blocks or large copy-pasted HTML that should move to assets/components.
4. Do not refactor yet; only inventory findings in ≤1 bullet each, grouped by category.
5. Output a **graduation checklist** with these sections in order:
   - **Replace mocks** — what to wire to real data sources.
   - **Secrets & config** — env vars, key rotation, remove committed secrets.
   - **Reliability** — errors, loading/empty states, logging.
   - **Hardening** — auth, rate limits, input validation (only if the flows require it).
   - **Next owner** — suggested `pstack` or production follow-up skill/task name.
6. Keep the checklist under 300 tokens; no code blocks.
7. Ask the user to confirm which checklist rows block ship vs defer.