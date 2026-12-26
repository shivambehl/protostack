# Protostack

**pstack for 0-to-1 prototypes, at a fraction of the tokens.**

**Always-on metadata:** **273 tokens** (`AGENTS.md` + each skill’s `name` / `description` frontmatter; `words × 1.33`). Run `./bin/proto-audit` in any checkout to recompute.

Replace `<repo-url>` with [github.com/shivambehl/protostack](https://github.com/shivambehl/protostack). Run install from **your project root**.

| Skill | Loads when |
| --- | --- |
| **proto-scope** | Starting or rescoping a prototype; requirements are fuzzy |
| **proto-slice** | Implementing one vertical slice after scope is locked |
| **proto-smoke** | Closing a slice or verifying the proto really works |
| **proto-handoff** | Ending a session, switching agents, or opening a PR |
| **proto-graduate** | Explicitly graduating a prototype to production |

## Install

Clone the pack, copy `AGENTS.md`, then run `install.sh` from your project root (symlinks every skill under `skills/` into `.agents/`, `.cursor/`, and `.claude/`):

```sh
git clone <repo-url> .pstack && cp .pstack/AGENTS.md . && .pstack/install.sh
```

Same command works for **Cursor**, **Pi**, **Codex**, and **Antigravity** (Pi/Codex/Antigravity read `.agents/skills/`; Cursor reads `.cursor/skills/`).

**Hack on the pack itself** (from the protostack clone):

```sh
./install.sh
```

## Tooling (opt-in)

**Audit metadata** — fail if skills break limits or always-on tax exceeds 500 tokens:

```sh
./bin/proto-audit              # cwd
./bin/proto-audit /path/to/app
```

**Smoke** — build (if `package.json` has `build`) + optional `curl` substring check:

```sh
skills/proto-smoke/scripts/smoke.sh
skills/proto-smoke/scripts/smoke.sh http://127.0.0.1:3000 "Welcome"
```

**Hooks** — wire from your agent loop; exit **2** when triggered:

```sh
hooks/3-strike-guard.sh src/app.ts fail   # third consecutive fail trips breaker
hooks/readonly-subagent.sh Write            # blocks when PROTO_SUBAGENT=1
```