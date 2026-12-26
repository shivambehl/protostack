# Protostack

**pstack for 0-to-1 prototypes, at a fraction of the tokens.**

**Always-on metadata:** ~242 tokens (`AGENTS.md` + each skill’s `name` / `description` frontmatter). Estimated with `words × 1.33` (tiktoken not required).

```sh
python3 -c "import re;agents=open('AGENTS.md').read();fm=[];[fm.extend([l for l in re.search(r'^---\n(.*?)\n---',open(f'skills/{s}/SKILL.md').read(),re.S).group(1).splitlines() if l.startswith(('name:','description:'))]) for s in 'proto-scope proto-slice proto-smoke proto-handoff'.split()];text=agents+'\n'+'\n'.join(fm);print(int(len(text.split())*1.33))"
```

Replace `<repo-url>` with this repository. Run from **your project root**.

| Skill | Loads when |
| --- | --- |
| **proto-scope** | Starting or rescoping a prototype; requirements are fuzzy |
| **proto-slice** | Implementing one vertical slice after scope is locked |
| **proto-smoke** | Closing a slice or verifying the proto really works |
| **proto-handoff** | Ending a session, switching agents, or opening a PR |

## Install

**Cursor** — links into `.cursor/skills/`:

```sh
git clone <repo-url> .pstack && cp .pstack/AGENTS.md . && mkdir -p .cursor/skills && for n in proto-scope proto-slice proto-smoke proto-handoff; do ln -sfn "$PWD/.pstack/skills/$n" ".cursor/skills/$n"; done
```

**Pi** — native `.agents/skills/`:

```sh
git clone <repo-url> .pstack && cp .pstack/AGENTS.md . && mkdir -p .agents/skills && for n in proto-scope proto-slice proto-smoke proto-handoff; do ln -sfn "$PWD/.pstack/skills/$n" ".agents/skills/$n"; done
```

**Codex** — repo `AGENTS.md` + `.agents/skills/`:

```sh
git clone <repo-url> .pstack && cp .pstack/AGENTS.md . && mkdir -p .agents/skills && for n in proto-scope proto-slice proto-smoke proto-handoff; do ln -sfn "$PWD/.pstack/skills/$n" ".agents/skills/$n"; done
```

**Antigravity** — workspace `.agents/skills/` (same layout as Pi/Codex):

```sh
git clone <repo-url> .pstack && cp .pstack/AGENTS.md . && mkdir -p .agents/skills && for n in proto-scope proto-slice proto-smoke proto-handoff; do ln -sfn "$PWD/.pstack/skills/$n" ".agents/skills/$n"; done
```

**Hack on this pack** — symlink all tool paths inside the clone:

```sh
./install.sh
```