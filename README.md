# Protostack

**pstack for 0-to-1 prototypes, at a fraction of the tokens.**

`289 / 500` always-on tokens · Zero dependencies · POSIX `sh` + Markdown

## Why Protostack

- **Quota-friendly** — tiny always-on footprint; full skill bodies load only when triggered.
- **Mock-first** — prove flows with fixtures before APIs, infra, or refactors.
- **Noise-Only subagents** — read-only digests only; no subagent coding, commits, or reviews (`AGENTS.md`).
- **3-strike circuit breaker** — three failures on the same error → stop and ask the human.

## Quick Start

From **your project root** (not inside the clone):

```sh
git clone https://github.com/shivambehl/protostack.git .protostack
cp .protostack/AGENTS.md .
.protostack/install.sh
```

Remove skill symlinks only (never touches non-symlink folders):

```sh
.protostack/install.sh --uninstall
```

Add `.protostack/`, `.handoff.md`, and `.proto-verify` to your project `.gitignore` if you do not want them committed.

`install.sh` symlinks every skill in `skills/` into three trees on your machine:

| Agent / runtime | Reads skills from |
| --- | --- |
| **Cursor** | `.cursor/skills/<name>/` |
| **Claude Code** | `.claude/skills/<name>/` |
| **Pi, Codex, Antigravity** | `.agents/skills/<name>/` |

Hacking on the pack repo itself: `cd` into the clone and run `./install.sh` (same symlinks, cwd = target).

## The Workflow

`proto-scope` → `proto-slice` → `proto-smoke` → `proto-handoff` → `proto-graduate`

| Skill | When to invoke |
| --- | --- |
| **proto-scope** | Lock a 10-line contract before you write code |
| **proto-slice** | Ship one vertical slice; no premature abstraction |
| **proto-smoke** | Build + curl (or `smoke.sh`) before you say “done” |
| **proto-handoff** | Write `.handoff.md` for the next session or agent |
| **proto-graduate** | Explicit prod graduation only — checklist, not refactors |

**Example prompts**

1. **Start a prototype**  
   `Run proto-scope: goal is a one-page demo where users paste JSON and see a pretty-printed tree. Mock the parser if needed. Then proto-slice the first vertical slice only.`

2. **Cold handoff**  
   `Run proto-smoke on the current slice, then proto-handoff. I’m switching agents — keep it under 300 tokens and include exact errors if smoke failed.`

3. **Graduate to prod**  
   `Run proto-graduate only. Scan for mocks, hardcoded URLs/keys, and missing error handling; output the graduation checklist and ask what blocks ship.`

## Token Budget Proof

```text
proto-audit: .
SKILL            BODY DESC STATUS
----             ---- ---- ------
proto-graduate     18   21 ok
proto-handoff      21   27 ok
proto-scope        14   21 ok
proto-slice        14   30 ok
proto-smoke        14   26 ok

AGENTS.md words    78
Always-on tok     289 / 500

proto-audit: pass
```

Re-run anytime: `./bin/proto-audit` (optional path argument).

## CLI & Opt-in Hooks

```sh
./bin/proto-audit                                    # validate skills + token tax
skills/proto-smoke/scripts/smoke.sh                  # build if present, skip curl
skills/proto-smoke/scripts/smoke.sh http://127.0.0.1:3000 "Welcome"
hooks/3-strike-guard.sh path/or/error-tag fail         # pass|fail; exit 2 on 3rd fail
PROTO_SUBAGENT=1 hooks/readonly-subagent.sh Write      # exit 2 if write/commit tool
```

Copy-paste hook starters: [`examples/`](examples/) (`claude-settings.json`, `cursor-hooks.json`).

Hooks and audit are **opt-in** — wire them from your loop or CI; agents do not auto-run them.